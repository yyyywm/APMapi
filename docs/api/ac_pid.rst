AC_PID Detailed Reference
=======================

.. contents::
   :local:
   :depth: 2

Header
------

**File:** ``libraries/AC_PID/AC_PID.h``

.. code-block:: cpp

   #include <AC_PID.h>

Class Documentation
------------------

.. doxygenclass:: AC_PID
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

Detailed Description
------------------

AC_PID is a generic PID (Proportional-Integral-Derivative) controller implementation used throughout
ArduPilot for rate control, position control, and many other control loops.

**Key Features:**

- P (Proportional), I (Integral), D (Derivative) terms
- FF (Feedforward) term for improved response
- DFF (Derivative Feedforward) term
- Configurable filter frequencies for each term
- Integral windup protection
- Slew rate limiting
- PD limiting (proportional-derivative max output)
- Notch filter support for derivative

Inheritance
~~~~~~~~~~

This class does not inherit from any other class. It is a standalone controller class.

**Related Classes:**

- :doxygen:`AC_PID_2D` - 2D PID controller
- :doxygen:`AC_PI` - PI controller (no derivative)
- :doxygen:`AC_P` - P controller only

.. _ac_pid_public_functions:

Public Member Functions
---------------------

Constructor
~~~~~~~~~~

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

Main Control Methods
~~~~~~~~~~~~~~~~~~~

.. cpp:function:: float AC_PID::update_all(float target, float measurement, float dt, bool limit = false, float pd_scale = 1.0f, float i_scale = 1.0f)

   Run full PID update combining P, I, D terms.

   :param target: Target value (setpoint)
   :param measurement: Measured value (feedback)
   :param dt: Time delta since last update in seconds
   :param limit: True if output is being limited
   :param pd_scale: Scale factor for P and D terms
   :param i_scale: Scale factor for I term
   :returns: Control output (sum of P + I + D + FF)

.. cpp:function:: float AC_PID::update_error(float error, float dt, bool limit = false)

   Run PID with error input (target - measurement).

   :param error: Error (target - measurement)
   :param dt: Time delta in seconds
   :param limit: True if output is being limited
   :returns: Control output

Reset Methods
~~~~~~~~~~~~

.. cpp:function:: void AC_PID::reset_I()

   Reset integral term to zero. Call when changing setpoints or entering new flight mode.

.. cpp:function:: void AC_PID::reset_filter()

   Reset all filter states to zero.

Gain Setting Methods
~~~~~~~~~~~~~~~~~~~

.. cpp:function:: void AC_PID::set_kP(float v)

   Set proportional gain.

   :param v: Proportional gain value

.. cpp:function:: void AC_PID::set_kI(float v)

   Set integral gain.

   :param v: Integral gain value

.. cpp:function:: void AC_PID::set_kD(float v)

   Set derivative gain.

   :param v: Derivative gain value

.. cpp:function:: void AC_PID::set_ff(float v)

   Set feedforward gain.

   :param v: Feedforward gain value

.. cpp:function:: void AC_PID::set_imax(float v)

   Set integral limit (maximum absolute integral term).

   :param v: Maximum integral value

.. cpp:function:: void AC_PID::set_pdmax(float v)

   Set PD maximum limit.

   :param v: Maximum P+D output

.. cpp:function:: void AC_PID::set_filt_T_hz(float v)

   Set derivative filter time constant.

   :param v: Filter frequency in Hz

.. cpp:function:: void AC_PID::set_filt_E_hz(float v)

   Set error filter frequency.

   :param v: Filter frequency in Hz

.. cpp:function:: void AC_PID::set_filt_D_hz(float v)

   Set derivative input filter frequency.

   :param v: Filter frequency in Hz

.. cpp:function:: void AC_PID::set_slew_limit(float v)

   Set slew rate limit.

   :param v: Slew rate limit

.. cpp:function:: void AC_PID::set_kDff(float v)

   Set derivative feedforward gain.

   :param v: DFF gain value

Gain Getting Methods
~~~~~~~~~~~~~~~~~~~~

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

.. cpp:function:: float AC_PID::get_ff_component() const

   Get feedforward component.

   :returns: FF component value

.. cpp:function:: float AC_PID::get_dff_component() const

   Get derivative feedforward component.

   :returns: DFF component value

.. cpp:function:: float AC_PID::imax() const

   Get integral limit.

   :returns: Maximum integral value

.. cpp:function:: float AC_PID::pdmax() const

   Get PD maximum limit.

   :returns: Maximum P+D value

Information & Diagnostics
~~~~~~~~~~~~~~~~~~~~~~~~~

.. cpp:function:: const AP_PIDInfo& AC_PID::get_pid_info(void) const

   Get PID information structure.

   :returns: PID info containing target, actual, error, P, I, D, FF, DFF values

.. cpp:function:: float AC_PID::get_slew_rate(void) const

   Get current slew rate.

   :returns: Current slew rate

.. cpp:function:: void AC_PID::set_target_rate(float target)

   Set target rate directly.

   :param target: Target value

.. cpp:function:: void AC_PID::set_actual_rate(float actual)

   Set actual/measurement value directly.

   :param actual: Actual value

.. cpp:function:: void AC_PID::set_integrator(float i)

   Set integrator to specific value.

   :param i: Integrator value

Persistence
~~~~~~~~~~

.. cpp:function:: void AC_PID::load_gains()

   Load PID gains from parameters.

.. cpp:function:: void AC_PID::save_gains()

   Save PID gains to parameters.

Usage Example
------------

.. code-block:: cpp

   #include <AC_PID.h>

   // Create PID controller
   AC_PID pid(1.0f,   // P gain
              0.5f,   // I gain
              0.1f,   // D gain
              0.0f,   // FF gain
              1000.0f, // IMAX (integral limit)
              20.0f,   // derivative filter Hz
              2.0f,    // error filter Hz
              0.0f,    // derivative input filter Hz
              0.0f,    // slew rate max
              0.0f,    // slew rate tau
              0.0f);   // DFF

   void setup() {
       // Optionally load saved gains
       pid.load_gains();
   }

   void loop() {
       // In control loop (e.g., 100Hz)
       float target = 100.0f;      // Target value
       float measurement = 80.0f;   // Current measured value
       float dt = 0.01f;           // 10ms timestep

       // Run PID controller
       float output = pid.update_all(target, measurement, dt);

       // Apply output to motors or actuators
       // motors->set_throttle(output);

       // Get individual components for debugging
       float p_term = pid.get_p();
       float i_term = pid.get_i();
       float d_term = pid.get_d();
       float ff_term = pid.get_ff();

       Serial.printf("PID: total=%.2f P=%.2f I=%.2f D=%.2f FF=%.2f\n",
                   output, p_term, i_term, d_term, ff_term);

       // When changing modes or setpoints, reset integrator
       // pid.reset_I();
   }

See Also
--------

- :doc:`../control` - Overview of control libraries
- :doc:`../control` - AC_AttitudeControl (uses PID controllers internally)
- **AC_PID_2D** - 2D PID variant
- **AC_PI** - PI controller without derivative
