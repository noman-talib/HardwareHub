import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/product_controller.dart';

class StatsBar extends StatelessWidget {
  const StatsBar({super.key});

  @override
  Widget build(BuildContext context) => Consumer<ProductController>(
      builder: (context, controller, _) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: _StatCard(
                  title: 'Total Products',
                  value: controller.totalProducts.toString(),
                  backgroundColor: Colors.blue.shade50,
                  textColor: Colors.blue.shade700,
                  icon: Icons.inventory_2_outlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  title: 'Red Zone',
                  value: controller.redZoneCount.toString(),
                  backgroundColor: Colors.red.shade50,
                  textColor: Colors.red.shade700,
                  icon: Icons.warning_amber_outlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  title: 'Total Value',
                  value: 'Rs ${controller.totalInventoryValue.toStringAsFixed(2)}',
                  backgroundColor: Colors.green.shade50,
                  textColor: Colors.green.shade700,
                  icon: Icons.monetization_on_outlined,
                  isSmallFont: true,
                ),
              ),
            ],
          ),
        ),
      );
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.backgroundColor,
    required this.textColor,
    required this.icon,
    this.isSmallFont = false,
  });

  final String title;
  final String value;
  final Color backgroundColor;
  final Color textColor;
  final IconData icon;
  final bool isSmallFont;

  @override
  Widget build(BuildContext context) => Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: textColor.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: textColor, size: 20),
          const SizedBox(height: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 11,
              color: textColor.withValues(alpha: 0.7),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: isSmallFont ? 12 : 16,
              color: textColor,
              fontWeight: FontWeight.bold,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
}
