# ArduPilot API Reference Documentation

![ArduPilot](https://ardupilot.org/dev/images/ardupilot_logo.png)

This is the API reference documentation for [ArduPilot](https://github.com/ArduPilot/ardupilot), an advanced, full-featured, open-source autopilot software suite for unmanned vehicles.

## About

The ArduPilot API Reference provides comprehensive documentation for the core libraries used in ArduPilot, covering:

- **Sensors**: GPS, Barometer, Compass, Airspeed, AHRS, RangeFinder
- **Navigation**: EKF, Terrain Following, Optical Flow
- **Control**: PID Controllers, Attitude Control, Waypoint Navigation
- **Communication**: MAVLink, RC Input, Telemetry
- **Power**: Battery Monitoring, RPM Sensing
- **Safety**: Arming Checks, Geofence, Failsafe Procedures
- **CAN Bus**: DroneCAN Support

### Supported Vehicles

- Multicopters (Copter)
- Fixed-wing Aircraft (Plane)
- Ground Vehicles (Rover)
- Submarines (ArduSub)

## Documentation Version

This documentation is generated from ArduPilot source code. The current version is noted at the bottom of each page.

**Last Updated**: 2026-03-19

## Local Development

### Prerequisites

- Python 3.11+
- Sphinx
- Doxygen

### Setup

1. Clone this repository:

```bash
git clone https://github.com/your-username/APMapi.git
cd APMapi
```

2. Install dependencies:

```bash
pip install -r src/requirements.txt
```

3. (Optional) If you want to regenerate the Doxygen XML from source:

```bash
# Requires doxygen installed
./src/build.sh /path/to/ardupilot/libraries
```

4. Build the documentation:

```bash
cd docs
sphinx-build -b html . ../build/html
```

5. View locally:

Open `build/html/index.html` in your browser, or use a local server:

```bash
cd build/html
python -m http.server 8000
```

Then visit `http://localhost:8000`

## GitHub Pages Deployment

This documentation is automatically deployed to GitHub Pages via GitHub Actions.

- **Production URL**: `https://your-username.github.io/APMapi/`

The deployment happens automatically when changes are pushed to the `main` or `master` branch.

## Contributing

### Fork the Repository

1. Visit [APMapi Repository](https://github.com/your-username/APMapi)
2. Click the **Fork** button in the top-right corner
3. Clone your fork:

```bash
git clone https://github.com/your-username/APMapi.git
```

### Submit Changes

1. Create a new branch:

```bash
git checkout -b my-feature
```

2. Make your changes and commit:

```bash
git add .
git commit -m "Description of changes"
```

3. Push to your fork:

```bash
git push origin my-feature
```

4. Create a Pull Request

## Reporting Issues

If you find any issues with the documentation:

1. Go to the [Issue Tracker](https://github.com/your-username/APMapi/issues)
2. Click **New Issue**
3. Choose the appropriate template:
   - **Documentation Bug**: For incorrect or missing information
   - **Feature Request**: For new documentation topics
4. Fill in the details and submit

Please include:
- The page where you found the issue
- A clear description of the problem
- Any relevant screenshots or code snippets

## Star This Project

If you find this documentation useful, please consider starring the repository!

1. Visit [APMapi Repository](https://github.com/your-username/APMapi)
2. Click the **Star** button in the top-right corner

Staring helps others discover this project and shows appreciation for the work.

## Resources

- [ArduPilot Official Documentation](https://ardupilot.org/)
- [ArduPilot GitHub](https://github.com/ArduPilot/ardupilot)
- [ArduPilot Developer Documentation](https://ardupilot.org/dev/)
- [MAVLink Protocol](https://mavlink.io/)

## License

This documentation is part of the ArduPilot project and is distributed under the same license. See the [ArduPilot LICENSE](https://github.com/ArduPilot/ardupilot/blob/master/COPYING.txt) for details.
