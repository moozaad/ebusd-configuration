import "@ebusd/ebus-typespec";
import "./_templates.tsp";
import "./b516history_inc.tsp";
import "./hcmode_inc.tsp";
import "./b516_inc.tsp";
import "./b531_inc.tsp";
using Ebus;
using Ebus.Num;
using Ebus.Dtm;
using Ebus.Str;
namespace Vaillant;

// @zz(0x76)
namespace Vwz {
  /** Operating mode requested by the controller */
  @passive
  @write
  @qq(0x10)
  @id(MF, 0x10, 0)
  model SetMode {
    hcmode: hcmode;
    flowtempdesired: temp1;
    @maxLength(6) ign: IGN;
  }

  @passive
  @id(MF, 0x11, 1)
  model Status01 {
    ...Hcmode_inc.Status01;
  }

  /** Hydraulic station inputs */
  @passive
  @qq(0x10)
  @id(MF, 0x12, 0xf)
  model WaterSide {
    @out outputs: UCH;
    @out valvemode: UCH;
    storagetemp: temp;
    inputs: UCH;
    supplytemp: temp;
    @unit("bar") @divisor(10) pressure: UCH;
  }

  /** Building circuit measurements sent by the HMU */
  @passive
  @qq(0x03)
  @id(MF, 0x12, 0x13, 0)
  model StationState {
    @out
    @unit("bar")
    @divisor(10)
    pressure: UCH;

    @out @unit("l/h") flow: UIN;
    @out state: UCH;
  }

  @passive
  @id(MF, 0x3, 0, 1)
  model CurrentError {
    value: errors;
  }

  // additions from PR 330 for HMU;0901;5103 / VWZ;0522;5103
  // Test menus on VWZ. EnableTest message needs to be sent before each of the read messages work.

  /** default *rs for user level "service" */
  @auth("service")
  @base(MF, 0x14, 0x5)
  model rs {
    @maxLength(2)
    ign: IGN;
  }

  /** default *ws for user level "service" */
  @write
  @auth("service")
  @base(MF, 0x14, 0x5)
  model ws_1 {
    @maxLength(3)
    @constValue("03FFFF")
    ignore: HEX;
  }

  /** enable test 3 way valve */
  @inherit(ws_1)
  @ext(0x2)
  model EnableTestThreeWayValve {}

  /** 3 way valve */
  @inherit(rs)
  @ext(0x2)
  model TestThreeWayValve {
    @values(Values_TestThreeWayValve)
    value: UCH;
  }

  /** enable test hwc temperature */
  @inherit(ws_1)
  @ext(0x2c)
  model EnableTestHwcTemp {}

  /** hwc temperature */
  @inherit(rs)
  @ext(0x2c)
  model TestHwcTemp {
    @unit("°C")
    @divisor(10)
    value: temps2;
  }

  /** enable test outdoor temperature */
  @inherit(ws_1)
  @ext
  model EnableTestOutdoorTemp {}

  /** outdoor temperature */
  @inherit(rs)
  @ext(0x45)
  model TestOutdoorTemp {
    @unit("°C")
    @divisor(10)
    value: temps2;
  }

  enum Values_TestThreeWayValve {
    heating: 0,
    dhw: 1,
  }

  /** included parts */
  union _includes {
    B516_inc,
    B516History_inc,
    B531_inc,
  }
}
