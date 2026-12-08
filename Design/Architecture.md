---
type: architecture
status: designing
updated: 2026-12-07
---
# Architecture: current vs planned

> Based on commit `c7782f6` ("Obsidian init"). Obsidian renders the Mermaid blocks natively.
> Red = known bug, dashed = planned/optional.

---

## 1 · Current: scene tree (`game.tscn`)

```mermaid
flowchart TD
    Main["Main (Node2D)"]
    Main --> Timers --> Tick["Tick (Timer)"]
    Timers --> TT["Timer-TEMP"]
    Main --> Env --> TileMap["TileMapLayer"]
    Env --> Nav["NavigationRegion2D"]
    Main --> Ui["Ui (CanvasLayer)"] --> Hud["Hud · HUD"]
    Hud --> TopBar
    Hud --> EntityListPanel
    Hud --> BuildingCardPanel
    Hud --> SelectPanel
    Main --> Game["Game · game.gd"]
    Game --> KM["KinManager"]
    Game --> BM["BuildingManager"]
    Game --> NRM["NaturalResourceManager"]
    Game --> SM["SelectionManager"]
    Game --> LM["LaborManager"]
    Game --> Reg["Registry"]
    Main --> Player --> PI["PlayerInput"]
    Player --> Cam["Camera2D"]
    Main --> World["World (y-sort)<br/>all views spawned here"]
```

---

## 2 · Current: class layers (Model / Controller / View / Data)

```mermaid
classDiagram
    direction LR
    class Entity {
      id: StringName
      position: Vector2
      inventory: Inventory
    }
    class Inventory {
      resources: Dictionary
      max_storage: int
      add() remove() transfer_to() get_from()
      signal changed
    }
    class Kin {
      name, work_building, home_building
      work_marker, home_marker
    }
    class Building {
      data: BuildingData
      assigned_kin: Array
      gather(tree) Array~Task~
    }
    class NaturalResource {
      resource: ResourceType
      marker: Vector2
      signal depleted
    }
    Entity <|-- Kin
    Entity <|-- Building
    Entity <|-- NaturalResource
    Entity *-- Inventory

    class KinController {
      model: Kin
      view: KinView
      task_queue, current_state
      tick() do_task()
    }
    class BuildingController {
      model: Building
      view: BuildingView
      assign_kin() get_info()
    }
    KinController o-- Kin
    BuildingController o-- Building
    KinController o-- KinView
    BuildingController o-- BuildingView

    class KinView {
      CharacterBody2D
      NavigationAgent2D
      go_to() wander()
    }
    class BuildingView {
      Node2D
    }

    class KinData {
      Resource
    }
    class BuildingData {
      Resource
      id, display_name, category
      max_kin, max_storage, marker_offset
    }
    class NaturalResourceData {
      Resource
    }
    class ResourceType {
      id, display_name, icon
    }
    Kin ..> KinData
    Building ..> BuildingData
    NaturalResource ..> NaturalResourceData
    Inventory ..> ResourceType
```

**Notes**
- NaturalResource has **no controller/view pair** like the others. Its manager maps `Node2D → model` directly.
- Kin **position lives in the view** (CharacterBody2D). `Kin.position` goes stale.
- `Building.gather()` builds kin tasks: job logic lives inside the building model.

---

## 3 · Current: managers and signal flow

```mermaid
flowchart LR
    subgraph Input
      PI["PlayerInput"]
    end
    subgraph UI["Ui / Hud"]
      Hud["HUD"]
      ELP["EntityListPanel"]
      BCP["BuildingCardPanel"]
      SP["SelectPanel"]
    end
    subgraph Sim["Game"]
      G["game.gd<br/>Tick"]
      KM["KinManager"]
      BM["BuildingManager"]
      NRM["NaturalResourceManager"]
      LM["LaborManager"]
      Reg["Registry"]
      SM["SelectionManager"]
    end

    G -- on_tick --> KM
    G -- on_tick --> NRM
    G -. "no tick" .-> BM

    BCP -- build_building --> PI
    PI -- build_at --> BM
    PI -- kin/building_selected, deselect --> SM

    Hud -- assign_kin_to --> LM
    LM -- assign_kin --> BM
    LM -- assign_kin --> KM
    LM -- get_nearest --> NRM
    BM -- give_task --> LM
    KM -- need_work --> LM

    KM -- added/changed/removed --> Reg
    BM -- added/changed --> Reg
    BM -- "building_removed → _on_register ✗" --> Reg

    Reg -- changed/removed --> SM
    Reg -- list_changed --> ELP
    ELP -- select_from_list --> SM
    SM -- selection_changed/updated --> SP
    SM -- opened/deselected --> Hud

    KM -- inventory_changed --> Hud
    BM -- inventory_changed --> Hud

    linkStyle 10,14,20,21 stroke:#d33,stroke-width:2px
```

