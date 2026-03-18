AP_BattMonitor Detailed Reference
================================

.. contents::
   :local:
   :depth: 2

Header
------

**File:** ``libraries/AP_BattMonitor/AP_BattMonitor.h``

.. code-block:: cpp

   #include <AP_BattMonitor.h>

Class Documentation
------------------

.. doxygenclass:: AP_BattMonitor
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

Detailed Description
------------------

AP_BattMonitor is the battery monitoring system for ArduPilot. It handles battery voltage,
current sensing, capacity tracking, and provides failsafe functionality for low battery conditions.

**Key Features:**

- Multiple battery monitor backends (Analog, SMBus, DroneCAN, INA2XX, etc.)
- Voltage and current monitoring
- Capacity tracking (mAh consumed)
- Cell voltage monitoring for smart batteries
- Battery failsafe functionality
- Current prediction for remaining flight time

Inheritance
~~~~~~~~~~

This class does not inherit from any other class. It is a top-level driver class.

**Derived Classes (Backends):**

- :doxygen:`AP_BattMonitor_Analog` - Analog voltage/current sensor
- :doxygen:`AP_BattMonitor_SMBus` - SMBus smart battery
- :doxygen:`AP_BattMonitor_DroneCAN` - DroneCAN battery monitor
- :doxygen:`AP_BattMonitor_INA2XX` - INA2XX current/voltage sensor
- :doxygen:`AP_BattMonitor_INA239` - INA239 high-precision sensor
- :doxygen:`AP_BattMonitor_LTC2946` - LTC2946 gas gauge
- :doxygen:`AP_BattMonitor_Generator` - Generator/EFI fuel monitor
- :doxygen:`AP_BattMonitor_EFI` - EFI engine fuel monitoring

**Related Classes:**

- :doxygen:`AP_BattMonitor_Backend` - Base class for battery monitor backends

.. _ap_battmonitor_public_types:

Public Types
-----------

.. cpp:enum:: AP_BattMonitor::Failsafe

   Battery failsafe state.

   :noindex:

   ::

      None = 0,           // No failsafe
      Low = 1,            // Low voltage/capacity
      Critical = 2,       // Critical level
      Emergency = 3       // Emergency level

.. cpp:enum:: AP_BattMonitor::ChargingState

   Battery charging state.

   :noindex:

   ::

      Not_Charging = 0,
      Charging = 1,
      Charged = 2,
      Discharged = 3,
      Error = 4

.. _ap_battmonitor_public_functions:

Public Member Functions
---------------------

Singleton
~~~~~~~~~

.. cpp:function:: static AP_BattMonitor* AP_BattMonitor::get_singleton()

   Get singleton instance of battery monitor.

   :returns: Pointer to AP_BattMonitor instance, or nullptr if not available

Initialization & Update
~~~~~~~~~~~~~~~~~~~~~~

.. cpp:function:: void AP_BattMonitor::read()

   Read battery data from all monitors. Must be called in main loop.

Health & Status
~~~~~~~~~~~~~~~

.. cpp:function:: bool AP_BattMonitor::healthy(uint8_t instance) const

   Check if specific battery instance is healthy.

   :param instance: Battery instance index
   :returns: true if healthy

.. cpp:function:: bool AP_BattMonitor::healthy() const

   Check if primary battery is healthy.

   :returns: true if healthy

Voltage & Current
~~~~~~~~~~~~~~~~~

.. cpp:function:: float AP_BattMonitor::voltage(uint8_t instance) const

   Get battery voltage.

   :param instance: Battery instance index
   :returns: Voltage in Volts

.. cpp:function:: float AP_BattMonitor::voltage() const

   Get primary battery voltage.

   :returns: Voltage in Volts

.. cpp:function:: float AP_BattMonitor::current(uint8_t instance) const

   Get battery current draw.

   :param instance: Battery instance index
   :returns: Current in Amperes (negative when discharging)

.. cpp:function:: float AP_BattMonitor::current() const

   Get primary battery current.

   :returns: Current in Amperes

.. cpp:function:: float AP_BattMonitor::current_total() const

   Get total current across all batteries.

   :returns: Total current in Amperes

Capacity & Energy
~~~~~~~~~~~~~~~~~

.. cpp:function:: float AP_BattMonitor::capacity_remaining_pct(uint8_t instance) const

   Get remaining capacity as percentage.

   :param instance: Battery instance index
   :returns: Remaining capacity (0-100%)

.. cpp:function:: float AP_BattMonitor::capacity_remaining_pct() const

   Get primary battery remaining capacity.

   :returns: Remaining capacity (0-100%)

