import "@ebusd/ebus-typespec";
import "./_templates.tsp";
import "./b516history_inc.tsp";
import "./hcmode_inc.tsp";
import "./errors_inc.tsp";
import "./b531_inc.tsp";
using Ebus;
using Ebus.Num;
using Ebus.Dtm;
using Ebus.Str;
namespace Vaillant;

// @zz(0x08)
namespace Hmu_HW5103 {
  /** Current status list from the gateway */
  @passive
  @qq(0xf1)
  @id(MF, 0x3, 0, 0x3)
  model CurrentStatus {
    status: hmucode;
    @maxLength(8) ign: IGN;
  }

  /** default *r */
  @base(MF, 0x11)
  model r_1 {}

  @inherit(r_1)
  @ext(0)
  model Status00 {
    supplytemp: temp;
    @unit("bar") @divisor(10) waterpressure: UCH;
    compressormodulation: percent1;
    compressorstate: UCH;
    heatingstate: UCH;
    @maxLength(2) ign: IGN;
    compressorpower: percent1;
  }

  /** Heat pump display status */
  @inherit(r_1)
  @ext(0x7)
  model Status07 {
    power: percent0;
    @divisor(10) dailyenvyield: energy;
    display: UCH;
    heating: BI3;
    cooling: BI4;
    hotwater: BI7;
    @unit("bar") @divisor(30) pressure: UCH;
    backup: UCH;
  }

  @condition(Id.Id.sw, ">=902")
  @inherit(r_1)
  @ext(0x18, 1)
  model CompressorHc {
    @maxLength(1) ign: IGN;
    runtime: minutes4;
    cycles: cntstarts;
  }

  @condition(Id.Id.sw, ">=902")
  @inherit(r_1)
  @ext(0x18, 0x2)
  model CompressorHwc {
    @maxLength(1) ign: IGN;
    runtime: minutes4;
    cycles: cntstarts;
  }

  @passive
  @qq(0xf1)
  @id(MF, 0x3, 0, 2)
  model CurrentService {
    value: errors;
  }

  @passive
  @qq(0xf1)
  @id(MF, 0x3, 0, 4)
  model DiagnosticList04 {
    @maxLength(10) value: HEX;
  }

  /** Flow temperature reference and unscaled response */
  @passive
  @qq(0x10)
  @id(MF, 0x7, 0x9)
  model FlowReference {
    @out reference: temp1;
    response: UIN;
  }

  /** Operating envelope temperatures and raw capability flags */
  @passive
  @qq(0x10)
  @id(MF, 0x7, 0xa)
  model OperatingEnvelope {
    temp1: temp1;
    temp2: temp1;
    flags: U1L;
  }

  /** Internal identifier, distinct from the scan ID */
  @passive
  @qq(0x71)
  @id(MF, 0x9, 0x28, 2)
  model DeviceInfo {
    @maxLength(2) prefix: HEX;
    swmajor: U1L;
    swminor: U1L;
    @maxLength(3) data: HEX;
    @maxLength(5) ident: STR;
  }

  @passive
  @qq(0x10)
  @id(MF, 0x12, 4)
  model B512Request04 {
    @out value: U1L;
  }

  @passive
  @qq(0x10)
  @id(MF, 0x13, 5)
  model B513Request05 {
    @out flags: U1L;
    response: U1L;
  }

  /** Bit n (LSB first) indicates availability of register (group << 8) + n. */
  @passive
  @qq(0x71)
  @id(MF, 0x1a, 4)
  model RegisterAvailability {
    @out sequence: U1L;
    @out group: U1L;
    echo: U1L;
    @maxLength(13) mask: HEX;
  }

  /** default *r */
  @base(MF, 0x1a, 0x5, 0xff, 0x32)
  model r_2 {
    @maxLength(3)
    ign: IGN;
  }

  @inherit(r_2)
  @ext(0)
  model YieldHcDay {
    @unit("kWh")
    @divisor(10)
    value: energy;
  }

  @inherit(r_2)
  @ext(1)
  model YieldCoolDay {
    @unit("kWh")
    @divisor(10)
    value: energy;
  }

  @inherit(r_2)
  @ext(0x2)
  model YieldHwcDay {
    @unit("kWh")
    @divisor(10)
    value: energy;
  }

  @inherit(r_2)
  @ext(0xe)
  model YieldHcMonth {
    @unit("kWh")
    @divisor(10)
    value: energy;
  }

