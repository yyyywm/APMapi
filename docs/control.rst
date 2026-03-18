Control Libraries
=================

.. contents::
   :local:
   :depth: 2

This section covers the control libraries for PID controllers, attitude control,
and waypoint navigation.

AC_PID (PID Controller)
-----------------------

**Header:** ``libraries/AC_PID/AC_PID.h``

**Inheritance:** None (top-level class)

**Description:**
Generic PID (Proportional-Integral-Derivative) controller implementation. Used throughout
ArduPilot for rate control, position control, and many other control loops.

**Key Features:**

- P, I, D, FF (Feedforward) terms
- Configurable filter frequencies
- Integral windup protection
- Slew rate limiting

**Detailed Documentation:**

:doc:`api/ac_pid` - Detailed AC_PID API Reference

**Class Definition:**

.. doxygenclass:: AC_PID
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

**Constructor:**

.. cpp:function:: AC_PID::AC_PID(float initial_p, float initial_i, float initial_d, float initial_ff, float initial_imax, float initial_filt_T_hz, float initial_filt_E_hz, float initial_filt_D_hz, float initial_srmax, float initial_srtau, float initial_dff)

   Constructor with all parameters.

   :param initial_p: Initial proportional gain (P)
   :param initial_i: Initial integral gain (I)
   :param initial_d: Initial derivative gain (D)
   :param initial_ff: Initial feedforward gain (FF)
   :param initial_imax: Initial integral limit (imax)
   :param initial_filt_T_hz: Initial derivative filter frequency (Hz)
   :param initial_filt_E_hz: Initial error filter frequency (Hz)
   :param initial_filt_D_hz: Initial derivative input filter frequency (Hz)
   :param initial_srmax: Slew rate maximum
   :param initial_srtau: Slew rate time constant
   :param initial_dff: Initial derivative feedforward gain

**Main Control Methods:**

.. cpp:function:: float AC_PID::update_all(float target, float measurement, float dt)

   Run full PID update combining P, I, D terms.

   :param target: Target value (setpoint)
   :param measurement: Measured value (feedback)
   :param dt: Time delta since last update in seconds
   :returns: Control output (sum of P + I + D + FF)

.. cpp:function:: float AC_PID::update_error(float error, float dt)

   Run PID with error input (target - measurement).

   :param error: Error (target - measurement)
   :param dt: Time delta in seconds
   :returns: Control output

.. cpp:function:: void AC_PID::reset_I()

   Reset integral term to zero. Call when changing setpoints or entering new flight mode.

.. cpp:function:: void AC_PID::reset_I(float value)

   Reset integral term to specific value.

   :param value: Initial integral value

**Gain Setting Methods:**

.. cpp:function:: void AC_PID::set_kP(float v)

   Set proportional gain.

   :param v: Proportional gain value

.. cpp:function:: void AC_PID::set_kI(float v)

   Set integral gain.

   :param v: Integral gain value

.. cpp:function:: void AC_PID::set_kD(float v)

   Set derivative gain.

   :param v: Derivative gain value

.. cpp:function:: void AC_PID::set_kFF(float v)

   Set feedforward gain.

   :param v: Feedforward gain value

.. cpp:function:: void AC_PID::set_imax(float v)

   Set integral limit (maximum absolute integral term).

   :param v: Maximum integral value

.. cpp:function:: void AC_PID::set_filt_T(float hz)

   Set derivative filter time constant.

   :param hz: Filter frequency in Hz

**Gain Getting Methods:**

.. cpp:function:: float AC_PID::get_p() const

   Get proportional term from last update.

   :returns: P term value

.. cpp:function:: float AC_PID::get_i() const

   Get integral term from last update.

   :returns: I term value

.. cpp:function:: float AC_PID::get_d() const

   Get derivative term from last update.

   :returns: D term value

.. cpp:function:: float AC_PID::get_ff() const

   Get feedforward term from last update.

   :returns: FF term value

.. cpp:function:: float AC_PID::get_error() const

   Get last error value.

   :returns: Error (target - measurement)

**Usage Example:**

