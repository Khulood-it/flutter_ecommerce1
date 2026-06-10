import 'package:flutter/material.dart';

class HomeBanner extends StatelessWidget {
  const HomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 26),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          colors: [
            Color(0xff0E8F83),
            Color(0xff0B1F33),
          ],
        ),
      ),
      child: Row(
        children: [
          /// النص
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Rent Premium Gadgets',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 8),

                /// ✨ هنا الحل
                Text(
                  'Cameras, laptops, drones and gaming devices.',
                  maxLines: 2, // 👈 يمنع الخروج
                  overflow: TextOverflow.ellipsis, // 👈 إذا ضاق يقصه بشكل جميل
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          /// الأيقونة
          Container(
            height: 52,
            width: 52,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.devices_rounded,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}