  @inherit(r_2)
  @ext(0xf)
  model CopHcMonth {
    @divisor(10)
    value: UIN;
  }

  @inherit(r_2)
  @ext(0x10)
  model YieldHc {
    @unit("kWh")
    value: energy;
  }

  @inherit(r_2)
  @ext(0x11)
  model CopHc {
    @divisor(10)
    value: UIN;
  }

  @inherit(r_2)
  @ext(0x12)
  model YieldHwcMonth {
    @unit("kWh")
    @divisor(10)
    value: energy;
  }

  @inherit(r_2)
  @ext(0x13)
  model CopHwcMonth {
    @divisor(10)
    value: UIN;
  }

  /** energy yield hot water */
  @inherit(r_2)
  @ext(0x16)
  @Ebus.example("2227 kWh", "08b51a0405ff3216", "0aff0826b3080000000000")
  model YieldHwc {
    value: energy4;
  }

  @inherit(r_2)
  @ext(0x17)
  model CopHwc {
    @divisor(10)
    value: UIN;
  }

  @inherit(r_2)
  @ext(0x1e)
  model CompressorBlocktime {
    @unit("min")
    value: UIN;
  }

  @inherit(r_2)
  @ext(0x1f)
  model SupplyTempWeighted {
    value: temp;
  }

  /** current flow temperature */
  @inherit(r_2)
  @ext(0x20)
  model FlowTemp {
    value: temp;
  }

  /** current energy integral */
  @inherit(r_2)
  @ext(0x21)
  model EnergyIntegral {
    value: integral;
  }

  /** current yielded energy from the environment */
  @inherit(r_2)
  @ext(0x23)
  model CurrentYieldPower {
    @unit("kW")
    @divisor(10)
    value: D1B;
  }

  /** current power consumption */
  @inherit(r_2)
  @ext(0x24)
  model CurrentConsumedPower {
    @unit("kW")
    @divisor(10)
    value: D1B;
  }

  /** current compressor utilization */
  @inherit(r_2)
  @ext(0x25)
  @Ebus.example("52%", "3108b51a0405ff3225", "0aff08384d030000000000")
  model CurrentCompressorUtil {
    value: percent;
  }

  @inherit(r_2)
  @ext(0x2A)
  model YieldCoolingMonth {
    @unit("kWh")
    @divisor(10)
    value: energy;
  }

  @inherit(r_2)
  @ext(0x2B)
  model CopCoolingMonth {
    @divisor(10)
    value: UIN;
  }

  @inherit(r_2)
  @ext(0x2C)
  model YieldCooling {
    @unit("kWh")
    @divisor(10)
    value: energy;
  }

  @inherit(r_2)
  @ext(0x2D)
  model CopCooling {
    @divisor(10)
    value: UIN;
  }

  @inherit(r_2)
  @ext(0x3c)
  model BuildingCircuitFlow {
    @unit("l/h")
    value: UIN;
  }

  @condition(Id.Id.sw, ">=902")
  @inherit(r_2)
  @ext(0x3d)
  model FlowPressure {
    @unit("bar")
    @divisor(4)
    value: D2C;
  }

  @inherit(r_2)
  @ext(0x4d)
  model TotalEnergyUsage {
    @unit("kWh")
    value: energy;
  }

  // B509
  /** default *r */
  @base(MF, 0x9, 0x54, 0x2, 0)
  model r_7 {
    @maxLength(4)
    ign: IGN;
  }

  @inherit(r_7)
  @ext(0x6, 0x9)
  model RunDataReturnTemp {
    value: tempv;
  }

  @inherit(r_7)
  @ext(0xd, 0xa)
  model RunDataCompressorSpeed {
    @unit("rps")
    value: EXP;
  }

  /** (EEV Position in different scale?) */
  @inherit(r_7)
  @ext(0x28, 0xa)
  model RunDataEEVPositionAbs {
    value: UIN;
  }

  @inherit(r_7)
  @ext(0x47, 0xa)
  model RunDataFan1Speed {
    value: fanspeedv;
  }

  @inherit(r_7)
  @ext(0x49, 0xa)
  model RunDataFan2Speed {
    value: fanspeedv;
  }

  @inherit(r_7)
  @ext(0x53, 0xd)
  model RunDataStatuscode {
    value: hmucode;
  }

  @inherit(r_7)
  @ext(0x56, 0xd)
  model RunDataFaultList {
    value: errors;
  }

