Rites are actions performed at a place, using Kin, goods and/or memories → Effect.

## Rite places
| Type | Example | Notes |
|---|---|---|
| **Static altar** (building) | LifeAltar, FoodAltar, ResourceAltar, AncestorAltar | specific rite set per altar |
| **Non-building** | burial under house floor, hearth gathering | tied to existing objects |
| **Temporary** | feast ground, seasonal shrine | placed for one rite / season, then gone |

## Rites (first list)
| Rite | Place | Effect |
|---|---|---|
| Welcoming | hearth / temporary | feast → wandering Kin joins (needs food surplus + free home slot) |
| Gift exchange | temporary | trade shell / ochre with a wandering band → Kin joins |
| Birth | LifeAltar | new Kin (newborn); needs free home slot, food surplus, min Bond (open) |
| Reincarnation | LifeAltar | pick an ancestor → newborn with `reincarnated_from` status |
| Honoring | AncestorAltar / floor burial | elder → ancestor → [[Ancestors]] |
| Offering | FoodAltar / ResourceAltar | goods → bonus / omen |
| Feast, Storytelling | temporary / hearth | possible later |

## Population
New Kin only via rites (historically based: hospitality, gift exchange networks) and birth. For now nothing else.

## Powers
Every rite / altar belongs to a Power → [[Belief]]

## Passive rites
At [[Tower]] slots: persistent, re-performable stronger, one active per slot, swappable.

## Timing
Afterlife actions (tree buys) on Full Moon Night → [[Seasons]]. Timing of other rites: open.

## Reincarnation
- Normal rite at LifeAltar
- **No requirement** for now (idea was: ancestor must do something in the [[Afterlife]] first)
- Player chooses the ancestor
- Newborn Kin only gets a **status**: `reincarnated_from = <ancestor>`
- Frees afterlife capacity → [[Afterlife]]
- Same `KinModel` reused → [[Data_Architecture]]
- Possible later: inheritance (trait / knowledge / memory), cheap rebirth after young death

## Focus (time stop)
- Player has **no** speed / pause control
- Some rites stop time for a while = **Focus**
- Which rites, how long: open

## Moon phases
May affect rites. How: open.

---

- [ ] Rite resource (place type, inputs, Effect)
- [ ] Welcoming rite (MVP)
- [ ] LifeAltar + birth rite
- [ ] Reincarnation rite + status
- [ ] Focus (open)
