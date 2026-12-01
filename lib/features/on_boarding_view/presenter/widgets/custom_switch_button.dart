import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class CustomSwitchButton extends StatelessWidget {
  new({
    super.key,
    required this.onTap,
    required this.child,
    required this.isSelected,
  });
  Widget child;
  Function onTap;
  bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: () {
        onTap();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16,vertical: 4),
        width: 85,
        height: 35,
        alignment: .center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: isSelected
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.onPrimary,
        ),
        child: child,
      ),
    );
  }
}
