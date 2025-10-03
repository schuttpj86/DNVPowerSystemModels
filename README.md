# DNV Power System Models Repository

## Overview

This repository contains a comprehensive collection of DNV power system models for various types of power system analysis and simulation. The models are organized by technology type and application area to facilitate easy navigation and usage.

## Repository Structure

### 01_Renewable_Energy_Sources
Contains models for renewable energy generation technologies and energy storage systems.

#### PV_Solar
- Photovoltaic solar panel models
- Solar inverter models
- Grid-tied and standalone PV systems
- Maximum Power Point Tracking (MPPT) controllers

#### Wind_Power
- Wind turbine generator models
- Wind farm aggregation models
- Type 3 and Type 4 wind turbine models
- Offshore and onshore wind configurations

#### Battery_Storage
- Battery energy storage system (BESS) models
- Different battery chemistries (Li-ion, Lead-acid, etc.)
- Battery management system (BMS) models
- Grid-scale and distributed storage systems

#### Hybrid_Power_Plants
- Combined PV + Battery systems
- Wind + Battery hybrid plants
- PV + Wind + Battery configurations
- Hybrid plant control strategies
- **EPRI PV-BESS Hybrid Models** (included as submodule from EPRI repository)

### 02_Conventional_Generation
Traditional power generation technologies and their control systems.

#### Synchronous_Generators
- Salient pole and round rotor generators
- Excitation system models
- Governor and turbine models
- Stability and transient models

#### Gas_Turbines
- Single and combined cycle gas turbines
- Fast-start peaking units
- Industrial gas turbine models
- Emissions and efficiency models

#### Steam_Turbines
- Thermal power plant models
- Reheat and non-reheat configurations
- Steam turbine governor models
- Boiler and heat recovery models

#### Diesel_Generators
- Emergency and backup generator models
- Islanded operation models
- Load sharing and synchronization
- Marine and industrial applications

### 03_Transmission_Systems
High voltage transmission and distribution system components.

#### HVDC_Systems
- Line Commutated Converter (LCC) HVDC
- Voltage Source Converter (VSC) HVDC
- Multi-terminal HVDC systems
- HVDC control and protection models

#### HVAC_Lines
- Overhead transmission line models
- Cable models for different voltage levels
- Frequency-dependent line models
- Distributed parameter line models

#### Transformers
- Power transformer models
- Auto-transformer configurations
- On-load tap changer (OLTC) models
- Phase-shifting transformer models

#### Submarine_Cables
- Submarine power cable models
- Cable thermal modeling
- Reactive power compensation
- Cable fault analysis models

### 04_Power_Electronics
Power electronic devices and their control systems.

#### Inverters
- Grid-tied inverter models
- Standalone inverter models
- Multi-level inverter topologies
- Inverter control strategies

#### Converters
- AC/DC converter models
- DC/DC converter models
- Bidirectional converter models
- Resonant converter topologies

#### FACTS_Devices
- Static VAR Compensator (SVC)
- Static Synchronous Compensator (STATCOM)
- Unified Power Flow Controller (UPFC)
- Thyristor Controlled Series Compensator (TCSC)

### 05_Control_Systems
Advanced control systems for modern power systems.

#### Grid_Forming_Controls
- Virtual synchronous machine (VSM) controls
- Droop control strategies
- Virtual inertia implementation
- Microgrid formation controls

#### Grid_Following_Controls
- Phase-locked loop (PLL) models
- Current control loops
- Power control strategies
- Fault ride-through capabilities

#### Protection_Systems
- Overcurrent protection models
- Distance protection schemes
- Differential protection models
- Wide-area protection systems

### 06_Loads_and_Demand
Various load models representing different types of electrical consumers.

#### Static_Loads
- Constant impedance loads
- Constant current loads
- Constant power loads
- Composite load models

#### Dynamic_Loads
- Motor load models
- Thermostatically controlled loads
- Electronic load models
- Load frequency dependence

#### Motor_Loads
- Induction motor models
- Synchronous motor models
- Motor starting characteristics
- Variable frequency drive (VFD) models

### 07_Test_Cases_and_Validation
Validation cases and benchmark models for testing and verification.

#### Benchmark_Models
- IEEE test systems
- IEC standard models
- Industry benchmark cases
- Comparative analysis models

#### Validation_Results
- Model validation reports
- Measurement vs. simulation comparisons
- Accuracy assessment studies
- Performance benchmarking

### 08_Documentation
Comprehensive documentation and user guides.

#### User_Guides
- Model installation guides
- Simulation setup instructions
- Parameter tuning guidelines
- Troubleshooting documentation

#### Technical_References
- Model theoretical background
- Mathematical formulations
- Implementation details
- Literature references

## External Model Integration

### EPRI PV-BESS Hybrid Models

This repository includes the EPRI PV-BESS Hybrid models as a git submodule, providing:

- **PowerSuite Model Files:** Complete PV-BESS hybrid power plant models
- **User Documentation:** Comprehensive user manual and setup guides  
- **Third-party Dependencies:** Software requirements and compatibility information
- **Automatic Updates:** Ability to pull latest updates from EPRI repository

**Location:** `01_Renewable_Energy_Sources/Hybrid_Power_Plants/EPRI_PV_BESS_Hybrid/`

**Update Management:** 
- Use the automated script: `scripts/update_epri_submodule.ps1`
- Manual updates: See `01_Renewable_Energy_Sources/Hybrid_Power_Plants/README_SUBMODULE_MANAGEMENT.md`

### Benefits of Submodule Approach

1. **Version Control:** Track exact versions of external models
2. **Update Management:** Easy integration of upstream improvements
3. **Attribution:** Clear source attribution and licensing compliance
4. **Organization:** External models organized within DNV structure
5. **Stability:** Choose when to update vs. automatic breaking changes

## Usage Guidelines

### Model Categories by Application

**Renewable Energy Integration Studies:**
- Use models from `01_Renewable_Energy_Sources` for PV, wind, and storage
- Combine with `05_Control_Systems` for grid integration studies
- Apply `04_Power_Electronics` for inverter-based resources

**Grid Stability Analysis:**
- Utilize `02_Conventional_Generation` for traditional generator models
- Employ `03_Transmission_Systems` for network representation
- Implement `05_Control_Systems` for stability controls

**Power Quality Studies:**
- Select appropriate models from `04_Power_Electronics`
- Use detailed load models from `06_Loads_and_Demand`
- Apply `05_Control_Systems/Protection_Systems` for mitigation

**HVDC System Analysis:**
- Focus on `03_Transmission_Systems/HVDC_Systems`
- Combine with appropriate generation sources
- Use control models from `05_Control_Systems`

## Model Validation

All models in this repository have been validated against:
- Field measurements from operational systems
- Laboratory test results
- Industry standard benchmarks
- Published literature and standards

Validation results and documentation are available in the `07_Test_Cases_and_Validation` folder.

## Contributing

When adding new models to this repository:
1. Place models in the appropriate technology folder
2. Include comprehensive documentation
3. Provide validation test cases
4. Follow DNV modeling standards and conventions
5. Update this README with new additions

## Support and Contact

For technical support, model questions, or collaboration opportunities:
- Contact the DNV Power Systems team
- Submit issues through the repository issue tracker
- Refer to documentation in `08_Documentation`

## License and Usage Rights

This repository contains proprietary DNV models and is intended for internal DNV use and authorized client projects. Please ensure compliance with DNV intellectual property policies and client agreements before sharing or distributing any models.

---

**Last Updated:** October 2025  
**Version:** 1.0  
**Maintained by:** DNV Power Systems Engineering Team