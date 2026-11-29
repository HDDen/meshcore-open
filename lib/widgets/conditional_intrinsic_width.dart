import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Changes intrinsic sizing without unmounting stateful media in the child.
class ConditionalIntrinsicWidth extends SingleChildRenderObjectWidget {
  const ConditionalIntrinsicWidth({
    super.key,
    required this.enabled,
    required super.child,
  });

  final bool enabled;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _ConditionalIntrinsicWidth(enabled);

  @override
  void updateRenderObject(BuildContext context, RenderObject renderObject) {
    (renderObject as _ConditionalIntrinsicWidth).enabled = enabled;
  }
}

class _ConditionalIntrinsicWidth extends RenderIntrinsicWidth {
  _ConditionalIntrinsicWidth(this._enabled);

  bool _enabled;
  set enabled(bool value) {
    if (_enabled == value) return;
    _enabled = value;
    markNeedsLayout();
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) => _enabled
      ? super.computeDryLayout(constraints)
      : child?.getDryLayout(constraints) ?? constraints.smallest;

  @override
  void performLayout() {
    if (_enabled) {
      super.performLayout();
    } else {
      child?.layout(constraints, parentUsesSize: true);
      size = child?.size ?? constraints.smallest;
    }
  }
}
