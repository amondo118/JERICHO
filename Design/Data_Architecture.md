Generic systems once, content as `.tres`.

## Building blocks
| Resource | Contains | Used by |
|---|---|---|
| **Effect** | target stat, op, value, tags, condition | everything below |
| **NeedData** | id, decay / day, weight, season modifiers | [[Needs]] |
| **FairnessConfig** | tolerance, grievance rate / decay, leave threshold, X days, Bond rates | [[Commons]] |
| **Trait** | Effect list | [[Kin]] |
| **Memory** | experience record on a Kin (tag, weight) | [[Kin]] |
| **AfterlifeBuildingData** | profession tag, Echo rate, slot scaling | [[Afterlife]] |
| **UpgradeTree** | profession tag, tiers → nodes (Effect list, Echo cost) | [[Afterlife]] |
| **Event** | condition, Kin-language text, choices → Effects | [[Knowledge]], [[Farming]] |
| **Discovery** | requirement, unlocks | [[Knowledge]] |
| **Blueprint** | target, source, condition, quote | [[Blueprint]] |
| **Rite** | place type, inputs (Kin / goods / memories), Effect | [[Rites]] |
| **Recipe** | inputs → output, time | [[Workshops]] |
| **BuildingData** | cost, labor, footprint, tags, adjacency Effects, attachment slots | [[Building]] |

## Kin reuse
One `KinModel` through states `living` → `ancestor` → `reborn`. Data (memories, traits, knowledge) persists; only view / realm changes. → [[Kin]]

## Existing stubs to fill
- `needs.gd` → Kin needs
- `rite_site.gd` → [[Ancestors]]
- `footprint.gd` → [[Building]] grid
- `huntable.gd`, `wild_ai.gd` → hunting lodge ([[Workshops]])

## Example Effects
- +20% gather speed on `wood`
- +warmth for buildings next to `hearth`
- -spoilage in store with `pots`

---

- [ ] Effect + modifier stack
- [ ] Condition evaluator
- [ ] Event / dialog preset
