import 'package:innov/shared/components/space.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StatCard extends StatelessWidget {  final String title;
final String value;
final IconData? icon; // 1. Change type to IconData? to allow null
final String? assetSvgIcon;
final Color color;

const StatCard({
  super.key,
  required this.title,
  required this.value,
  required this.color,
  this.icon, // 2. Remove the explicit '= null' here as nullable types default to null
  this.assetSvgIcon ,
});

@override
Widget build(BuildContext context) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    elevation: 4,
    child: Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 40,
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      )
                  ),
                ),
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: color.withOpacity(0.15),
                      minRadius: 25,
                      child: assetSvgIcon != null
                          ? SvgPicture.asset(
                        assetSvgIcon!,
                        color: color,
                        width: 35,
                        height: 35,
                      )

                          : Icon(icon, color: color), // icon can be null here
                    ),
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: Center(
                          child: Text(
                            value,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            textAlign: TextAlign.end,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    ),
  );
}
}