  @inherit(r_7)
  @ext(0x5b, 0xd)
  model RunDataElectricPowerConsumption {
    @unit("W") value: EXP;
  }

  @inherit(r_7)
  @ext(0x5e, 0xd)
  model RunDataHeatOutput {
    @unit("W") value: EXP;
  }

  @inherit(r_7)
  @ext(0x6a, 0x9)
  model RunDataHighPressure {
    value: pressv;
  }

  @inherit(r_7)
  @ext(0x98, 0x8)
  model RunDataCompressorInletTemp {
    value: tempv;
  }

  @inherit(r_7)
  @ext(0xa2, 0x8)
  model RunDataCompressorOutletTemp {
    value: tempv;
  }

  @inherit(r_7)
  @ext(0xa6, 0xe)
  model RunDataCondensationTemp {
    value: tempv;
  }

  @inherit(r_7)
  @ext(0xa7, 0xe)
  model RunDataEvaporationTemp {
    value: tempv;
  }

  @inherit(r_7)
  @ext(0xac, 0x8)
  model RunDataEEVOutletTemp {
    value: tempv;
  }

  @inherit(r_7)
  @ext(0xb8, 0xb)
  model RunStatsHMUHours {
    value: hoursum2;
  }

  @inherit(r_7)
  @ext(0xb9, 0xb)
  model RunStatsHcHours {
    value: hoursum2;
  }

  @inherit(r_7)
  @ext(0xbc, 0xb)
  model RunStatsHwcHours {
    /** total runtime of Hwc mode */
    value: hoursum2;
  }

  @inherit(r_7)
  @ext(0xc2, 0xb)
  model RunStatsCompressorHours {
    value: hoursum2;
  }

  @inherit(r_7)
  @ext(0xc3, 0xb)
  model RunStatsCompressorStarts {
    value: cntstarts2;
  }

  @inherit(r_7)
  @ext(0xc4, 0xb)
  model RunStatsBuildingPumpHours {
    value: hoursum2;
  }

  @inherit(r_7)
  @ext(0xc5, 0x9)
  model RunDataBuildingCPumpPower {
    @unit("%")
    value: EXP;
  }

  @inherit(r_7)
  @ext(0xc5, 0xb)
  model RunStatsBuildingCPumpStarts {
    /** total starts of building circuit pump */
    value: cntstarts2;
  }

  @inherit(r_7)
  @ext(0xc8, 0xb)
  model RunStats4PortValveHours {
    value: hoursum2;
  }

  @inherit(r_7)
  @ext(0xc9, 0xb)
  model RunStats4PortValveSwitches {
    value: cntstarts2;
  }

  @inherit(r_7)
  @ext(0xd7, 0xb)
  model RunStatsFan1Hours {
    value: hoursum2;
  }

  @inherit(r_7)
  @ext(0xd8, 0xb)
  model RunStatsFan1Starts {
    value: cntstarts2;
  }

  @inherit(r_7)
  @ext(0xd9, 0xb)
  model RunStatsFan2Hours {
    value: hoursum2;
  }

  @inherit(r_7)
  @ext(0xda, 0xb)
  model RunStatsFan2Starts {
    value: cntstarts2;
  }

  @inherit(r_7)
  @ext(0xde, 0x8)
  model RunDataAirInletTemp {
    value: tempv;
  }

  @inherit(r_7)
  @ext(0xfc, 0x8)
  model RunDataFlowTemp {
    value: tempv;
  }

  // B516
  /** default *r */
  @base(MF, 0x16)
  model r_x16 {
    @maxLength(1)
    ign: IGN;
  }

  @inherit(r_x16)
  @ext(0x14)
  model PowerConsumptionHmu {
    @unit("kW")
    @divisor(1000)
    value: EXP;
  }

  // Gateway (F1) reads the same identification and compressor layouts.
  @passive
  @qq(0xf1)
  @id(MF, 0x9, 0x28, 2)
  model GatewayDeviceInfo {
    ...DeviceInfo;
  }

  @passive
  @qq(0xf1)
  @id(MF, 0x11, 0x18, 3)
  model CompressorCool {
    ...CompressorHwc;
  }

  @passive
  @qq(0xf1)
  @base(MF, 0x9, 0x54, 0x2, 0)
  model u_09 {
    @maxLength(4) ign: IGN;
  }

  @inherit(u_09)
  @ext(0x4, 0xa)
  model RunDataESC {
    value: yesno;
  }