.. code-block:: cpp

   AC_PID pid;
   pid.set_kP(1.0f);
   pid.set_kI(0.5f);
   pid.set_kD(0.1f);
   pid.set_kFF(0.0f);
   pid.set_imax(1000.0f);

   // In control loop (e.g., 100Hz)
   float target = 100.0f;
   float measurement = 80.0f;
   float dt = 0.01f;  // 10ms
   float output = pid.update_all(target, measurement, dt);

   // When changing modes or setpoints
   pid.reset_I();

**Related Classes:**

- AC_PID_2D
- AC_PI
- AC_P

----

AC_AttitudeControl (Attitude Controller)
---------------------------------------

**Header:** ``libraries/AC_AttitudeControl/AC_AttitudeControl.h``

**Inheritance:** Inherits from :doxygen:`AC_AttitudeControl_Backend`

**Description:**
Attitude control for multirotor aircraft. Provides rate control and angle control
for roll, pitch, and yaw axes.

**Key Features:**

- Rate control (100Hz+)
- Angle control with quaternion support
- Attitude feedback control
- Throttle control

**Class Definition:**

.. doxygenclass:: AC_AttitudeControl
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

**Constructor:**

.. cpp:function:: AC_AttitudeControl::AC_AttitudeControl(AP_AHRS &ahrs, AP_Motors &motors)

   Constructor.

   :param ahrs: Reference to AHRS instance
   :param motors: Reference to Motors instance

**Main Control Methods:**

.. cpp:function:: void AC_AttitudeControl::set_attitude_target(const Quaternion &att_target)

   Set target attitude as quaternion.

   :param att_target: Target quaternion (w, x, y, z)

.. cpp:function:: void AC_AttitudeControl::set_attitude_target_euler(float roll, float pitch, float yaw)

   Set target attitude as euler angles.

   :param roll: Target roll angle in radians
   :param pitch: Target pitch angle in radians
   :param yaw: Target yaw angle in radians

.. cpp:function:: void AC_AttitudeControl::rate_controller_run()

   Run rate controllers (main control loop). Must be called at 100Hz+.
   Reads pilot input and runs rate PID controllers.

.. cpp:function:: void AC_AttitudeControl::angle_controller_run()

   Run angle controllers. Converts angle targets to rate targets and runs rate controllers.

**Rate Control Methods:**

.. cpp:function:: void AC_AttitudeControl::set_rate_roll(float rate_rads)

   Set roll rate target.

   :param rate_rads: Target rate in rad/s

.. cpp:function:: void AC_AttitudeControl::set_rate_pitch(float rate_rads)

   Set pitch rate target.

   :param rate_rads: Target rate in rad/s

.. cpp:function:: void AC_AttitudeControl::set_rate_yaw(float rate_rads)

   Set yaw rate target.

   :param rate_rads: Target rate in rad/s

**Angle Control Methods:**

.. cpp:function:: void AC_AttitudeControl::set_roll(float roll_rad)

   Set roll angle target.

   :param roll_rad: Target roll in radians

.. cpp:function:: void AC_AttitudeControl::set_pitch(float pitch_rad)

   Set pitch angle target.

   :param pitch_rad: Target pitch in radians

.. cpp:function:: void AC_AttitudeControl::set_yaw(float yaw_rad)

   Set yaw angle target.

   :param yaw_rad: Target yaw in radians

.. cpp:function:: void AC_AttitudeControl::set_throttle(float throttle)

   Set motor throttle (0-1 range).

   :param throttle: Throttle value (0 to 1)

**Specialized Classes:**

- AC_AttitudeControl_Multi (Multicopter)
- AC_AttitudeControl_Heli (Helicopter)
- AC_AttitudeControl_Sub (Submarine)

**Usage Example:**

.. code-block:: cpp

   AC_AttitudeControl *attitude = AC_AttitudeControl::get_singleton();

   // Method 1: Rate control
   attitude->set_rate_roll(input.roll);
   attitude->set_rate_pitch(input.pitch);
   attitude->set_rate_yaw(input.yaw);
   attitude->set_throttle(input.throttle);
   attitude->rate_controller_run();

   // Method 2: Angle control
   attitude->set_attitude_target_euler(roll, pitch, yaw);
   attitude->angle_controller_run();

   // Get current attitude
   Vector3f euler = attitude->get_roll_pitch_yaw();

----

AC_WPNav (Waypoint Navigation)
-----------------------------

**Header:** ``libraries/AC_WPNav/AC_WPNav.h``

