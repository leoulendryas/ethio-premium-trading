import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../services/product_repository.dart';

class MaterialCalculatorDialog extends StatefulWidget {
  const MaterialCalculatorDialog({super.key});

  @override
  State<MaterialCalculatorDialog> createState() => _MaterialCalculatorDialogState();

  static void show(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => const MaterialCalculatorDialog(),
    );
  }
}

class _MaterialCalculatorDialogState extends State<MaterialCalculatorDialog> {
  String _selectedCategory = 'cement';
  final _qtyController = TextEditingController(text: '50');

  @override
  void dispose() {
    _qtyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final currencyFormatter = NumberFormat('#,##0.00', 'en_US');

    final productsInCategory = ProductRepository.products.where((p) => p.categoryId == _selectedCategory).toList();
    final sampleProduct = productsInCategory.isNotEmpty ? productsInCategory.first : ProductRepository.products.first;

    final qty = double.tryParse(_qtyController.text.trim()) ?? 50.0;
    final unitPrice = sampleProduct.priceEtb;
    final estimatedSubtotal = qty * unitPrice;
    final estimatedVat = estimatedSubtotal * 0.15;
    final estimatedTotal = estimatedSubtotal + estimatedVat;

    return Dialog(
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Container(
        width: 420,
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.calculate_outlined, color: AppColors.redPrimary, size: 24),
                      const SizedBox(width: 8),
                      Text(
                        isAm ? 'የግንባታ እቃዎች ዋጋ ማሰሊያ' : 'Material Cost Calculator',
                        style: AppTheme.headingFont(
                          context,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                          isAmharic: isAm,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                isAm
                    ? 'ለግንባታዎ የሚፈልጉትን መጠን በማስገባት ግምታዊ የዋጋ ስሌት ያግኙ'
                    : 'Calculate estimated project material cost instantly based on live factory wholesale prices.',
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                isAm ? 'የእቃ ምድብ ይምረጡ' : 'Select Material Category',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : Colors.white,
                  border: Border.all(color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedCategory,
                    isExpanded: true,
                    dropdownColor: isDark ? AppColors.darkCard : Colors.white,
                    items: ProductRepository.categories.map((cat) {
                      return DropdownMenuItem(
                        value: cat.id,
                        child: Text(cat.getName(appState.currentLanguage), style: const TextStyle(fontSize: 13)),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          _selectedCategory = val;
                        });
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                isAm ? 'መጠን / ብዛት (ኩንታል / ሉህ)' : 'Quantity / Scale (Bags / Tons / Sheets)',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _qtyController,
                keyboardType: TextInputType.number,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                decoration: const InputDecoration(
                  isDense: true,
                  border: OutlineInputBorder(borderRadius: BorderRadius.zero),
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.lightBackground,
                  border: Border.all(color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(isAm ? 'ናሙና እቃ:' : 'Sample Item:', style: const TextStyle(fontSize: 12)),
                        Flexible(
                          child: Text(
                            sampleProduct.getName(appState.currentLanguage),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(isAm ? 'የአንድ እቃ ዋጋ:' : 'Unit Price:', style: const TextStyle(fontSize: 12)),
                        Text('ETB ${currencyFormatter.format(unitPrice)}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                      ],
                    ),
                    const Divider(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(isAm ? 'ግምታዊ ድምር (VAT ሳይጨምር):' : 'Subtotal:', style: const TextStyle(fontSize: 12)),
                        Text('ETB ${currencyFormatter.format(estimatedSubtotal)}', style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(isAm ? 'ተጨማሪ እሴት ታክስ (15% VAT):' : 'VAT (15%):', style: const TextStyle(fontSize: 12)),
                        Text('ETB ${currencyFormatter.format(estimatedVat)}', style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    const Divider(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isAm ? 'አጠቃላይ ግምት (ETB):' : 'Estimated Total:',
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900),
                        ),
                        Text(
                          'ETB ${currencyFormatter.format(estimatedTotal)}',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                            color: AppColors.redPrimary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(isAm ? 'ዝጋ' : 'Close'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        appState.addToCart(sampleProduct, quantity: qty.toInt());
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              isAm ? 'እቃዎች ወደ ጋሪ ተጨምረዋል!' : 'Calculated items added to cart!',
                            ),
                            backgroundColor: AppColors.redPrimary,
                          ),
                        );
                      },
                      child: Text(isAm ? 'ወደ ጋሪ ጨምር' : 'Add to Cart'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
