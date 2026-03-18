Mission, Parameters & Motors
===========================

.. contents::
   :local:
   :depth: 2

This section covers mission management, parameter system, and motor control.

AP_Mission (Mission Management)
------------------------------

**Header:** ``libraries/AP_Mission/AP_Mission.h``

**Description:**
Mission storage and execution system for autonomous flight.

.. doxygenclass:: AP_Mission
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

**Key Methods:**

- load_from_storage() - Load mission from storage
- start() - Start mission execution
- update() - Update mission state
- pause() - Pause mission
- resume() - Resume mission
- reset() - Reset mission

**Mission Commands:**

- NAV_WAYPOINT - Fly to waypoint
- NAV_LOITER_UNLIM - Loiter indefinitely
- NAV_LOITER_TURNS - Loiter for N turns
- NAV_LOITER_TIME - Loiter for N seconds
- NAV_RETURN_TO_LAUNCH - Return to home
- NAV_LAND - Land at location
- NAV_TAKEOFF - Takeoff

**Usage Example:**

.. code-block:: cpp

   AP_Mission *mission = AP_Mission::get_singleton();

   // Load mission from storage
   mission->load_from_storage();

   // Start mission
   mission->start();

   // In main loop
   mission->update();

   // Get current command
   AP_Mission::Mission_Command cmd;
   if (mission->get_current_nav_cmd(cmd)) {
       // Process current command
   }

----

AP_Param (Parameter System)
--------------------------

**Header:** ``libraries/AP_Param/AP_Param.h``

**Description:**
Parameter storage and management system for runtime configuration.

.. doxygenclass:: AP_Param
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

**Key Methods:**

- find() - Find parameter by name
- set() - Set parameter value
- save() - Save parameter to storage
- load() - Load parameter from storage
- get() - Get parameter value
- get_default() - Get default value

**Parameter Types:**

- AP_Float - Float parameter
- AP_Int8/AP_Int16/AP_Int32 - Integer parameters
- AP_UInt8/AP_UInt16/AP_UInt32 - Unsigned integer
- AP_Vector3f - Vector3f parameter
- AP_Enum - Enumerated parameter
- AP_Matrix3f - Matrix3f parameter

**Usage Example:**

.. code-block:: cpp

   // Find parameter
   AP_Float *p_param = AP_Param::find<float>("PSC_VEL_P");
   if (p_param) {
       float value = p_param->get();
       p_param->set(1.5f);
       p_param->save();
   }

   // Generic find
   AP_Param *param = AP_Param::find("PSC_VEL_P");
   if (param) {
       param->set(1.5f);
   }

**Related Classes:**

- AP_ParamT - Parameter template
- AP_Enum - Enum parameter

----

AP_Rally (Rally Points)
----------------------

**Header:** ``libraries/AP_Rally/AP_Rally.h``

**Description:**
Rally point storage for safe return-to-launch.

.. doxygenclass:: AP_Rally
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

**Usage Example:**

.. code-block:: cpp

   AP_Rally *rally = AP_Rally::get_singleton();

   // Get rally point count
   uint16_t count = rally->get_rally_point_count();

   // Get rally point
   Location rally_point;
   if (rally->get_rally_point(0, rally_point)) {
       // Use rally point
   }

----

AP_Motors (Motor Control)
-------------------------

**Header:** ``libraries/AP_Motors/AP_Motors.h``

**Description:**
Motor mixing and control for multirotor aircraft.

.. doxygenclass:: AP_Motors
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

**Specialized Classes:**

- AP_MotorsMulticopter - Multicopter motor control
- AP_MotorsMatrix - Matrix motor mixing
- AP_MotorsHeli - Helicopter motor control
- AP_Motors6DOF - 6-DOF motor control

**Key Methods:**

- armed() - Arm/disarm motors
- set_throttle() - Set motor throttle (0-1)
- set_roll() - Set roll input
- set_pitch() - Set pitch input
- set_yaw() - Set yaw input
- output() - Output to motors

**Usage Example:**

.. code-block:: cpp

   AP_Motors *motors = AP_Motors::get_singleton();

   // Arm motors
   motors->armed(true);

   // Set throttle (0.0 to 1.0)
   motors->set_throttle(0.5f);

   // Set attitude inputs
   motors->set_roll(roll_input);    // -1 to 1
   motors->set_pitch(pitch_input);  // -1 to 1
   motors->set_yaw(yaw_input);      // -1 to 1

   // Output to motors
   motors->output();

   // Disarm
   motors->armed(false);

See Also
--------

- :doc:`control` - Attitude and position control
- :doc:`safety` - Arming system
- **AP_MotorsMulticopter** - Multicopter-specific motor control
- **AP_MotorsMatrix** - Matrix mixing for multicopters
