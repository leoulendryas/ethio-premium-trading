import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/review.dart';
import '../providers/app_state.dart';
import '../services/review_service.dart';

class ReviewModal extends StatefulWidget {
  final String productId;
  final String productName;

  const ReviewModal({
    super.key,
    required this.productId,
    required this.productName,
  });

  @override
  State<ReviewModal> createState() => _ReviewModalState();
}

class _ReviewModalState extends State<ReviewModal> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _roleController = TextEditingController();
  final _commentController = TextEditingController();
  double _rating = 5.0;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _roleController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _submitReview() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    final review = Review(
      id: 'rev-${DateTime.now().millisecondsSinceEpoch}',
      productId: widget.productId,
      authorName: _nameController.text.trim(),
      companyOrRole: _roleController.text.trim().isEmpty
          ? 'Contractor / Builder'
          : _roleController.text.trim(),
      rating: _rating,
      date: DateTime.now(),
      commentEn: _commentController.text.trim(),
      commentAm: _commentController.text.trim(),
      isVerifiedBuyer: true,
    );

    ReviewService.addReview(review);

    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;

    return Dialog(
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Container(
        width: 500,
        padding: const EdgeInsets.all(28),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      isAm ? 'አስተያየት ይጻፉ' : 'Write a Review',
                      style: AppTheme.headingFont(
                        context,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        isAmharic: isAm,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                widget.productName,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.redPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),

              // Star rating selector
              Text(
                isAm ? 'ደረጃ ይስጡ (ኮከብ)' : 'Overall Rating',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Row(
                children: List.generate(5, (index) {
                  final starVal = index + 1;
                  return IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      starVal <= _rating ? Icons.star : Icons.star_border,
                      color: AppColors.starGold,
                      size: 32,
                    ),
                    onPressed: () => setState(() => _rating = starVal.toDouble()),
                  );
                }),
              ),
              const SizedBox(height: 16),

              // Name
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: isAm ? 'ሙሉ ስም' : 'Your Name',
                ),
                validator: (val) =>
                    (val == null || val.trim().isEmpty) ? 'Please enter your name' : null,
              ),
              const SizedBox(height: 14),

              // Company or role
              TextFormField(
                controller: _roleController,
                decoration: InputDecoration(
                  labelText: isAm ? 'የድርጅት ስም / የስራ ሃላፊነት' : 'Company or Role (e.g. Lead Engineer)',
                ),
              ),
              const SizedBox(height: 14),

              // Comment
              TextFormField(
                controller: _commentController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: isAm ? 'የእርስዎ አስተያየት' : 'Your Review / Project Experience',
                ),
                validator: (val) =>
                    (val == null || val.trim().isEmpty) ? 'Please enter your comments' : null,
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: _isSubmitting ? null : _submitReview,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.redPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  isAm ? 'አስተያየቱን ላክ' : 'Submit Review',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
