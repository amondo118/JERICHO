Shared store + fairness. Core of the **Sharing** pillar.

## Two axes
| Axis | Measures | Affects |
|---|---|---|
| [[Needs]] (absolute) | is the Kin fed, warm | health, work speed, mood |
| Fairness (relative) | is the Kin worse off than others | grievance, Bond |

Everyone equally hungry = bad needs, but fair → no grievance.

## Store
- All gathered / produced goods go to the common store
- No private inventories (Kin only carry)
- Store = building with big `Inventory` + `store` tag; nearest found via registry
- Multiple stores possible (distance matters)

## Communal meal
- Kin eat **together in the evening at the hearth**
- Haulers bring food from store to hearth during the day
- Food at the hearth split into **equal portions**
- Hearth `Inventory` holds the evening portions

## Inequality comes from logistics
- Not a menu choice
- Far hearth / few haulers → less food there → grievance for those Kin
- Player fixes it with store placement, haulers, baskets

## Scarcity
- No player decision
- Not enough food for everyone → **Bond or happiness drops** (which one: open)

## Fairness (draft)
- `wellbeing_i` = weighted avg of the Kin's needs
- `grievance_i` grows daily if `avg - wellbeing_i > tolerance`; slowly decays when treated fairly
- Feedback in Kin words, not numbers ("Ada sees the others eat better")

Grievance steps:
1. Sad (sprite + short line)
2. Warning event
3. Above threshold for X days → **leaves**
4. Can **return later** (e.g. high Bond)

## Bond
- **One community-level meter**
- Grows when everyone is within tolerance; drops with large spread
- Effects: work speed, new Kin arrive, stronger rites ([[Rites]])
- Returning Kin → [[Kin]]

## Logistics levers
- Store placement, paths
- Haulers
- Baskets (carry capacity) → [[Workshops]]
- Pots (less spoilage) → [[Workshops]]
- Drying / smoking for preservation

## Links
- Knowledge is also shared → [[Knowledge]]
- Shared labor → Kaláka in [[Building]]
- Seed dilemma → [[Farming]]

## Tuning
All numbers in data (decay rates, tolerance, thresholds, X days). → [[Data_Architecture]]

---

- [ ] Common store building
- [ ] Hauling tasks (`task_runner`)
- [ ] Communal meal at hearth
- [ ] Fairness / grievance
- [ ] Bond meter
- [ ] Leaving + returning
- [ ] Spoilage
