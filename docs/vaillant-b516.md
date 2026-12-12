# Vaillant HW5103 energy counters

On HMU00 SW0905 HW5103, the gateway requests totals with B516 payload `10 00 ff ff SS UU 00 00`. Verify the echoed source and use at reply offsets 3 and 4, then read offsets 7–10 as a little-endian float in Wh. Offsets exclude the length byte. Divide by 1,000 for kWh.

| Source | Quantity | Use |
| --- | --- | --- |
| `42` | Environmental yield | Renewable contribution |
| `83` | Electrical energy consumed | Electrical input |
| `49` | Heat generated | Thermal output |

Use codes are `03` for heating, `04` for domestic hot water and `05` for cooling. The cooling counters stayed at zero in this sample.

Keep the three counters separate. The observed B51A yield registers matched the environmental counter to whole kWh. Counting yield and generated heat as separate outputs would double-count energy.

## Interpreting the difference

For synchronised readings, compare changes in `yield + electricity − generated heat`. A 3,550-second heating interval gave 40.625 Wh, equivalent to 41.2 W. The cumulative difference across heating and hot water would require an average of 120.65 W over 3,588 pump hours, assuming equal counter periods.

Treat this difference as an unresolved diagnostic. Pump modulation is a percentage and cannot establish electrical power. Check separate circulation, heating, hot water, defrost and standby intervals with independent power readings before attributing the difference to any component.

[Source definitions and units](https://github.com/john30/ebusd-configuration/blob/9bebf47a378caceda956914583dea93c3ab26401/src/vaillant/08.hmu.HW5103.tsp#L838-L907)
