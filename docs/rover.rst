Rover & Ground Vehicles
=======================

.. contents::
   :local:
   :depth: 2

This section covers libraries specifically for Rover and ground vehicles.

AR_Motors (Rover Motors)
----------------------

**Header:** ``libraries/AR_Motors/AR_Motors.h``

**Description:**
Motor control for ground vehicles with skid steering or ackermann steering.

**Steering Types:**

- Skid steering (tank turn)
- Ackermann steering (car-like)
- Differential steering

.. doxygenclass:: AR_Motors
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

**Usage Example:**

.. code-block:: cpp

   #include <AR_Motors.h>

   AR_Motors *motors = AR_Motors::get_singleton();

   // Set throttle (-1 to 1)
   motors->set_throttle(0.5f);

   // Set steering (-1 to 1)
   motors->set_steering(0.3f);

   // Or combined
   motors->set_throttle_and_steering(0.5f, 0.3f);

   // Arm
   motors->armed(true);

----

AR_WPNav (Rover Waypoint Navigation)
-----------------------------------

**Header:** ``libraries/AR_WPNav/AR_WPNav.h``

**Description:**
Waypoint navigation for rovers.

**Usage Example:**

.. code-block:: cpp

   #include <AR_WPNav.h>

   AR_WPNav *wpnav = AR_WPNav::get_singleton();

   // Set destination
   Location target;
   target.lat = 123456789;
   target.lng = 987654321;
   wpnav->set_destination(target);

   // Update navigation
   wpnav->update();

   // Get distance to target
   float distance = wpnav->get_distance_to_destination();

----

Rover Control Modes
------------------

**Acro** - Manual rate control
**Steering** - Steering with throttle
**Hold** - Hold position
**Manual** - Full manual control
**Auto** - Mission mode
**RTL** - Return to launch
**SmartRTL** - Smart return to launch

**Usage Example:**

.. code-block:: cpp

   // Get current mode
   Mode *mode = rover->mode();

   // Check mode
   if (mode == &rover->mode_auto) {
       // In auto mode
   }

   // Switch mode
   rover->mode()->mode_number = Mode::Number::RTL;

See Also
--------

- :doc:`control` - Overview of control libraries
- :doc:`sensors` - GPS, Compass