  @inherit(u_09)
  @ext(0x19, 0xa)
  model RunDataFourWayValve {
    value: onoff;
  }

  @inherit(u_09)
  @ext(0x48, 0xd)
  model RunDataReqOpMode {
    value: UCH;
  }

  @inherit(u_09)
  @ext(0x49, 0xd)
  model RunDataCurOpMode {
    @values(Values_hmucuropmode)
    value: UCH;
  }

  @inherit(u_09)
  @ext(0x4a, 0xd)
  model RunDataDesiredFlowTemp {
    value: tempv;
  }

  @inherit(u_09)
  @ext(0x4e, 0xd)
  model RunDataNoiseReductionDemand {
    value: yesno;
  }

  @inherit(u_09)
  @ext(0x55, 0xd)
  model RunDataEmergencyList {
    code1: UIN;
    code2: UIN;
    code3: UIN;
    code4: UIN;
    code5: UIN;
  }

  @inherit(u_09)
  @ext(0x77, 0xb)
  model RunDataHwcOperationMode {
    @values(Values_hmuhwcopmode)
    value: UCH;
  }

  @inherit(u_09)
  @ext(0x7c, 0x8)
  model RunDataInverterCurrentLimit {
    @unit("A")
    value: EXP;
  }

  @inherit(u_09)
  @ext(0x85, 0xb)
  model DeviceSpecificNumber {
    value: UIN;
  }

  @inherit(u_09)
  @ext(0xa8, 0xe)
  model RunDataTargetSuperheat {
    @unit("K")
    value: EXP;
  }

  @inherit(u_09)
  @ext(0xa9, 0xe)
  model RunDataSuperheat {
    @unit("K")
    value: EXP;
  }

  @inherit(u_09)
  @ext(0xaa, 0xe)
  model RunDataSubcooling {
    @unit("K")
    value: EXP;
  }

  @inherit(u_09)
  @ext(0xac, 0xe)
  model RunDataTargetSubcooling {
    @unit("K")
    value: EXP;
  }

  @inherit(u_09)
  @ext(0xb6, 0x8)
  model RunDataRefrigerantBuildHexTemp {
    value: tempv;
  }

  @inherit(u_09)
  @ext(0xba, 0x8)
  model RunDataBuildingHexOutletTemp {
    value: tempv;
  }

  @inherit(u_09)
  @ext(0xba, 0x9)
  model RunDataVortexFlow {
    @unit("l/h")
    value: EXP;
  }

  @inherit(u_09)
  @ext(0xbc, 0x9)
  model RunDataVortexFlowDN15 {
    @unit("l/h")
    value: EXP;
  }

  @inherit(u_09)
  @ext(0xbd, 0x9)
  model RunDataVortexFlowDN20 {
    @unit("l/h")
    value: EXP;
  }

  @inherit(u_09)
  @ext(0xc4, 0x8)
  model RunDataBuildingHexInletTemp {
    value: tempv;
  }

  @inherit(u_09)
  @ext(0xe1, 0xb)
  model RunStatsCrankCaseHeaterHours {
    value: hoursum;
  }

  @inherit(u_09)
  @ext(0xe2, 0xb)
  model RunStatsCrankCaseHeaterSwitches {
    value: ULG;
  }

  @inherit(u_09)
  @ext(0xe3, 0xb)
  model RunStatsCondensateTrayHeaterHours {
    value: hoursum;
  }

  @inherit(u_09)
  @ext(0xe4, 0xb)
  model RunStatsCondensateTrayHeaterSwitches {
    value: ULG;
  }

  @inherit(u_09)
  @ext(0xe5, 0xb)
  model RunStatsCompressorSafetyRelayHours {
    value: hoursum;
  }

  @inherit(u_09)
  @ext(0xe6, 0xb)
  model RunStatsCompressorSafetyRelaySwitches {
    value: ULG;
  }

  @inherit(u_09)
  @ext(0xea, 0xc)
  model RunDataBackupHeaterFlowSetpoint {
    value: tempv;
  }

  @inherit(u_09)
  @ext(0xf7, 0x9)
  model RunDataHighPressureSwitch {
    value: yesno;
  }

  enum Values_hmucuropmode {
    off: 0,
    heating: 1,
    hwc: 2,
    defrost: 4,
  }

  enum Values_hmuhwcopmode {
    eco: 0,
    normal: 1,
    balanced: 2,
  }

  enum Values_pumpperc {
    auto: 49,
  }