Red edges: `give_task` fires before the kin knows its building · `building_removed` goes to the wrong method · `_on_resource_changed` signature mismatch.

**Observations**
- 6 manager nodes, about 30 editor connections; every new feature adds edges here.
- `LaborManager` talks to three managers: it's the de-facto "job system".
- Three parallel id schemes / lookups (kin array index, building dict, tree node map).

---

## 4 · Current: "assign worker" sequence (shows the bug)

```mermaid
sequenceDiagram
    participant UI as HUD (Assign button)
    participant LM as LaborManager
    participant BM as BuildingManager / Controller
    participant KM as KinManager
    participant K as KinController

    UI->>LM: assign_kin_to(building_id)
    LM->>KM: get_unassigned(category)
    KM-->>LM: kin_id
    LM->>BM: assign_kin(bid, kin)
    BM->>BM: model.add_kin()
    BM-->>LM: give_task(kin)
    LM->>LM: _assign_work(kin)
    Note over LM: kin.work_building == "" → returns ✗
    LM->>KM: assign_kin(kin_id, bid, category, marker)
    KM->>K: assign_building() (too late)
    Note over K: never enters "work" → need_work never fires
```

---

## 5 · Planned: layers

```mermaid
flowchart TB
    subgraph DATA["DATA · .tres, read-only at runtime"]
      ED["EntityDef<br/>id · display_name · scene · icon"]
      PD["Part defs<br/>InventoryDef · MoverDef · FootprintDef<br/>WorkplaceDef · HousingDef · HarvestableDef<br/>NeedsDef · RiteSiteDef · HuntableDef"]
      CAT["Catalog<br/>all EntityDefs"]
      RD["RiteDef · ResourceType"]
      ED --> PD
      CAT --> ED
    end

    subgraph SIM["SIMULATION · plain objects, no Nodes needed"]
      W["World<br/>entities: Dictionary[id, Entity]<br/>spawn() despawn() · one id counter"]
      GR["Grid<br/>cell → entity id"]
      CL["Clock<br/>tick · day · season"]
      JB["JobBoard<br/>post · claim · release"]
      SYS["Systems<br/>Needs · Work · Wild AI · Rites"]
      CMD["Commands<br/>Build · Assign · Demolish · StartRite"]
      CL --> SYS
      SYS --> W
      SYS <--> JB
      CMD --> W
      W --> GR
    end

    subgraph PRES["PRESENTATION · Nodes"]
      VM["ViewManager<br/>spawned → instantiate def.scene"]
      HUD["HUD · SelectPanel · Lists<br/>pull data by id"]
      SEL["Selection"]
      PIN["PlayerInput / tool modes"]
    end

    DATA -. "spawn(def)" .-> W
    W -- "spawned / despawned / changed(id)" --> VM
    W -- "changed(id)" --> HUD
    PIN -- commands --> CMD
    HUD -- commands --> CMD
    SEL -- "id" --> HUD
```

Rule: arrows only go **down into SIM via commands** and **up out of SIM via signals**. Presentation never edits models directly.

---

## 6 · Planned: entity + parts ("lite" = optional fields)

```mermaid
classDiagram
    direction LR
    class Entity {
      id: StringName
      def: EntityDef
      position: Vector2
      inventory: Inventory?
      mover: Mover?
      footprint: Footprint?
      needs: Needs?
      worker: Worker?
      workplace: Workplace?
      housing: Housing?
      harvestable: Harvestable?
      rite_site: RiteSite?
      wild: WildAI?
    }
    class Part {
      <<abstract>>
      entity: Entity
      on_added()
      on_removed()
    }
    Part <|-- Inventory
    Part <|-- Mover
    Part <|-- Footprint
    Part <|-- Needs
    Part <|-- Worker
    Part <|-- Workplace
    Part <|-- Housing
    Part <|-- Harvestable
    Part <|-- RiteSite
    Part <|-- WildAI
    Entity o-- Part : 0..1 each

    class Mover {
      target · speed · arrived
    }
    class Footprint {
      size: Vector2i
      occupy() free()
    }
    class Worker {
      job: Job?
    }
    class Workplace {
      slots · produces
      post_jobs()
    }
    class Housing {
      beds · residents
    }
    class Harvestable {
      yields
      on_empty()
    }
    class RiteSite {
      rites: Array~RiteDef~
      current: RiteInstance?
    }
    class Needs {
      food · rest · memory
    }
    class WildAI {
      flee · wander
    }
```

