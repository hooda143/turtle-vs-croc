enum ControlMode {
  tap('Tap Left / Right'),
  drag('Touch / Drag'),
  tilt('Device Tilt');

  const ControlMode(this.label);
  final String label;

  static ControlMode fromName(String? value) => ControlMode.values.firstWhere(
    (ControlMode mode) => mode.name == value,
    orElse: () => ControlMode.drag,
  );
}

abstract interface class HorizontalSteering {
  double valueFor(double turtleX);
  void reset();
}

class TapSteering implements HorizontalSteering {
  double _direction = 0;

  void press(double screenX, double screenWidth) {
    if (screenWidth <= 0) return;
    _direction = screenX < screenWidth / 2 ? -1 : 1;
  }

  void release() => _direction = 0;

  @override
  double valueFor(double turtleX) => _direction;

  @override
  void reset() => _direction = 0;
}

class TouchDragSteering implements HorizontalSteering {
  double _targetX = 0;

  void setTargetFromScreen(
    double screenX,
    double screenWidth,
    double trackHalfWidth,
  ) {
    if (screenWidth <= 0) return;
    _targetX = ((screenX / screenWidth) * 2 - 1) * trackHalfWidth;
  }

  @override
  double valueFor(double turtleX) => ((_targetX - turtleX) / 45).clamp(-1, 1);

  @override
  void reset() => _targetX = 0;
}

class TiltSteering implements HorizontalSteering {
  static const double sensitivity = 0.32;
  static const double deadZone = 0.08;
  double _value = 0;

  void updateHorizontalAcceleration(double accelerationX) {
    final double normalized = (-accelerationX * sensitivity).clamp(-1, 1);
    _value = normalized.abs() < deadZone ? 0 : normalized;
  }

  @override
  double valueFor(double turtleX) => _value;

  @override
  void reset() => _value = 0;
}

class SteeringController implements HorizontalSteering {
  SteeringController({ControlMode mode = ControlMode.drag}) : _mode = mode;

  final TapSteering tap = TapSteering();
  final TouchDragSteering drag = TouchDragSteering();
  final TiltSteering tilt = TiltSteering();
  ControlMode _mode;

  ControlMode get mode => _mode;

  set mode(ControlMode value) {
    if (_mode == value) return;
    reset();
    _mode = value;
  }

  HorizontalSteering get _active => switch (_mode) {
    ControlMode.tap => tap,
    ControlMode.drag => drag,
    ControlMode.tilt => tilt,
  };

  @override
  double valueFor(double turtleX) => _active.valueFor(turtleX);

  @override
  void reset() {
    tap.reset();
    drag.reset();
    tilt.reset();
  }
}
