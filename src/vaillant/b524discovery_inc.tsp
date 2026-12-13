import "@ebusd/ebus-typespec";
import "./_templates.tsp";
using Ebus;
using Ebus.Num;
using Ebus.Str;
namespace Vaillant;

/** Passive BASV discovery by the gateway */
namespace B524Discovery_inc {
  // All identifiers share one MQTT topic. Pair the value with its identifier.
  /** System information. The identifier determines the meaning of the float. */
  @passive
  @qq(0xf1)
  @id(MF, 0x24, 0)
  model SystemInformation {
    @out identifier: U2L;
    value: EXP;
  }

  @passive
  @qq(0xf1)
  @id(MF, 0x24, 1, 0, 0xff, 0x27, 0)
  model CylinderChargeHystRange {
    @maxLength(3) ign: IGN;
    minimum: calibrationv;
    maximum: calibrationv;
    increment: calibrationv;
  }

  @passive
  @qq(0xf1)
  @id(MF, 0x24, 1, 1, 0xff, 4, 0)
  model HwcSetpointRange {
    @maxLength(3) ign: IGN;
    minimum: tempv;
    maximum: tempv;
    increment: calibrationv;
  }

  // The first response byte varies with access and availability.
  @passive
  @qq(0xf1)
  @base(MF, 0x24, 2, 0)
  model register {
    @maxLength(4) ign: IGN;
  }

  // The gateway returns two bytes for these settings on BASV3.
  @inherit(register)
  @ext(0, 0, 0x45, 0)
  model GatewayESCO {
    @values(Values_escomode)
    value: UIN;
  }

  // This passive observation does not set HwcEnabled for conditional reads.
  @inherit(register)
  @ext(1, 0, 1, 0)
  model GatewayHwcEnabled {
    @values(Values_yesno)
    value: UIN;
  }

  @inherit(register)
  @ext(0, 0, 0xab, 0)
  model SystemRegisterAB {
    value: U1L;
  }

  @inherit(register)
  @ext(0, 0, 0xb5, 0)
  model SystemRegisterB5 {
    value: U1L;
  }

  @inherit(register)
  @ext(2, 0, 1, 0)
  model Hc1Register01 {
    value: UIN;
  }

  @inherit(register)
  @ext(2, 1, 1, 0)
  model Hc2Register01 {
    value: UIN;
  }

  // Keep additional circuit types and room mappings raw until nonzero samples
  // confirm the encoding used by circuits and zones 1 to 3.
  @inherit(register)
  @ext(2, 3, 2, 0)
  model Hc4CircuitType {
    value: UIN;
  }

  @inherit(register)
  @ext(2, 4, 2, 0)
  model Hc5CircuitType {
    value: UIN;
  }

  @inherit(register)
  @ext(2, 5, 2, 0)
  model Hc6CircuitType {
    value: UIN;
  }

  @inherit(register)
  @ext(2, 6, 2, 0)
  model Hc7CircuitType {
    value: UIN;
  }

  @inherit(register)
  @ext(2, 7, 2, 0)
  model Hc8CircuitType {
    value: UIN;
  }

  @inherit(register)
  @ext(2, 8, 2, 0)
  model Hc9CircuitType {
    value: UIN;
  }

  // One byte on BASV3. Preserve the raw circuit index including FF.

  @inherit(register)
  @ext(3, 0, 0x11, 0)
  model Z1Enabled {
    value: yesno;
  }

  @inherit(register)
  @ext(3, 0, 0x1c, 0)
  model Z1CircuitIndex {
    value: U1L;
  }

  @inherit(register)
  @ext(3, 1, 0x11, 0)
  model Z2Enabled {
    value: yesno;
  }

  @inherit(register)
  @ext(3, 1, 0x1c, 0)
  model Z2CircuitIndex {
    value: U1L;
  }

  @inherit(register)
  @ext(3, 2, 0x11, 0)
  model Z3Enabled {
    value: yesno;
  }

  @inherit(register)
  @ext(3, 2, 0x1c, 0)
  model Z3CircuitIndex {
    value: U1L;
  }

  @inherit(register)
  @ext(3, 3, 0x11, 0)
  model Z4Enabled {
    value: yesno;
  }

  @inherit(register)
  @ext(3, 3, 0x13, 0)
  model Z4RoomZoneMapping {
    value: UIN;
  }

  @inherit(register)
  @ext(3, 3, 0x1c, 0)
  model Z4CircuitIndex {
    value: U1L;
  }

  @inherit(register)
  @ext(3, 4, 0x11, 0)
  model Z5Enabled {
    value: yesno;
  }

  @inherit(register)
  @ext(3, 4, 0x13, 0)
  model Z5RoomZoneMapping {
    value: UIN;
  }

  @inherit(register)
  @ext(3, 4, 0x1c, 0)
  model Z5CircuitIndex {
    value: U1L;
  }

  @inherit(register)
  @ext(3, 5, 0x11, 0)
  model Z6Enabled {
    value: yesno;
  }

  @inherit(register)
  @ext(3, 5, 0x13, 0)
  model Z6RoomZoneMapping {
    value: UIN;
  }

  @inherit(register)
  @ext(3, 5, 0x1c, 0)
  model Z6CircuitIndex {
    value: U1L;
  }

  @inherit(register)
  @ext(3, 6, 0x11, 0)
  model Z7Enabled {
    value: yesno;
  }

  @inherit(register)
  @ext(3, 6, 0x13, 0)
  model Z7RoomZoneMapping {
    value: UIN;
  }

  @inherit(register)
  @ext(3, 6, 0x1c, 0)
  model Z7CircuitIndex {
    value: U1L;
  }

  @inherit(register)
  @ext(3, 7, 0x11, 0)
  model Z8Enabled {
    value: yesno;
  }

  @inherit(register)
  @ext(3, 7, 0x13, 0)
  model Z8RoomZoneMapping {
    value: UIN;
  }

  @inherit(register)
  @ext(3, 7, 0x1c, 0)
  model Z8CircuitIndex {
    value: U1L;
  }

  @inherit(register)
  @ext(3, 8, 0x11, 0)
  model Z9Enabled {
    value: yesno;
  }

  @inherit(register)
  @ext(3, 8, 0x13, 0)
  model Z9RoomZoneMapping {
    value: UIN;
  }

  @inherit(register)
  @ext(3, 8, 0x1c, 0)
  model Z9CircuitIndex {
    value: U1L;
  }
}