.. cpp:function:: int32_t AP_BattMonitor::capacity_consumed_mah(uint8_t instance) const

   Get capacity consumed.

   :param instance: Battery instance index
   :returns: Consumed capacity in mAh

.. cpp:function:: int32_t AP_BattMonitor::capacity_consumed_mah() const

   Get primary battery consumed capacity.

   :returns: Consumed capacity in mAh

.. cpp:function:: float AP_BattMonitor::wh_remaining(uint8_t instance) const

   Get remaining energy.

   :param instance: Battery instance index
   :returns: Remaining energy in Watt-hours

.. cpp:function:: float AP_BattMonitor::total_energy() const

   Get total battery capacity.

   :returns: Total energy in Watt-hours

Cell Voltage
~~~~~~~~~~~~

.. cpp:function:: float AP_BattMonitor::cell_voltage(uint8_t instance, uint8_t cell) const

   Get cell voltage for smart batteries.

   :param instance: Battery instance index
   :param cell: Cell index (0-based)
   :returns: Cell voltage in Volts

.. cpp:function:: uint8_t AP_BattMonitor::cell_count(uint8_t instance) const

   Get number of cells.

   :param instance: Battery instance index
   :returns: Number of cells

Temperature
~~~~~~~~~~

.. cpp:function:: float AP_BattMonitor::temperature(uint8_t instance) const

   Get battery temperature.

   :param instance: Battery instance index
   :returns: Temperature in Celsius

.. cpp:function:: float AP_BattMonitor::temperature() const

   Get primary battery temperature.

   :returns: Temperature in Celsius

Power
~~~~~

.. cpp:function:: float AP_BattMonitor::power(uint8_t instance) const

   Get instantaneous power consumption.

   :param instance: Battery instance index
   :returns: Power in Watts

.. cpp:function:: float AP_BattMonitor::power() const

   Get primary battery power.

   :returns: Power in Watts

Failsafe
~~~~~~~~

.. cpp:function:: AP_BattMonitor::Failsafe AP_BattMonitor::get_failsafe_state(uint8_t instance) const

   Get battery failsafe state.

   :param instance: Battery instance index
   :returns: Failsafe state enum

.. cpp:function:: bool AP_BattMonitor::has_failsafed(uint8_t instance) const

   Check if battery has triggered failsafe.

   :param instance: Battery instance index
   :returns: true if failsafe was triggered

.. cpp:function:: bool AP_BattMonitor::in_failsafe() const

   Check if any battery is in failsafe.

   :returns: true if in failsafe

State of Charge
~~~~~~~~~~~~~~~

.. cpp:function:: AP_BattMonitor::ChargingState AP_BattMonitor::get_charging_state(uint8_t instance) const

   Get charging state.

   :param instance: Battery instance index
   :returns: Charging state enum

.. cpp:function:: bool AP_BattMonitor::is_charging(uint8_t instance) const

   Check if battery is charging.

   :param instance: Battery instance index
   :returns: true if charging

.. cpp:function:: uint8_t AP_BattMonitor::get_failsafe_priorities() const

   Get failsafe priority bitmask.

   :returns: Priority bitmask

Usage Example
------------

.. code-block:: cpp

   #include <AP_BattMonitor.h>

   AP_BattMonitor *battery;

   void setup() {
       battery = AP_BattMonitor::get_singleton();
       if (battery == nullptr) {
           Serial.println("Battery monitor not available");
           return;
       }
   }

   void loop() {
       // Read battery data
       battery->read();

       // Check health
       if (battery->healthy()) {
           // Get voltage
           float voltage = battery->voltage();
           Serial.printf("Voltage: %.2f V\n", voltage);

           // Get current
           float current = battery->current();
           Serial.printf("Current: %.2f A\n", current);

           // Get power
           float power = battery->power();
           Serial.printf("Power: %.2f W\n", power);

           // Get remaining capacity
           float remaining = battery->capacity_remaining_pct();
           Serial.printf("Remaining: %.1f %%\n", remaining);

           // Get consumed capacity
           int32_t consumed = battery->capacity_consumed_mah();
           Serial.printf("Consumed: %d mAh\n", (int)consumed);

           // Get temperature
           float temp = battery->temperature();
           if (temp > 0) {
               Serial.printf("Temperature: %.1f C\n", temp);
           }

           // Check failsafe
           if (battery->in_failsafe()) {
               Serial.println("WARNING: Battery failsafe active!");
           }
       }
   }

See Also
--------

- :doc:`../sensors` - Overview of sensor libraries
- :doc:`api/ap_gps` - GPS (for flight time estimation)
- **AP_BattMonitor_Backend** - Backend driver base class
- **AP_BattMonitor_Analog** - Analog battery monitor
- **AP_BattMonitor_SMBus** - SMBus smart battery