  @passive
  @qq(0xf1)
  @base(MF, 0x1a, 0x5, 0xff)
  model u_1a {
    @maxLength(3) ign: IGN;
  }

  @inherit(u_1a)
  @ext(0x32, 0x40)
  model OperatingHoursPowered {
    value: hoursum;
  }

  @inherit(u_1a)
  @ext(0x32, 0x41)
  model OperatingHoursHc {
    value: hoursum;
  }

  @inherit(u_1a)
  @ext(0x32, 0x43)
  model OperatingHoursCooling {
    value: hoursum;
  }

  @inherit(u_1a)
  @ext(0x32, 0x44)
  model OperatingHoursHwc {
    value: hoursum;
  }

  @auth("install")
  @inherit(u_1a)
  @ext(0x33, 0x16)
  model BuildingCircuitPumpOutputHeating {
    /** pump percentage or auto */
    @values(Values_pumpperc)
    @minValue(49)
    @maxValue(100)
    @unit("%")
    value: UIN;
  }

  @auth("install")
  @inherit(u_1a)
  @ext(0x33, 0x17)
  model BuildingCircuitPumpOutputCooling {
    /** pump percentage or auto */
    @values(Values_pumpperc)
    @minValue(49)
    @maxValue(100)
    @unit("%")
    value: UIN;
  }

  @auth("install")
  @inherit(u_1a)
  @ext(0x33, 0x18)
  model BuildingCircuitPumpOutputHwc {
    /** pump percentage or auto */
    @values(Values_pumpperc)
    @minValue(49)
    @maxValue(100)
    @unit("%")
    value: UIN;
  }

  @inherit(u_1a)
  @ext(0x34, 0)
  model CompressorHours {
    value: hoursum2;
  }

  @inherit(u_1a)
  @ext(0x34, 1)
  model CompressorStarts {
    value: UIN;
  }

  @inherit(u_1a)
  @ext(0x34, 0x2)
  model BuildingPumpHours {
    value: hoursum2;
  }

  @inherit(u_1a)
  @ext(0x34, 0x3)
  model BuildingPumpStarts {
    value: UIN;
  }

  @inherit(u_1a)
  @ext(0x34, 0x6)
  model FourWayValveHours {
    value: hoursum2;
  }

  @inherit(u_1a)
  @ext(0x34, 0x7)
  model FourWayValveSwitches {
    value: UIN;
  }

  @inherit(u_1a)
  @ext(0x34, 0x1f)
  model MaxRemainingPressureHead {
    @unit("mbar")
    value: UIN;
  }

  @inherit(u_1a)
  @ext(0x34, 0x44)
  model HwcOperationMode {
    @values(Values_hmuhwcopmode)
    value: UIN;
  }

  @inherit(u_1a)
  @ext(0x34, 0x51)
  model Fan1Hours {
    value: hoursum2;
  }

  @inherit(u_1a)
  @ext(0x34, 0x52)
  model Fan1Starts {
    value: UIN;
  }

  // Total counters only. eBUSd 26.1 limits IDs to seven bytes.
  // Emit ==0 for the final request word to reject dated queries.
  @passive
  @qq(0xf1)
  @base(MF, 0x16, 0x10, 0, 0xff, 0xff)
  model u_16 {
    @out
    @constValue("=0")
    reserved: U2L;
    @maxLength(7) ign: IGN;
    value: energye;
  }

  @inherit(u_16)
  @ext(0x42, 0x3)
  model EnvironmentEnergyHc {}

  @inherit(u_16)
  @ext(0x42, 0x4)
  model EnvironmentEnergyHwc {}

  @inherit(u_16)
  @ext(0x42, 0x5)
  model EnvironmentEnergyCool {}

  @inherit(u_16)
  @ext(0x49, 0x3)
  model HeatGeneratedHc {}

  @inherit(u_16)
  @ext(0x49, 0x4)
  model HeatGeneratedHwc {}

  @inherit(u_16)
  @ext(0x49, 0x5)
  model HeatGeneratedCool {}

  @inherit(u_16)
  @ext(0x83, 0x3)
  model ConsumedElectricalEnergyHc {}

  @inherit(u_16)
  @ext(0x83, 0x4)
  model ConsumedElectricalEnergyHwc {}

  @inherit(u_16)
  @ext(0x83, 0x5)
  model ConsumedElectricalEnergyCool {}

  /** included parts */
  union _includes {
    Hcmode_inc,
    Errors_inc,
    B531_inc,
    B516History_inc,
  }
}