Upgrade path: when `Entity` has more than about 8 nullable fields, move them into `parts: Dictionary[Script, Part]`. The Part classes don't change.

---

## 7 · Planned: what each entity is made of

```mermaid
flowchart LR
    subgraph Parts
      INV[Inventory]
      MOV[Mover]
      FP[Footprint]
      ND[Needs]
      WK[Worker]
      WP[Workplace]
      HS[Housing]
      HV[Harvestable]
      RS[RiteSite]
      WAI[WildAI]
      HT[Huntable]
    end
    Kin --> INV & MOV & ND & WK
    Deer --> MOV & WAI & HT
    Carcass --> INV & HV
    Tree --> INV & FP & HV
    LoggingCamp["Logging camp"] --> INV & FP & WP
    Hut --> FP & HS
    Hollow["The Hollow"] --> INV & FP & RS
```

| Entity | Inventory | Mover | Footprint | Needs | Worker | Workplace | Housing | Harvestable | RiteSite | WildAI | Huntable |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Kin | ✓ | ✓ | | ✓ | ✓ | | | | | | |
| Deer | | ✓ | | | | | | | | ✓ | ✓ |
| Carcass | ✓ | | | | | | | ✓ | | | |
| Tree | ✓ | | ✓ | | | | | ✓ | | | |
| Logging camp | ✓ | | ✓ | | | ✓ | | | | | |
| Hut / Camp | | | ✓ | | | | ✓ | | | | |
| The Hollow | ✓ | | ✓ | | | | | | ✓ | | |

---

## 8 · Planned: "assign worker" with JobBoard

```mermaid
sequenceDiagram
    participant UI as HUD
    participant C as Commands
    participant W as World
    participant WP as Workplace (part)
    participant JB as JobBoard
    participant K as Kin.worker (part)

    UI->>C: Assign(building_id)
    C->>W: find idle entity with worker
    C->>WP: add_worker(kin) → bool
    WP->>K: worker.employer = building_id
    WP->>JB: post GatherJob(tree→camp)
    Note over K: Work system tick
    K->>JB: claim job for my employer
    JB-->>K: GatherJob (tasks: go, take, go, deposit)
    K->>K: run tasks
    K->>JB: complete → WP posts next job
    W-->>UI: changed(building_id) → panel refreshes
```

Same flow later for rites: `RiteSite` posts *Attend* + *Offer* jobs, and kin claim them like any other job.

---

## 9 · Planned: kill a deer (entity swap)

```mermaid
sequenceDiagram
    participant H as Hunt job
    participant W as World
    participant V as ViewManager
    H->>W: kill(deer_id)
    W->>W: despawn(deer) → free Footprint/Mover
    W-->>V: despawned(deer_id) → free view
    W->>W: spawn(deer_carcass.tres, same position)
    W-->>V: spawned(carcass_id) → instantiate scene
    Note over W: carcass = Inventory(meat 3, hide 1) + Harvestable
```

---

## 10 · Migration roadmap

```mermaid
flowchart LR
    S0["0 · Fix bugs<br/>give_task order · removed signal<br/>id counter · HUD totals"]
    S1["1 · Part base + Inventory as Part<br/>Entity keeps a field"]
    S2["2 · Footprint + Grid<br/>trees & buildings occupy cells"]
    S3["3 · Workplace / Housing parts<br/>replace category enum"]
    S4["4 · World: one entities dict<br/>one id counter, spawn/despawn"]
    S5["5 · ViewManager<br/>views from World signals"]
    S6["6 · JobBoard + Worker part<br/>LaborManager dissolves"]
    S7["7 · New content as data only<br/>Deer · Carcass · Hollow"]
    S0 --> S1 --> S2 --> S3 --> S4 --> S5 --> S6 --> S7
```

Done test for each step: the game still runs, and no manager has a `match` on entity names.
