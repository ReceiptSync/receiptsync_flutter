import 'package:flutter/material.dart';

import 'global.dart';

class AdvancedSalomonBottomBar extends StatelessWidget {
  AdvancedSalomonBottomBar({
    Key? key,
    required this.items,
    this.backgroundColor,
    this.currentIndex = 0,
    this.onTap,
    this.decoration,
    this.selectedItemColor,
    this.unselectedItemColor,
    this.selectedColorOpacity,
    this.itemShape = const StadiumBorder(),
    this.margin = const EdgeInsets.all(8),
    this.itemPadding = const EdgeInsets.symmetric(vertical: 10, horizontal: 13),
    this.duration = const Duration(milliseconds: 500),
    this.curve = Curves.easeOutQuint,
  }) : super(key: key);

  /// A list of tabs to display, ie `Home`, `Likes`, etc
  final List<AdvancedSalomonBottomBarItem> items;

  /// The tab to display.
  final int currentIndex;

  /// Returns the index of the tab that was tapped.
  final Function(int)? onTap;

  /// The background color of the bar.
  final Color? backgroundColor;

  /// The color of the icon and text when the item is selected.
  final Color? selectedItemColor;

  /// The color of the icon and text when the item is not selected.
  final Color? unselectedItemColor;

  /// The opacity of color of the touchable background when the item is selected.
  final double? selectedColorOpacity;

  /// The border shape of each item.
  final ShapeBorder itemShape;

  /// A convenience field for the margin surrounding the entire widget.
  final EdgeInsets margin;

  /// The padding of each item.
  final EdgeInsets itemPadding;

  /// The transition duration
  final Duration duration;

  /// The transition curve
  final Curve curve;

  /// The boxDecoration
  final BoxDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: decoration,
      color: decoration == null ? backgroundColor ?? Colors.transparent : null,
      child: SafeArea(
        minimum: margin,
        child: Row(
          /// Using a different alignment when there are 2 items or less
          /// so it behaves the same as BottomNavigationBar.
          mainAxisAlignment: items.length <= 2 ? MainAxisAlignment.spaceEvenly : MainAxisAlignment.spaceBetween,
          children: [
            for (final item in items)
              TweenAnimationBuilder<double>(
                tween: Tween(end: items.indexOf(item) == currentIndex ? 1.0 : 0.0),
                curve: curve,
                duration: duration,
                builder: (context, t, _) {
                  final bool isSelected = items.indexOf(item) == currentIndex;
                  final _selectedColor = Colors.transparent;
                  final _unselectedColor = Colors.grey;

                  return Container(
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(100), gradient: isSelected ? AppColors.primaryVerticalGradient : null),
                    child: InkWell(
                      onTap: () => onTap?.call(items.indexOf(item)),
                      customBorder: itemShape,
                      focusColor: _selectedColor.withValues(alpha: 0.1),
                      highlightColor: _selectedColor.withValues(alpha: 0.1),
                      splashColor: _selectedColor.withValues(alpha: 0.1),
                      hoverColor: _selectedColor.withValues(alpha: 0.1),
                      child: Padding(
                        padding:
                            itemPadding -
                            (Directionality.of(context) == TextDirection.ltr ? EdgeInsets.only(right: itemPadding.right * t) : EdgeInsets.only(left: itemPadding.left * t)),
                        child: Row(
                          children: [
                            Image.asset(item.icon, height: 23, width: 23, color: isSelected ? Colors.white : Colors.black),
                            ClipRect(
                              clipBehavior: Clip.antiAlias,
                              child: SizedBox(
                                height: 20,
                                child: Align(
                                  alignment: Alignment(-0.2, 0.0),
                                  widthFactor: t,
                                  child: Padding(
                                    padding:
                                        Directionality.of(context) == TextDirection.ltr
                                            ? EdgeInsets.only(left: itemPadding.left / 2, right: itemPadding.right)
                                            : EdgeInsets.only(left: itemPadding.left, right: itemPadding.right / 2),
                                    child: DefaultTextStyle(
                                      style: TextStyle(color: isSelected ? Colors.white : _unselectedColor, fontWeight: FontWeight.w500, fontSize: 15),
                                      child: item.title,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// A tab to display in a [SalomonBottomBar]
class AdvancedSalomonBottomBarItem {
  /// An icon to display.
  final String icon;

  /// An icon to display when this tab bar is active.
  final Widget? activeIcon;

  /// Text to display, ie `Home`
  final Widget title;

  /// The color to display when this tab is not selected.
  final Color? unselectedColor;

  AdvancedSalomonBottomBarItem({required this.icon, required this.title, this.unselectedColor, this.activeIcon});
}
