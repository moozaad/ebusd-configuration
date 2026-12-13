import "@ebusd/ebus-typespec";
import "./_templates.tsp";
using Ebus;
using Ebus.Num;
using Ebus.Str;
namespace Vaillant;

/** Dated statistics requested by the controller. Dates are packed Y/M/D words. */
namespace B516History_inc {
  // Keep both dates. The returned period can start later than requested.
  @passive
  @qq(0x10)
  @base(MF, 0x16, 0x10)
  model history {
    @out requested: U2L;
    @maxLength(3) header: HEX;
    source: U1L;
    usage: U1L;
    returned: U2L;
    value: energye;
  }

  @inherit(history)
  @ext(2, 0xff, 0xff, 3, 0)
  model HistoryElectricMonth {}

  @inherit(history)
  @ext(3, 0xff, 0xff, 3, 0)
  model HistoryElectricYear {}

  @inherit(history)
  @ext(0, 0xff, 0xff, 3, 0)
  model HistoryElectricTotal {}

  @inherit(history)
  @ext(2, 0xff, 0xff, 3, 3)
  model HistoryElectricHcMonth {}

  @inherit(history)
  @ext(3, 0xff, 0xff, 3, 3)
  model HistoryElectricHcYear {}

  @inherit(history)
  @ext(0, 0xff, 0xff, 3, 3)
  model HistoryElectricHcTotal {}

  @inherit(history)
  @ext(2, 0xff, 0xff, 3, 4)
  model HistoryElectricHwcMonth {}

  @inherit(history)
  @ext(3, 0xff, 0xff, 3, 4)
  model HistoryElectricHwcYear {}

  @inherit(history)
  @ext(0, 0xff, 0xff, 3, 4)
  model HistoryElectricHwcTotal {}

  @inherit(history)
  @ext(2, 0xff, 0xff, 3, 5)
  model HistoryElectricCoolMonth {}

  @inherit(history)
  @ext(3, 0xff, 0xff, 3, 5)
  model HistoryElectricCoolYear {}

  @inherit(history)
  @ext(0, 0xff, 0xff, 3, 5)
  model HistoryElectricCoolTotal {}

  @inherit(history)
  @ext(2, 0xff, 0xff, 2, 0)
  model HistoryEnvironmentMonth {}

  @inherit(history)
  @ext(3, 0xff, 0xff, 2, 0)
  model HistoryEnvironmentYear {}

  @inherit(history)
  @ext(0, 0xff, 0xff, 2, 0)
  model HistoryEnvironmentTotal {}

  /** Raw controller query preceding the dated reads */
  @passive
  @qq(0x10)
  @id(MF, 0x16, 0x11)
  model HistoryInfo {
    @maxLength(9) data: HEX;
  }
}
