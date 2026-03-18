AP_Baro Detailed Reference
=========================

.. contents::
   :local:
   :depth: 2

Header
------

**File:** ``libraries/AP_Baro/AP_Baro.h``

.. code-block:: cpp

   #include <AP_Baro.h>

Class Documentation
-------------------

.. doxygenclass:: AP_Baro
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

Detailed Description
-------------------

AP_Baro is the core barometer (air pressure) sensor driver for ArduPilot. It provides
altitude estimation based on atmospheric pressure readings, which is critical for
maintaining altitude in fixed-wing aircraft and for altitude hold in multirotors.

**Key Features:**

- Multiple barometer backend support (BMP280, MS5611, BMP388, etc.)
- Altitude calculation using barometric formula
- Pressure correction for temperature and wind effects
- Ground pressure/temperature tracking
- EAS (Equivalent Airspeed) to TAS (True Airspeed) conversion
- Sensor fusion with GPS for improved accuracy

Inheritance
~~~~~~~~~~

This class does not inherit from any other class. It is a top-level driver class.

**Derived Classes:**

- :doxygen:`AP_Baro_BMP280` - Bosch BMP280 barometer
- :doxygen:`AP_Baro_MS5611` - Measurement Specialties MS5611 barometer
- :doxygen:`AP_Baro_BMP388` - Bosch BMP388 barometer
- :doxygen:`AP_Baro_BMP581` - Bosch BMP581 barometer

**Related Classes:**

- :doxygen:`AP_Baro_Backend` - Base class for barometer backends

.. _ap_baro_public_types:

Public Types
-----------

.. cpp:enum:: AP_Baro::baro_type_t

   Barometer type/sensor model.

   :noindex:

   ::

      BARO_TYPE_AIRPRESSURE = 0,  // Standard air pressure sensor
      BARO_TYPE_WIND = 1,          // Wind pressure sensor
      BARO_TYPE_WIND_TUNNEL = 2   // Wind tunnel pressure sensor

.. _ap_baro_public_members:

Public Member Variables
----------------------

.. cpp:member:: AP_Baro::sensor sensors[BARO_MAX_INSTANCES]

   Array of barometer sensor data structures containing pressure, temperature, altitude, etc.

.. _ap_baro_public_functions:

Public Member Functions
---------------------

Singleton
~~~~~~~~~

.. cpp:function:: static AP_Baro* AP_Baro::get_singleton(void)

   Get singleton instance of the barometer driver.

   :returns: Pointer to AP_Baro instance, or nullptr if not available

   ::

      AP_Baro *baro = AP_Baro::get_singleton();
      if (baro == nullptr) {
          // Baro not available
      }

Initialization & Update
~~~~~~~~~~~~~~~~~~~~~~~

.. cpp:function:: void AP_Baro::update(void)

   Update barometer readings. Must be called in main loop.

.. cpp:function:: void AP_Baro::calibrate(bool save=true)

   Calibrate barometer. Saves calibration if save is true.

   :param save: Whether to save calibration to persistent storage

.. cpp:function:: void AP_Baro::update_calibration(void)

   Update running calibration parameters.

Health & Status
~~~~~~~~~~~~~~~

.. cpp:function:: bool AP_Baro::healthy(void) const

   Check if primary barometer is healthy.

   :returns: true if barometer is healthy

.. cpp:function:: bool AP_Baro::healthy(uint8_t instance) const

   Check if specific barometer instance is healthy.

   :param instance: Barometer instance index
   :returns: true if healthy

.. cpp:function:: bool AP_Baro::all_healthy(void) const

   Check if all barometers are healthy.

   :returns: true if all barometers are healthy

.. cpp:function:: uint8_t AP_Baro::get_primary(void) const

   Get primary barometer instance.

   :returns: Primary barometer instance index

Pressure Data
~~~~~~~~~~~~

.. cpp:function:: float AP_Baro::get_pressure(void) const

   Get current pressure from primary barometer.

   :returns: Pressure in Pa

.. cpp:function:: float AP_Baro::get_pressure(uint8_t instance) const

   Get pressure from specific barometer instance.

   :param instance: Barometer instance index
   :returns: Pressure in Pa

.. cpp:function:: const Vector3f& AP_Baro::get_dynamic_pressure(uint8_t instance) const

   Get dynamic pressure vector (for airspeed calculation).

   :param instance: Barometer instance index
   :returns: Vector3f with dynamic pressure

.. cpp:function:: float AP_Baro::get_corrected_pressure(uint8_t instance) const

   Get corrected pressure (with wind/temperature corrections).

   :param instance: Barometer instance index
   :returns: Corrected pressure in Pa

