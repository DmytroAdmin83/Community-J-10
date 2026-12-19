# J-10C loadout fix

Fixes duplicate, invisible and empty entries in the J-10C loadout list.

## Which version this is for

These files belong to the edition of the J-10C mod that installs straight into
`CoreMods/aircraft/ChinaAssetPack/Entries` (aircraft file `Entries/Aircrafts/J-10C.lua`).
They are **not** for the older edition in this repository's `J-10C/` folder, which has a different layout.

## Install

Copy `CoreMods` over the DCS World folder, after the mod itself is installed. Back up the four files first.

## What changed

| Problem | Fix |
|---|---|
| PL-15 listed twice: `DIS_PL-15` used the model `Su30_PL-15`, which is not shipped, so it was invisible | Only `{J10C_PL15}` ("PL-15 AAM") is offered |
| PL-10E listed twice, same cause (`Su30_PL-10E`) | Only `{PLAAF_PL-10E}` ("PL-10E AAM") is offered |
| PL-12 declared twice (China Asset Pack `mils_sd10.lua` and the mod's `mils_pl12.lua`) | `mils_pl12.lua` is no longer loaded |
| LD-10 listed twice on pylons 2 and 6 | One entry each |
| `DIS_RKT_90_UG` no longer exists | Replaced by its current id, `DIS_HF20_90_1_HE` |
| `J10_BOMB_250_3` is not declared | Replaced by `DIS_BOMB_250_3` |
| `DIS_CM-802AKG_AI`, `DIS_KD-88_AI`, `DIS_MER2_250_3_L/R` are not declared | Removed |

`DIS_PL-15` and `DIS_PL-10E` stay declared, now with the models that are shipped, for other aircraft that use them.
SD-10A and PL-12 both stay: they are separate weapons that share one model and icon.

## Also in J-10C.lua

Two earlier local changes are part of this copy:

- PL-15 AAM uses the `aa_missile_amraam2` scheme with a `sensor` block, so that it lofts.
- AI engine altitude coefficients `dpdh_m` / `dpdh_f` are 2000 / 4200 (were 6200 / 9500).

`fix_pylons.py` applies only the loadout changes to an unmodified copy of the mod:
`python fix_pylons.py <path to ChinaAssetPack>`
