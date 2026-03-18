AP_AHRS Detailed Reference
=======================

.. contents::
   :local:
   :depth: 2

Header
------

**File:** ``libraries/AP_AHRS/AP_AHRS.h``

.. code-block:: cpp

   #include <AP_AHRS.h>

Class Documentation
------------------

.. doxygenclass:: AP_AHRS
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

Detailed Description
------------------

AP_AHRS (Attitude and Heading Reference System) is the central navigation system for ArduPilot.
It uses sensor fusion (Extended Kalman Filter - EKF) to combine data from GPS, compass, gyroscopes,
and accelerometers to provide accurate attitude estimation.

**Key Features:**

- Extended Kalman Filter (EKF) for attitude estimation
- GPS fusion for position
- Compass fusion for heading
- Sensor redundancy handling
- Multiple EKF lanes for safety
- Airspeed estimation
- Wind estimation

Inheritance
~~~~~~~~~~

This class does not inherit from any other class. It is a top-level class.

**Related Classes:**

- :doxygen:`AP_AHRS_View` - View into another AHRS instance
- :doxygen:`AP_AHRS_Backend` - Base class for AHRS backends
- EKF2/EKF3 - Extended Kalman Filter implementations

.. _ap_ahrs_public_types:

Public Types
-----------

.. cpp:enum:: AP_AHRS::Status

   Navigation/AHRS status.

   :noindex:

   ::

      NO_FIX = 0,         // No position fix
      FIX_2D = 1,         // 2D position fix
      FIX_3D = 2,         // 3D position fix
      DR = 3,             // Dead reckoning
      INTERNAL = 4,       // Internal navigation
      EXTERNAL = 5        // External navigation

.. cpp:enum:: AP_AHRS::EKFType

   EKF type selection.

   :noindex:

   ::

      NONE = 0,           // DCM (simple filter)
      EKF2 = 1,           // EKF2
      EKF3 = 2,           // EKF3

.. _ap_ahrs_public_functions:

Public Member Functions
---------------------

Singleton
~~~~~~~~~

.. cpp:function:: static AP_AHRS* AP_AHRS::get_singleton()

   Get singleton instance of AHRS.

   :returns: Pointer to AP_AHRS instance, or nullptr if not available

   ::

      AP_AHRS &ahrs = AP_AHRS::get_singleton();

Initialization & Update
~~~~~~~~~~~~~~~~~~~~~~

.. cpp:function:: void AP_AHRS::init(void)

   Initialize AHRS. Must be called once at startup.

.. cpp:function:: void AP_AHRS::update(bool skip_ins_update=false)

   Update AHRS estimates. Must be called in main loop (typically 100Hz).

   :param skip_ins_update: Skip INS update if true

.. cpp:function:: void AP_AHRS::reset()

   Reset AHRS to current sensor values.

Attitude (Euler Angles)
~~~~~~~~~~~~~~~~~~~~~~

.. cpp:function:: float AP_AHRS::get_roll() const

   Get current roll angle.

   :returns: Roll angle in radians

.. cpp:function:: float AP_AHRS::get_pitch() const

   Get current pitch angle.

   :returns: Pitch angle in radians

.. cpp:function:: float AP_AHRS::get_yaw() const

   Get current yaw angle.

   :returns: Yaw angle in radians

.. cpp:function:: float AP_AHRS::get_roll_deg() const

   Get current roll angle in degrees.

   :returns: Roll angle in degrees

.. cpp:function:: float AP_AHRS::get_pitch_deg() const

   Get current pitch angle in degrees.

   :returns: Pitch angle in degrees

.. cpp:function:: float AP_AHRS::get_yaw_deg() const

   Get current yaw angle in degrees.

   :returns: Yaw angle in degrees

.. cpp:function:: Vector3f get_roll_pitch_yaw() const

   Get all euler angles as a vector.

   :returns: Vector3f containing roll, pitch, yaw in radians

Quaternion
~~~~~~~~~~

.. cpp:function:: bool AP_AHRS::get_quaternion(Quaternion &quat) const

   Get current attitude as quaternion.

   :param quat: Output quaternion (w, x, y, z)
   :returns: true if quaternion is available

Rotation Matrices
~~~~~~~~~~~~~~~~~

.. cpp:function:: const Matrix3f& AP_AHRS::get_rotation_body_to_ned(void) const

   Get rotation matrix from body to NED frame.

   :returns: 3x3 rotation matrix

Gyro & Accelerometer
~~~~~~~~~~~~~~~~~~~

.. cpp:function:: const Vector3f& AP_AHRS::get_gyro(void) const

   Get estimated gyro values.

   :returns: Gyro vector in rad/s

.. cpp:function:: const Vector3f& AP_AHRS::get_accel(void) const

   Get estimated accelerometer values.

   :returns: Acceleration vector in m/s^2

.. cpp:function:: const Vector3f &get_accel_ef() const

   Get acceleration in earth frame.

   :returns: Earth-frame acceleration

Position
~~~~~~~~

.. cpp:function:: bool AP_AHRS::get_location(Location &loc) const

   Get current GPS location.

   :param loc: Output Location struct
   :returns: true if location is available

.. cpp:function:: bool AP_AHRS::get_origin(Location &ret) const

   Get navigation origin location.

   :param loc: Output Location struct
   :returns: true if origin is set

.. cpp:function:: bool AP_AHRS::get_velocity_NED(Vector3f &vec) const

   Get velocity in NED frame.

   :param vec: Output velocity vector (m/s)
   :returns: true if velocity is available

Velocity
~~~~~~~~

