import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool showText;
  final Color? color;

  const AppLogo({
    super.key,
    this.size = 60,
    this.showText = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // You can replace this with your actual logo image
        // Image.asset(
        //   'assets/logos/logo.png',
        //   width: size,
        //   height: size,
        // ),

        // Placeholder logo using icon and styling
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: color ?? Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(size * 0.2),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color ?? Theme.of(context).colorScheme.primary,
                (color ?? Theme.of(context).colorScheme.primary)
                    .withOpacity(0.8),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: (color ?? Theme.of(context).colorScheme.primary)
                    .withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(
            Icons.inventory_2,
            size: size * 0.6,
            color: Colors.white,
          ),
        ),

        if (showText) ...[
          SizedBox(height: size * 0.15),
          Text(
            'Sambag',
            style: TextStyle(
              fontSize: size * 0.25,
              fontWeight: FontWeight.bold,
              color: color ?? Theme.of(context).colorScheme.primary,
            ),
          ),
          Text(
            'Inventory Manager',
            style: TextStyle(
              fontSize: size * 0.15,
              color: (color ?? Theme.of(context).colorScheme.primary)
                  .withOpacity(0.7),
            ),
          ),
        ],
      ],
    );
  }
}

class AppLogoHorizontal extends StatelessWidget {
  final double height;
  final Color? color;

  const AppLogoHorizontal({
    super.key,
    this.height = 40,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // You can replace this with your actual horizontal logo
        // Image.asset(
        //   'assets/logos/logo_horizontal.png',
        //   height: height,
        // ),

        // Placeholder horizontal logo
        Container(
          width: height,
          height: height,
          decoration: BoxDecoration(
            color: color ?? Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(height * 0.2),
          ),
          child: Icon(
            Icons.inventory_2,
            size: height * 0.6,
            color: Colors.white,
          ),
        ),

        SizedBox(width: height * 0.2),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Sambag',
              style: TextStyle(
                fontSize: height * 0.4,
                fontWeight: FontWeight.bold,
                color: color ?? Theme.of(context).colorScheme.primary,
                height: 1.0,
              ),
            ),
            Text(
              'Inventory Manager',
              style: TextStyle(
                fontSize: height * 0.25,
                color: (color ?? Theme.of(context).colorScheme.primary)
                    .withOpacity(0.7),
                height: 1.0,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
