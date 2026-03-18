AP_GPS Detailed Reference
=========================

.. contents::
   :local:
   :depth: 2

Header
------

**File:** ``libraries/AP_GPS/AP_GPS.h``

.. code-block:: cpp

   #include <AP_GPS.h>

Class Documentation
------------------

.. doxygenclass:: AP_GPS
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

Detailed Description
-------------------

AP_GPS is the core GPS driver for ArduPilot, supporting multiple GPS protocols including
NMEA, UBX, SBF, and more. It provides position, velocity, time, and satellite information
for autonomous navigation.

**Key Features:**

- Multiple GPS backend support (NMEA, UBX, SBF, ERB, etc.)
- RTK (Real-Time Kinematic) positioning support
- GPS blending for multiple sensors
- Singleton pattern for easy access

Inheritance
~~~~~~~~~~

This class does not inherit from any other class. It is a top-level driver class.

**Derived Classes:**

- :doxygen:`AP_GPS_UBLOX` - u-blox GPS driver
- :doxygen:`AP_GPS_NMEA` - NMEA GPS driver
- :doxygen:`AP_GPS_SBF` - Septentrio GPS driver

**Related Classes:**

- :doxygen:`AP_GPS_Backend` - Base class for GPS backends
- :doxygen:`AP_GPS_Blended` - Blended multi-GPS instance

.. _ap_gps_public_types:

Public Types
------------

.. cpp:enum:: AP_GPS::Status

   GPS fix status indicating the quality of the position fix.

   :noindex:

   ::

      NO_GPS = 0,                    // No GPS detected
      NO_FIX = 1,                    // No position fix
      GPS_OK_FIX_2D = 2,             // 2D position fix
      GPS_OK_FIX_3D = 3,             // 3D position fix
      GPS_OK_FIX_3D_DGPS = 4,        // 3D with DGPS
      GPS_OK_FIX_3D_RTK_FLOAT = 5,   // 3D with RTK float
      GPS_OK_FIX_3D_RTK_FIXED = 6    // 3D with RTK fixed

.. cpp:enum:: AP_GPS::GPSEngine

   GPS engine/serial port setting.

.. cpp:enum:: AP_GPS::GPS_Status

   Alias for Status enum for backward compatibility.

.. _ap_gps_public_members:

Public Member Variables
-----------------------

.. cpp:member:: AP_GPS::Params AP_GPS::params[GPS_MAX_RECEIVERS]

   GPS parameters for each instance. Contains configuration like GPS_TYPE, GPS_RATE,
   GPS_POS_X, GPS_POS_Y, GPS_POS_Z for antenna position.

.. cpp:member:: AP_GPS::GPS_State AP_GPS::state[GPS_MAX_RECEIVERS]

   GPS state data for each instance. Contains position, velocity, time, satellite count, etc.

.. cpp:member:: AP_GPS::GPS_RawData AP_GPS::raw

   Raw GPS data including detailed satellite information.

.. _ap_gps_public_functions:

Public Member Functions
-----------------------

Initialization
~~~~~~~~~~~~~~

.. cpp:function:: void AP_GPS::init()

   Initialize GPS driver. Should be called once at system startup.

   ::

      // Typical usage in setup()
      gps->init();

.. cpp:function:: void AP_GPS::update()

   Update GPS data. Must be called in main loop at 10-20Hz.

   ::

      // Typical usage in main loop
      gps->update();

Singleton
~~~~~~~~~

.. cpp:function:: AP_GPS* AP_GPS::get_singleton()

   Get singleton instance.

   :returns: Pointer to global GPS instance, or nullptr if not available

   ::

      AP_GPS *gps = AP_GPS::get_singleton();
      if (gps == nullptr) {
          // GPS not available
      }

Status Checking
~~~~~~~~~~~~~~~

.. cpp:function:: AP_GPS::Status AP_GPS::status() const

   Get current GPS fix status of primary instance.

   :returns: GPS_Status enum (NO_GPS, NO_FIX, GPS_OK_FIX_2D, GPS_OK_FIX_3D, etc.)

.. cpp:function:: AP_GPS::Status AP_GPS::status(uint8_t instance) const

   Get GPS fix status for specific instance.

   :param instance: GPS instance index (0 or 1)
   :returns: GPS_Status enum

.. cpp:function:: uint8_t AP_GPS::num_sats() const

   Get number of satellites being used for position fix.

   :returns: Number of satellites (0-50)

.. cpp:function:: uint8_t AP_GPS::num_sensors() const

   Get number of GPS sensors detected.

   :returns: Number of GPS sensors

.. cpp:function:: uint8_t AP_GPS::primary_sensor() const

   Get index of primary (best) GPS sensor.

   :returns: Instance index of primary sensor

Position Data
~~~~~~~~~~~~~

.. cpp:function:: const Location& AP_GPS::location() const

   Get current GPS location as Location object.

   :returns: Location struct containing:

      - lat: int32_t in 1e-7 degrees
      - lng: int32_t in 1e-7 degrees
      - alt: int32_t in centimeters

.. cpp:function:: const Location& AP_GPS::location(uint8_t instance) const

   Get GPS location for specific instance.

   :param instance: GPS instance index
   :returns: Location struct

Velocity Data
~~~~~~~~~~~~~

.. cpp:function:: const Vector3f& AP_GPS::velocity() const

   Get ground velocity in NED (North-East-Down) frame.

   :returns: Vector3f containing velocity in m/s (x=North, y=East, z=Down)

.. cpp:function:: float AP_GPS::ground_speed() const

   Get horizontal ground speed magnitude.

   :returns: Ground speed in m/s

.. cpp:function:: float AP_GPS::ground_course() const

   Get ground course (direction of movement).

   :returns: Course in degrees (0-360, clockwise from North)

.. cpp:function:: int32_t AP_GPS::ground_course_cd() const

   Get ground course in centi-degrees.

   :returns: Course in centi-degrees (0-36000)

Accuracy Data
~~~~~~~~~~~~~

.. cpp:function:: bool AP_GPS::speed_accuracy(float &sacc) const

   Get estimated speed accuracy.

   :param sacc: Output parameter for speed accuracy in m/s
   :returns: true if accuracy data is available

   ::

      float speed_accuracy;
      if (gps->speed_accuracy(speed_accuracy)) {
          // Use speed_accuracy
      }

.. cpp:function:: bool AP_GPS::horizontal_accuracy(float &hacc) const

   Get estimated horizontal position accuracy.

   :param hacc: Output parameter for horizontal accuracy in m
   :returns: true if accuracy data is available

.. cpp:function:: bool AP_GPS::vertical_accuracy(float &vacc) const

   Get estimated vertical position accuracy.

   :param vacc: Output parameter for vertical accuracy in m
   :returns: true if accuracy data is available

Time Data
~~~~~~~~~

.. cpp:function:: uint32_t AP_GPS::time_week_ms() const

   Get GPS time in milliseconds since GPS week start.

   :returns: Time in milliseconds

.. cpp:function:: uint16_t AP_GPS::time_week() const

   Get GPS week number (since GPS epoch January 6, 1980).

   :returns: Week number

HDOP/VDOP
~~~~~~~~~

.. cpp:function:: uint16_t AP_GPS::get_hdop() const

   Get horizontal dilution of precision (HDOP).

   :returns: HDOP scaled by 100 (155 = 1.55 HDOP)

.. cpp:function:: uint16_t AP_GPS::get_vdop() const

   Get vertical dilution of precision (VDOP).

   :returns: VDOP scaled by 100

Configuration
~~~~~~~~~~~~~

.. cpp:function:: void AP_GPS::set_default_type_for_gps1(uint8_t default_type)

   Set default GPS type for GPS1.

   :param default_type: GPS type enum value (e.g., GPS_TYPE_UBLOX)

RTK Support
~~~~~~~~~~~

.. cpp:function:: bool AP_GPS::is_rtk_base(uint8_t instance) const

   Check if GPS is operating as RTK base station.

   :param instance: GPS instance index
   :returns: true if RTK base

.. cpp:function:: bool AP_GPS::is_rtk_rover(uint8_t instance) const

   Check if GPS is operating as RTK rover.

   :param instance: GPS instance index
   :returns: true if RTK rover

Complete Usage Example
---------------------

.. code-block:: cpp

   #include <AP_GPS.h>

   AP_GPS *gps;

   void setup() {
       gps = AP_GPS::get_singleton();
       if (gps == nullptr) {
           Serial.println("GPS not available");
           return;
       }
       gps->init();
   }

   void loop() {
       // Update at 10Hz
       gps->update();

       // Check status
       AP_GPS::Status status = gps->status();
       if (status >= AP_GPS::GPS_OK_FIX_3D) {
           // Get position
           Location loc = gps->location();
           Serial.printf("Position: %d, %d, %d\n",
                       loc.lat, loc.lng, loc.alt);

           // Get velocity
           Vector3f vel = gps->velocity();
           Serial.printf("Velocity: %.2f, %.2f, %.2f m/s\n",
                       vel.x, vel.y, vel.z);

           // Get ground speed and course
           float ground_speed = gps->ground_speed();
           float ground_course = gps->ground_course();
           Serial.printf("Ground: %.2f m/s at %.1f degrees\n",
                       ground_speed, ground_course);

           // Get satellite count
           uint8_t num_sats = gps->num_sats();
           Serial.printf("Satellites: %d\n", num_sats);

           // Get accuracy
           float speed_acc, horiz_acc, vert_acc;
           gps->speed_accuracy(speed_acc);
           gps->horizontal_accuracy(horiz_acc);
           gps->vertical_accuracy(vert_acc);
           Serial.printf("Accuracy: speed=%.2f, horiz=%.2f, vert=%.2f\n",
                       speed_acc, horiz_acc, vert_acc);
       }
   }

See Also
--------

- :doc:`../sensors` - Overview of sensor libraries
- :doc:`../sensors` - Sensors overview
- **AP_GPS_UBLOX** - u-blox specific driver (see libraries/AP_GPS/)
- **AP_GPS_Backend** - Backend driver base class (see libraries/AP_GPS/)
- **AP_GPS_Blended** - Multi-GPS blending (see libraries/AP_GPS/)