.. cpp:function:: float AP_AHRS::groundspeed(void) const

   Get ground speed magnitude.

   :returns: Ground speed in m/s

.. cpp:function:: const Vector2f& AP_AHRS::groundspeed_vector() const

   Get ground speed as 2D vector.

   :returns: N/E velocity in m/s

Airspeed
~~~~~~~~

.. cpp:function:: bool AP_AHRS::airspeed_EAS(float &airspeed_ret) const

   Get Equivalent Airspeed (EAS).

   :param airspeed_ret: Output airspeed in m/s
   :returns: true if airspeed is available

.. cpp:function:: bool AP_AHRS::airspeed_TAS(float &airspeed_ret) const

   Get True Airspeed (TAS).

   :param airspeed_ret: Output airspeed in m/s
   :returns: true if airspeed is available

.. cpp:function:: float AP_AHRS::get_EAS2TAS(void) const

   Get EAS to TAS conversion factor.

   :returns: Conversion factor

Wind Estimation
~~~~~~~~~~~~~~~

.. cpp:function:: const Vector3f& AP_AHRS::wind_estimate() const

   Get estimated wind velocity.

   :returns: Wind vector in NED frame (m/s)

.. cpp:function:: bool AP_AHRS::wind_estimate(Vector3f &wind) const

   Get estimated wind velocity.

   :param wind: Output wind vector
   :returns: true if wind estimate is available

.. cpp:function:: float AP_AHRS::head_wind(void) const

   Get head wind component.

   :returns: Head wind speed in m/s

Health & Status
~~~~~~~~~~~~~~~

.. cpp:function:: bool AP_AHRS::healthy() const

   Check if AHRS is healthy.

   :returns: true if healthy

.. cpp:function:: bool AP_AHRS::initialised() const

   Check if AHRS is initialized.

   :returns: true if initialized

.. cpp:function:: bool AP_AHRS::get_filter_status(nav_filter_status &status) const

   Get EKF filter status.

   :param status: Output status structure
   :returns: true if status available

Home Position
~~~~~~~~~~~~~

.. cpp:function:: bool AP_AHRS::home_is_set(void) const

   Check if home position is set.

   :returns: true if home is set

.. cpp:function:: bool AP_AHRS::set_home(const Location &loc)

   Set home position.

   :param loc: Home location
   :returns: true if successful

.. cpp:function:: const Location& AP_AHRS::get_home(void) const

   Get home position.

   :returns: Home location

Trim Values
~~~~~~~~~~~

.. cpp:function:: const Vector3f& AP_AHRS::get_trim() const

   Get trim values.

   :returns: Trim vector (roll, pitch, yaw) in radians

.. cpp:function:: void AP_AHRS::set_trim(const Vector3f &new_trim)

   Set trim values.

   :param new_trim: Trim vector

.. cpp:function:: void AP_AHRS::add_trim(float roll_in_radians, float pitch_in_radians, bool save_to_eeprom=true)

   Add trim offset.

   :param roll_in_radians: Roll offset
   :param pitch_in_radians: Pitch offset
   :param save_to_eeprom: Whether to save

EKF Control
~~~~~~~~~~~

.. cpp:function:: void AP_AHRS::check_lane_switch(void)

   Check and perform EKF lane switch if needed.

.. cpp:function:: void AP_AHRS::request_yaw_reset(void)

   Request EKF yaw reset.

.. cpp:function:: EKFType AP_AHRS::active_EKF_type(void) const

   Get currently active EKF type.

   :returns: Active EKF type

Usage Example
------------

.. code-block:: cpp

   #include <AP_AHRS.h>

   AP_AHRS &ahrs = AP_AHRS::get_singleton();

   void setup() {
       // Initialize AHRS
       ahrs.init();
   }

   void loop() {
       // Update AHRS (typically 100Hz)
       ahrs.update();

       // Get attitude
       float roll = ahrs.get_roll();      // radians
       float pitch = ahrs.get_pitch();    // radians
       float yaw = ahrs.get_yaw();        // radians

       // Get as degrees
       float roll_deg = ahrs.get_roll_deg();
       float pitch_deg = ahrs.get_pitch_deg();
       float yaw_deg = ahrs.get_yaw_deg();

       Serial.printf("Attitude: R=%.1f, P=%.1f, Y=%.1f\n",
                   roll_deg, pitch_deg, yaw_deg);

       // Get ground speed
       float ground_speed = ahrs.groundspeed();
       Serial.printf("Ground Speed: %.2f m/s\n", ground_speed);

       // Get position
       Location loc;
       if (ahrs.get_location(loc)) {
           Serial.printf("Position: %.6f, %.6f, %.0f\n",
                       loc.lat / 1e7, loc.lng / 1e7, loc.alt / 100.0);
       }

       // Get velocity
       Vector3f vel;
       if (ahrs.get_velocity_NED(vel)) {
           Serial.printf("Velocity: N=%.2f, E=%.2f, D=%.2f m/s\n",
                       vel.x, vel.y, vel.z);
       }

       // Get wind estimate
       Vector3f wind = ahrs.wind_estimate();
       Serial.printf("Wind: N=%.2f, E=%.2f, D=%.2f m/s\n",
                   wind.x, wind.y, wind.z);
   }

See Also
--------

- :doc:`../sensors` - Overview of sensor libraries
- :doc:`api/ap_gps` - GPS sensor for position
- :doc:`api/ap_compass` - Compass for heading
- :doc:`api/ap_baro` - Barometer for altitude
- :doc:`../control` - Control libraries (uses AHRS)