Temperature Data
~~~~~~~~~~~~~~~~

.. cpp:function:: float AP_Baro::get_temperature(void) const

   Get temperature from primary barometer.

   :returns: Temperature in Celsius

.. cpp:function:: float AP_Baro::get_temperature(uint8_t instance) const

   Get temperature from specific barometer instance.

   :param instance: Barometer instance index
   :returns: Temperature in Celsius

Altitude Data
~~~~~~~~~~~~

.. cpp:function:: float AP_Baro::get_altitude(void) const

   Get altitude estimate from primary barometer.

   :returns: Altitude in meters (relative to ground)

.. cpp:function:: float AP_Baro::get_altitude(uint8_t instance) const

   Get altitude from specific barometer instance.

   :param instance: Barometer instance index
   :returns: Altitude in meters

.. cpp:function:: float AP_Baro::get_altitude_AMSL(uint8_t instance) const

   Get altitude above mean sea level (AMSL).

   :param instance: Barometer instance index
   :returns: Altitude in meters AMSL

.. cpp:function:: float AP_Baro::get_altitude_AMSL(void) const

   Get AMSL altitude from primary barometer.

   :returns: Altitude in meters AMSL

Climb Rate
~~~~~~~~~~

.. cpp:function:: float AP_Baro::get_climb_rate(void)

   Get estimated climb rate.

   :returns: Climb rate in m/s

Ground Reference
~~~~~~~~~~~~~~~~

.. cpp:function:: float AP_Baro::get_ground_pressure(void) const

   Get ground pressure (set during calibration).

   :returns: Ground pressure in Pa

.. cpp:function:: float AP_Baro::get_ground_temperature(void) const

   Get ground temperature (for altitude calculations).

   :returns: Ground temperature in Celsius

Static Altitude Methods
~~~~~~~~~~~~~~~~~~~~~~

.. cpp:function:: static float AP_Baro::get_altitude_from_pressure(float pressure) const

   Calculate altitude from pressure (barometric formula).

   :param pressure: Pressure in Pa
   :returns: Altitude in meters

.. cpp:function:: static float AP_Baro::get_sealevel_pressure(float pressure, float altitude) const

   Calculate sea level pressure from measured pressure and altitude.

   :param pressure: Measured pressure in Pa
   :param altitude: Current altitude in meters
   :returns: Sea level pressure in Pa

.. cpp:function:: float AP_Baro::get_altitude_difference(float base_pressure, float pressure) const

   Calculate altitude difference between two pressures.

   :param base_pressure: Base pressure in Pa
   :param pressure: Current pressure in Pa
   :returns: Altitude difference in meters

EAS/TAS Conversion
~~~~~~~~~~~~~~~~~~

.. cpp:function:: static float AP_Baro::get_EAS2TAS_for_alt_amsl(float alt_amsl)

   Get Equivalent Airspeed to True Airspeed ratio for given altitude.

   :param alt_amsl: Altitude above mean sea level in meters
   :returns: EAS2TAS ratio

.. cpp:function:: static float AP_Baro::get_air_density_for_alt_amsl(float alt_amsl)

   Get air density ratio for given altitude.

   :param alt_amsl: Altitude above mean sea level in meters
   :returns: Air density ratio (relative to sea level)

Usage Example
------------

.. code-block:: cpp

   #include <AP_Baro.h>

   AP_Baro *baro;

   void setup() {
       baro = AP_Baro::get_singleton();
       if (baro == nullptr) {
           Serial.println("Baro not available");
           return;
       }

       // Calibrate barometer on startup
       baro->calibrate(true);
   }

   void loop() {
       // Update barometer
       baro->update();

       // Check health
       if (baro->healthy()) {
           // Get altitude
           float altitude = baro->get_altitude();
           Serial.printf("Altitude: %.2f m\n", altitude);

           // Get pressure
           float pressure = baro->get_pressure();
           Serial.printf("Pressure: %.2f Pa\n", pressure);

           // Get temperature
           float temperature = baro->get_temperature();
           Serial.printf("Temperature: %.2f C\n", temperature);

           // Get climb rate
           float climb_rate = baro->get_climb_rate();
           Serial.printf("Climb Rate: %.2f m/s\n", climb_rate);
       }
   }

See Also
--------

- :doc:`../sensors` - Overview of sensor libraries
- :doc:`api/ap_gps` - GPS sensor (often used with baro for altitude)
- **AP_Baro_Backend** - Backend driver base class (see libraries/AP_Baro/)
- **AP_Baro_MS5611** - Common barometer sensor driver