**Inheritance:** None (top-level class)

**Description:**
Waypoint navigation for autonomous missions. Handles path planning and following
for autonomous flight.

**Key Features:**

- Waypoint tracking
- Path smoothing
- Loiter at waypoints
- Takeoff/Landing commands

**Class Definition:**

.. doxygenclass:: AC_WPNav
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

**Main Navigation Methods:**

.. cpp:function:: bool AC_WPNav::update_wpnav()

   Update waypoint navigation. Main control function.

   :returns: true if navigating

.. cpp:function:: void AC_WPNav::set_wp_destination(const Location &loc)

   Set waypoint destination.

   :param loc: Target Location (lat, lon, alt)

.. cpp:function:: bool AC_WPNav::get_wp_destination(Location &loc)

   Get current waypoint destination.

   :param loc: Output location
   :returns: true if destination is set

.. cpp:function:: bool AC_WPNav::is_wp_reached()

   Check if waypoint reached.

   :returns: true if current waypoint reached

.. cpp:function:: bool AC_WPNav::is_navigating()

   Check if currently navigating.

   :returns: true if navigating to waypoint

**Distance and Bearing:**

.. cpp:function:: float AC_WPNav::get_wp_distance_to_destination()

   Get distance to waypoint.

   :returns: Distance in meters

.. cpp:function:: float AC_WPNav::get_wp_bearing_to_destination()

   Get bearing to waypoint.

   :returns: Bearing in degrees (0-360)

**Usage Example:**

.. code-block:: cpp

   AC_WPNav *wpnav = AC_WPNav::get_singleton();

   // Set destination
   Location target;
   target.lat = 123456789;  // microdegrees
   target.lng = 987654321;
   target.alt = 10000;     // cm above home
   wpnav->set_wp_destination(target);

   // In main loop
   if (wpnav->update_wpnav()) {
       // Still navigating
   }

   // Check progress
   float distance = wpnav->get_wp_distance_to_destination();
   float bearing = wpnav->get_wp_bearing_to_destination();

   if (wpnav->is_wp_reached()) {
       // Waypoint reached, advance to next
   }

----

AC_Loiter (Loiter Controller)
-----------------------------

**Header:** ``libraries/AC_WPNav/AC_Loiter.h``

**Inheritance:** Part of AC_AttitudeControl

**Description:**
Position hold controller using GPS. Maintains hover position using position and velocity control.

**Class Definition:**

.. doxygenclass:: AC_Loiter
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

**Main Control Methods:**

.. cpp:function:: void AC_Loiter::init()

   Initialize loiter controller.

.. cpp:function:: void AC_Loiter::pos_control_start()

   Start position control.

.. cpp:function:: void AC_Loiter::update()

   Update loiter controller. Main control function.

**Target Setting:**

.. cpp:function:: void AC_Loiter::set_desired_position(float x, float y, float z)

   Set desired position.

   :param x: North position in meters
   :param y: East position in meters
   :param z: Altitude in meters

.. cpp:function:: void AC_Loiter::set_desired_velocity(Vector2f velocity_ef)

   Set desired velocity.

   :param velocity_ef: Target velocity

**State Checking:**

.. cpp:function:: bool AC_Loiter::is_active()

   Check if loiter is active.

   :returns: true if active

**Speed Control:**

.. cpp:function:: void AC_Loiter::set_speed_xy(float speed_cms)

   Set horizontal speed limit.

   :param speed_cms: Speed in cm/s

.. cpp:function:: void AC_Loiter::set_speed_z(float speed_cms)

   Set vertical speed limit.

   :param speed_cms: Speed in cm/s

**Usage Example:**

.. code-block:: cpp

   AC_Loiter *loiter = AC_Loiter::get_singleton();

   // Start loiter at current position
   loiter->init();
   loiter->pos_control_start();

   // In main loop
   loiter->update();

   // Check if active
   if (loiter->is_active()) {
       // Currently holding position
   }

   // Set new target position
   loiter->set_desired_position(x, y, z);

----

AC_PosControl (Position Control)
-------------------------------

**Header:** ``libraries/AC_AttitudeControl/AC_PosControl.h``

**Inheritance:** Part of AC_AttitudeControl

**Description:**
Position control for vehicles.

**Class Definition:**

.. doxygenclass:: AC_PosControl
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:
