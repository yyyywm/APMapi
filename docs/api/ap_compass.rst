AP_Compass Detailed Reference
===========================

.. contents::
   :local:
   :depth: 2

Header
------

**File:** ``libraries/AP_Compass/AP_Compass.h``

.. code-block:: cpp

   #include <AP_Compass.h>

Class Documentation
------------------

.. doxygenclass:: AP_Compass
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

Detailed Description
------------------

AP_Compass (also known as Compass) is the digital compass/magnetometer driver for ArduPilot.
It provides heading determination using the Earth's magnetic field, which is essential for
autonomous navigation and flight stability.

**Key Features:**

- Multiple magnetometer backend support (HMC5843, LIS3MDL, QMC5883L, etc.)
- Hard/soft iron calibration
- Motor compensation for interference from motors
- Automatic declination calculation
- Priority-based sensor selection

Inheritance
~~~~~~~~~~

This class does not inherit from any other class. It is a top-level driver class.

**Derived Classes:**

- :doxygen:`AP_Compass_AK09916` - AKM AK09916 magnetometer
- :doxygen:`AP_Compass_AK8963` - AKM AK8963 magnetometer
- :doxygen:`AP_Compass_BMM150` - Bosch BMM150 magnetometer
- :doxygen:`AP_Compass_HMC5843` - Honeywell HMC5843 magnetometer
- :doxygen:`AP_Compass_LIS3MDL` - ST LIS3MDL magnetometer
- :doxygen:`AP_Compass_QMC5883L` - QMC QMC5883L magnetometer

**Related Classes:**

- :doxygen:`AP_Compass_Backend` - Base class for compass backends

.. _ap_compass_public_types:

Public Types
-----------

.. cpp:enum:: AP_Compass::LearnType

   Compass calibration learning type.

   :noindex:

   ::

      NONE = 0,        // Do not learn offsets
      INFLIGHT = 1,    // Learn in-flight
      EKF = 2,         // Learn via EKF
      SAVE = 3         // Save learned values

.. _ap_compass_public_members:

Public Member Variables
----------------------

This class uses internal state structures. Access via member functions below.

.. _ap_compass_public_functions:

Public Member Functions
---------------------

Singleton
~~~~~~~~~

.. cpp:function:: static Compass* AP_Compass::get_singleton()

   Get singleton instance of the compass driver.

   :returns: Pointer to Compass instance, or nullptr if not available

   ::

      Compass *compass = Compass::get_singleton();
      if (compass == nullptr) {
          // Compass not available
      }

Initialization & Reading
~~~~~~~~~~~~~~~~~~~~~~~~

.. cpp:function:: bool AP_Compass::read()

   Read compass data from all sensors. Must be called in main loop.

   :returns: true if data was read successfully

.. cpp:function:: bool AP_Compass::available() const

   Check if compass is available and enabled.

   :returns: true if compass is available

Health & Status
~~~~~~~~~~~~~~

.. cpp:function:: bool AP_Compass::healthy(uint8_t i) const

   Check if specific compass instance is healthy.

   :param i: Compass instance index
   :returns: true if healthy

.. cpp:function:: bool AP_Compass::healthy(void) const

   Check if primary compass is healthy.

   :returns: true if healthy

.. cpp:function:: uint8_t AP_Compass::get_healthy_mask() const

   Get bitmask of healthy compass instances.

   :returns: Bitmask of healthy compasses

.. cpp:function:: bool AP_Compass::consistent() const

   Check if all compass readings are consistent.

   :returns: true if readings are consistent

Heading Calculation
~~~~~~~~~~~~~~~~~~

.. cpp:function:: float AP_Compass::calculate_heading(const Matrix3f &dcm_matrix) const

   Calculate heading using DCM rotation matrix.

   :param dcm_matrix: Direction Cosine Matrix
   :returns: Heading in radians (0 = North)

.. cpp:function:: float AP_Compass::calculate_heading(const Matrix3f &dcm_matrix, uint8_t i) const

   Calculate heading for specific compass instance.

   :param dcm_matrix: Direction Cosine Matrix
   :param i: Compass instance index
   :returns: Heading in radians

Magnetic Field Data
~~~~~~~~~~~~~~~~~~~

.. cpp:function:: const Vector3f& AP_Compass::get_field(uint8_t i) const

   Get magnetic field vector from specific compass.

   :param i: Compass instance index
   :returns: Magnetic field vector in milliGauss

.. cpp:function:: const Vector3f& AP_Compass::get_field(void) const

   Get magnetic field from primary compass.

   :returns: Magnetic field vector

.. cpp:function:: uint8_t AP_Compass::get_count(void) const

   Get number of compass instances.

   :returns: Number of compasses

Calibration
~~~~~~~~~~~

