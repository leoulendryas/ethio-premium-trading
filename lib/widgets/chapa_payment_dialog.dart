import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../services/chapa_service.dart';

class ChapaPaymentDialog extends StatefulWidget {
  final double totalAmount;
  final String customerName;
  final String email;
  final String phone;
  final Function(String txRef, String method) onPaymentSuccess;

  const ChapaPaymentDialog({
    super.key,
    required this.totalAmount,
    required this.customerName,
    required this.email,
    required this.phone,
    required this.onPaymentSuccess,
  });

  @override
  State<ChapaPaymentDialog> createState() => _ChapaPaymentDialogState();
}

class _ChapaPaymentDialogState extends State<ChapaPaymentDialog> {
  String _selectedMethod = 'Telebirr';
  final _accountController = TextEditingController();
  final _pinController = TextEditingController();
  bool _isProcessing = false;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _accountController.text = widget.phone.isNotEmpty ? widget.phone : '0911234567';
    _pinController.text = '****';
  }

  @override
  void dispose() {
    _accountController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _handlePay() async {
    setState(() {
      _isProcessing = true;
      _statusMessage = 'Connecting to Chapa Secure Payment Gateway...';
    });

    await Future.delayed(const Duration(milliseconds: 900));

    setState(() {
      _statusMessage = 'Verifying with $_selectedMethod Authorization Server...';
    });

    final result = await ChapaService.processPayment(
      fullName: widget.customerName,
      email: widget.email,
      phone: widget.phone,
      amount: widget.totalAmount,
      paymentMethod: _selectedMethod,
    );

    if (mounted) {
      if (result.success) {
        setState(() {
          _statusMessage = 'Payment Authorized Successfully!';
        });
        await Future.delayed(const Duration(milliseconds: 600));
        if (!mounted) return;
        Navigator.of(context).pop();
        widget.onPaymentSuccess(result.txRef, _selectedMethod);
      } else {
        setState(() {
          _isProcessing = false;
          _statusMessage = 'Payment declined. Please try again.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final currencyFormatter = NumberFormat('#,##0.00', 'en_US');

    return Dialog(
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: Container(
        width: 520,
        padding: const EdgeInsets.all(28),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Chapa Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        color: AppColors.chapaGreen,
                        child: const Text(
                          'CHAPA',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        isAm ? 'የክፍያ ፖርታል' : 'SECURE CHECKOUT',
                        style: AppTheme.headingFont(
                          context,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          isAmharic: isAm,
                        ),
                      ),
                    ],
                  ),
                  if (!_isProcessing)
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                ],
              ),
              const SizedBox(height: 20),

              // Total Birr Due
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.lightBackground,
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isAm ? 'የሚከፈል አጠቃላይ ድምር:' : 'Amount Due (ETB):',
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                      ),
                    ),
                    Text(
                      '${currencyFormatter.format(widget.totalAmount)} ETB',
                      style: AppTheme.headingFont(
                        context,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: AppColors.redPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Text(
                isAm ? 'የክፍያ ዘዴ ይምረጡ:' : 'Select Ethiopian Payment Option:',
                style: AppTheme.headingFont(
                  context,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  isAmharic: isAm,
                ),
              ),
              const SizedBox(height: 12),

              // Payment options selector
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _methodTile('Telebirr', 'ቴሌብር', AppColors.telebirrBlue),
                  _methodTile('CBE Birr', 'ሲቢኢ ብር', AppColors.cbeBirrPurple),
                  _methodTile('Awash Birr', 'አዋሽ ብር', const Color(0xFFE67E22)),
                  _methodTile('Visa / MC', 'የባንክ ካርድ', const Color(0xFF2C3E50)),
                ],
              ),
              const SizedBox(height: 20),

              // Dynamic Input Fields based on method
              Text(
                _selectedMethod.contains('Card')
                    ? (isAm ? 'የካርድ ቁጥር' : 'Debit/Credit Card Number')
                    : (isAm ? 'የስልክ ቁጥር / የሂሳብ መለያ' : 'Mobile Account / Phone Number'),
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _accountController,
                enabled: !_isProcessing,
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    _selectedMethod.contains('Card') ? Icons.credit_card : Icons.phone_android,
                    color: AppColors.redPrimary,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Text(
                _selectedMethod.contains('Card')
                    ? 'CVV / Expiry (MM/YY)'
                    : (isAm ? 'ሚስጥር ቁጥር (PIN) / OTP ኮድ' : 'Security PIN / OTP Verification'),
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _pinController,
                obscureText: true,
                enabled: !_isProcessing,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.lock_outline, color: AppColors.redPrimary, size: 20),
                ),
              ),
              const SizedBox(height: 24),

              // Status indicator
              if (_statusMessage != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  color: AppColors.redSubtle,
                  child: Row(
                    children: [
                      if (_isProcessing)
                        const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.redPrimary,
                          ),
                        )
                      else
                        const Icon(Icons.check_circle, color: AppColors.success, size: 18),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _statusMessage!,
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Pay CTA Button
              ElevatedButton(
                onPressed: _isProcessing ? null : _handlePay,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.chapaGreen,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.lock, size: 18, color: Colors.white),
                    const SizedBox(width: 8),
                    Text(
                      _isProcessing
                          ? (isAm ? 'ክፍያ በመፈጸም ላይ...' : 'Authorizing...')
                          : '${isAm ? "በቻፓ ይክፈሉ" : "Pay Now with Chapa"} (${currencyFormatter.format(widget.totalAmount)} ETB)',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Security notice
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.verified_user, size: 14, color: AppColors.chapaGreen),
                  const SizedBox(width: 6),
                  Text(
                    '256-Bit TLS Encrypted · Verified by Chapa Financial Technologies',
                    style: TextStyle(
                      fontSize: 10,
                      color: isDark ? AppColors.textDimDark : AppColors.lightTextSecondary,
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

  Widget _methodTile(String id, String labelAm, Color badgeColor) {
    final appState = context.read<AppState>();
    final isDark = appState.isDarkMode;
    final isSelected = _selectedMethod == id;

    return InkWell(
      onTap: _isProcessing ? null : () => setState(() => _selectedMethod = id),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? badgeColor.withValues(alpha: 0.15)
              : (isDark ? AppColors.darkCard : AppColors.lightBackground),
          border: Border.all(
            color: isSelected ? badgeColor : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              color: badgeColor,
            ),
            const SizedBox(width: 8),
            Text(
              appState.isAmharic ? labelAm : id,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                color: isSelected
                    ? badgeColor
                    : (isDark ? AppColors.pureWhite : AppColors.lightTextPrimary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
