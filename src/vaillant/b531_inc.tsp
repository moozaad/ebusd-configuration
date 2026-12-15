import "@ebusd/ebus-typespec";
import "./_templates.tsp";
using Ebus;
using Ebus.Num;
using Ebus.Str;
namespace Vaillant;

/** External power limitation observed at the gateway */
namespace B531_inc {
  /** Device limit in 10 W steps. UIN reserves FFFF for no limit. */
  @passive
  @qq(0xf1)
  @id(MF, 0x31, 1)
  model LpcPowerLimit {
    // The limit is in the request. VWZIO can acknowledge without data.
    @out @unit("W") @factor(10) value: UIN;
  }

  /** Minimum and maximum nominal electrical input */
  @passive
  @qq(0xf1)
  @id(MF, 0x31, 2)
  model LpcNominalPower {
    @unit("W") @factor(10) minimum: UIN;
    @unit("W") @factor(10) maximum: UIN;
  }
}