.. cpp:function:: void AP_Compass::set_offsets(uint8_t i, const Vector3f &offsets)

   Set calibration offsets for compass.

   :param i: Compass instance index
   :param offsets: Offset vector (X, Y, Z)

.. cpp:function:: void AP_Compass::save_offsets(uint8_t i)

   Save calibration offsets to persistent storage.

   :param i: Compass instance index

.. cpp:function:: void AP_Compass::set_and_save_offsets(uint8_t i, const Vector3f &offsets)

   Set and save calibration offsets.

   :param i: Compass instance index
   :param offsets: Offset vector

.. cpp:function:: void AP_Compass::set_and_save_diagonals(uint8_t i, const Vector3f &diagonals)

   Set soft iron calibration diagonal matrix.

   :param i: Compass instance index
   :param diagonals: Diagonal values

.. cpp:function:: void AP_Compass::set_and_save_offdiagonals(uint8_t i, const Vector3f &diagonals)

   Set soft iron calibration off-diagonal matrix.

   :param i: Compass instance index
   :param diagonals: Off-diagonal values

.. cpp:function:: bool AP_Compass::start_calibration_all(bool retry=false, bool autosave=false, float delay_sec=0.0f, bool autoreboot=false)

   Start calibration for all compasses.

   :param retry: Allow retry on failure
   :param autosave: Auto-save after calibration
   :param delay_sec: Delay before starting
   :param autoreboot: Reboot after calibration
   :returns: true if calibration started

.. cpp:function:: void AP_Compass::cancel_calibration_all()

   Cancel ongoing calibration.

.. cpp:function:: bool AP_Compass::is_calibrating() const

   Check if calibration is in progress.

   :returns: true if calibrating

Offset Access
~~~~~~~~~~~~~

.. cpp:function:: const Vector3f& AP_Compass::get_offsets(uint8_t i) const

   Get calibration offsets for compass.

   :param i: Compass instance index
   :returns: Offset vector

.. cpp:function:: const Vector3f& AP_Compass::get_diagonals(uint8_t i) const

   Get soft iron diagonal values.

   :param i: Compass instance index
   :returns: Diagonal vector

.. cpp:function:: const Vector3f& AP_Compass::get_offdiagonals(uint8_t i) const

   Get soft iron off-diagonal values.

   :param i: Compass instance index
   :returns: Off-diagonal vector

Declination
~~~~~~~~~~~

.. cpp:function:: void AP_Compass::set_declination(float radians, bool save_to_eeprom=true)

   Set magnetic declination.

   :param radians: Declination in radians
   :param save_to_eeprom: Whether to save

.. cpp:function:: float AP_Compass::get_declination() const

   Get current magnetic declination.

   :returns: Declination in radians

Motor Compensation
~~~~~~~~~~~~~~~~~~

.. cpp:function:: void AP_Compass::set_motor_compensation(uint8_t i, const Vector3f &motor_comp_factor)

   Set motor compensation factors.

   :param i: Compass instance index
   :param motor_comp_factor: Compensation vector

.. cpp:function:: const Vector3f& AP_Compass::get_motor_compensation(uint8_t i) const

   Get motor compensation factors.

   :param i: Compass instance index
   :returns: Compensation vector

.. cpp:function:: void AP_Compass::set_throttle(float thr_pct)

   Set current throttle percentage for motor compensation.

   :param thr_pct: Throttle percentage (0-1)

.. cpp:function:: void AP_Compass::motor_compensation_type(const uint8_t comp_type)

   Set motor compensation type.

   :param comp_type: Compensation type (0=disabled, 1=throttle, 2=current)

Usage Example
------------

.. code-block:: cpp

   #include <AP_Compass.h>

   Compass *compass;

   void setup() {
       compass = Compass::get_singleton();
       if (compass == nullptr) {
           Serial.println("Compass not available");
           return;
       }

       // Start calibration
       compass->start_calibration_all(false, true);
   }

   void loop() {
       // Read compass
       compass->read();

       // Check health
       if (compass->healthy()) {
           // Get magnetic field
           Vector3f field = compass->get_field();
           Serial.printf("Field: %.2f, %.2f, %.2f mGauss\n",
                       field.x, field.y, field.z);

           // Calculate heading (requires DCM from AHRS)
           // float heading = compass->calculate_heading(dcm);
           // Serial.printf("Heading: %.2f degrees\n", degrees(heading));
       }
   }

See Also
--------

- :doc:`../sensors` - Overview of sensor libraries
- :doc:`api/ap_gps` - GPS sensor
- :doc:`api/ap_baro` - Barometer sensor
- **AP_Compass_Backend** - Backend driver base class (see libraries/AP_Compass/)
- **AP_AHRS** - Uses compass for heading estimation
