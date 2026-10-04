import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../services/verify_et_service.dart';

class VerifyEtPaymentDialog extends StatefulWidget {
  final double totalAmount;
  final String customerName;
  final String email;
  final String phone;
  final Function(VerifyEtResult result) onVerificationSuccess;

  const VerifyEtPaymentDialog({
    super.key,
    required this.totalAmount,
    required this.customerName,
    required this.email,
    required this.phone,
    required this.onVerificationSuccess,
  });

  @override
  State<VerifyEtPaymentDialog> createState() => _VerifyEtPaymentDialogState();
}

class _VerifyEtPaymentDialogState extends State<VerifyEtPaymentDialog> {
  String _selectedBankId = 'cbe';
  final _refController = TextEditingController();
  final _suffixController = TextEditingController();
  final _phoneController = TextEditingController();

  bool _isVerifying = false;
  String? _statusText;
  VerifyEtResult? _verifiedResult;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _phoneController.text = widget.phone.isNotEmpty ? widget.phone : '0911234567';
  }

  @override
  void dispose() {
    _refController.dispose();
    _suffixController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  EthiopianBankInfo get _selectedBank =>
      VerifyEtService.getBank(_selectedBankId) ?? VerifyEtService.supportedBanks.first;

  void _fillSampleData() {
    switch (_selectedBankId) {
      case 'cbe':
        _refController.text = 'fHCxy${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
        _suffixController.clear();
        break;
      case 'telebirr':
        _refController.text = 'DET8FJGUJ4';
        _suffixController.clear();
        break;
      case 'boa':
        _refController.text = 'FT26001234';
        _suffixController.text = '77441';
        break;
      case 'awash':
        _refController.text = 'AWB-TXN-82910';
        _suffixController.clear();
        break;
      case 'dashen':
        _refController.text = 'DSH-9281023';
        _suffixController.clear();
        break;
      case 'cbebirr':
        _refController.text = 'CBBR9281023';
        _phoneController.text = widget.phone.isNotEmpty ? widget.phone : '0911223344';
        _suffixController.clear();
        break;
      default:
        _refController.text = 'REF-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';
        _suffixController.clear();
    }
    setState(() {
      _errorMessage = null;
    });
  }

  Future<void> _handleVerify() async {
    final ref = _refController.text.trim();
    if (ref.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter the transaction reference / receipt ID.';
      });
      return;
    }

    if (_selectedBank.requiresSuffix && _suffixController.text.trim().length != 5) {
      setState(() {
        _errorMessage = 'Bank of Abyssinia requires exactly 5 digits for the account suffix.';
      });
      return;
    }

    setState(() {
      _isVerifying = true;
      _errorMessage = null;
      _statusText = 'Submitting to Verify.ET (https://verify.et/api/verify)...';
    });

    await Future.delayed(const Duration(milliseconds: 600));

    if (!mounted) return;
    setState(() {
      _statusText = 'Matching settlement account with ${_selectedBank.shortName}...';
    });

    final result = await VerifyEtService.verifyTransaction(
      bank: _selectedBankId,
      reference: ref,
      suffix: _selectedBank.requiresSuffix ? _suffixController.text.trim() : null,
      phone: _selectedBank.requiresPhone ? _phoneController.text.trim() : null,
      expectedAmount: widget.totalAmount,
    );

    if (!mounted) return;

    if (result.verified) {
      setState(() {
        _isVerifying = false;
        _verifiedResult = result;
        _statusText = 'Transaction Verified by Verify.ET!';
      });
    } else {
      setState(() {
        _isVerifying = false;
        _errorMessage = result.message ?? 'Bank transaction could not be verified. Please check the receipt ID.';
      });
    }
  }

  void _confirmAndProceed() {
    if (_verifiedResult != null) {
      Navigator.of(context).pop();
      widget.onVerificationSuccess(_verifiedResult!);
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
        width: 580,
        padding: const EdgeInsets.all(28),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header with Verify.ET Branding
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        color: AppColors.redPrimary,
                        child: const Text(
                          'VERIFY.ET',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        isAm ? 'የባንክ ክፍያ ማረጋገጫ' : 'Bank Transfer Verification',
                        style: AppTheme.headingFont(
                          context,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: _isVerifying ? null : () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                isAm
                    ? 'በVerify.ET ቴክኖሎጂ አማካኝነት የኢትዮጵያ ንግድ ባንክ፣ አቢሲኒያ፣ ቴሌብርና ሌሎች ባንኮች ክፍያ በቅጽበት ይረጋገጣል።'
                    : 'Instant automated Ethiopian bank receipt verification powered by Verify.ET API. No waiting for manual confirmation.',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                ),
              ),
              const SizedBox(height: 20),

              // Total to Pay Banner
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                color: isDark ? AppColors.darkCard : AppColors.lightCard,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isAm ? 'የሚከፈለው አጠቃላይ ሂሳብ:' : 'Order Total Due:',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '${currencyFormatter.format(widget.totalAmount)} ETB',
                      style: AppTheme.headingFont(
                        context,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: AppColors.redPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              if (_verifiedResult == null) ...[
                // Step 1: Bank Selector
                Text(
                  isAm ? '1. ክፍያ የፈጸሙበትን ባንክ ይምረጡ' : '1. Select the Payment Bank / Wallet',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: VerifyEtService.supportedBanks.map((b) {
                    final isSelected = b.id == _selectedBankId;
                    return InkWell(
                      onTap: () {
                        setState(() {
                          _selectedBankId = b.id;
                          _errorMessage = null;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? (isDark ? AppColors.darkBorderLight : Colors.black)
                              : (isDark ? AppColors.darkCard : AppColors.lightCard),
                          border: Border.all(
                            color: isSelected ? AppColors.redPrimary : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                            width: isSelected ? 1.5 : 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              color: Color(b.brandColorValue),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              isAm ? b.nameAm : b.shortName,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                                color: isSelected
                                    ? Colors.white
                                    : (isDark ? AppColors.pureWhite : AppColors.lightTextPrimary),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),

                // Step 2: Merchant Settlement Account Info Box
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : const Color(0xFFF8F9FA),
                    border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isAm ? 'የድርጅታችን የሂሳብ ቁጥር' : 'Official Settlement Account',
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                          ),
                          InkWell(
                            onTap: () {
                              Clipboard.setData(ClipboardData(text: _selectedBank.settlementAccount));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    isAm ? 'የሂሳብ ቁጥሩ ተቀድቷል' : 'Account number copied to clipboard',
                                  ),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                            child: Row(
                              children: [
                                const Icon(Icons.copy, size: 12, color: AppColors.redPrimary),
                                const SizedBox(width: 4),
                                Text(
                                  isAm ? 'ቅዳ' : 'Copy',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.redPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _selectedBank.settlementAccount,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.2,
                          fontFamily: 'monospace',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_selectedBank.accountHolder} · ${_selectedBank.nameEn}',
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Step 3: Transaction Reference Input
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isAm ? '2. የደረሰኝ / የክፍያ ቁጥር ያስገቡ' : '2. Enter Transaction Reference / Receipt ID',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                    ),
                    TextButton(
                      onPressed: _fillSampleData,
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        isAm ? 'ምሳሌ ሙላ' : 'Use Sample',
                        style: const TextStyle(fontSize: 11, color: AppColors.redPrimary, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _refController,
                  enabled: !_isVerifying,
                  decoration: InputDecoration(
                    labelText: isAm ? _selectedBank.referenceLabelAm : _selectedBank.referenceLabelEn,
                    hintText: isAm ? _selectedBank.referenceHintAm : _selectedBank.referenceHintEn,
                    border: const OutlineInputBorder(borderRadius: BorderRadius.zero),
                    prefixIcon: const Icon(Icons.receipt_long, size: 20),
                  ),
                ),

                if (_selectedBank.requiresSuffix) ...[
                  const SizedBox(height: 12),
                  TextField(
                    controller: _suffixController,
                    enabled: !_isVerifying,
                    keyboardType: TextInputType.number,
                    maxLength: 5,
                    decoration: InputDecoration(
                      labelText: isAm ? 'ባለ 5 ድጅት የሂሳብ ቅጥያ (Account Suffix)' : '5-Digit Account Suffix (Required for BOA)',
                      hintText: 'e.g. 77441',
                      border: const OutlineInputBorder(borderRadius: BorderRadius.zero),
                      prefixIcon: const Icon(Icons.pin, size: 20),
                    ),
                  ),
                ],

                if (_selectedBank.requiresPhone) ...[
                  const SizedBox(height: 12),
                  TextField(
                    controller: _phoneController,
                    enabled: !_isVerifying,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: isAm ? 'የሲቢኢ ብር ስልክ ቁጥር' : 'CBE Birr Phone Number',
                      hintText: 'e.g. 0911223344',
                      border: const OutlineInputBorder(borderRadius: BorderRadius.zero),
                      prefixIcon: const Icon(Icons.phone_android, size: 20),
                    ),
                  ),
                ],

                if (_errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    color: AppColors.redPrimary.withValues(alpha: 0.1),
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline, size: 16, color: AppColors.redPrimary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _errorMessage!,
                            style: const TextStyle(fontSize: 12, color: AppColors.redPrimary),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 24),

                // Verify Button
                ElevatedButton(
                  onPressed: _isVerifying ? null : _handleVerify,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.redPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                  ),
                  child: _isVerifying
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              _statusText ?? 'Verifying with Verify.ET...',
                              style: const TextStyle(fontSize: 13, color: Colors.white, fontWeight: FontWeight.w700),
                            ),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.verified, size: 18, color: Colors.white),
                            const SizedBox(width: 8),
                            Text(
                              isAm ? 'በVerify.ET አረጋግጥ' : 'Verify Bank Receipt (Verify.ET)',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                ),
              ] else ...[
                // Verified Result View
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.1),
                    border: Border.all(color: AppColors.success, width: 1.5),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.check_circle, color: AppColors.success, size: 32),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isAm ? 'ክፍያው በተሳካ ሁኔታ ተረጋግጧል!' : 'Transaction Verified Successfully!',
                                  style: AppTheme.headingFont(
                                    context,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.success,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'API Provider: Verify.ET · Status: 200 OK Completed',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Divider(color: AppColors.success.withValues(alpha: 0.3)),
                      const SizedBox(height: 12),

                      _verifyRow('Bank', _verifiedResult!.bank?.toUpperCase() ?? _selectedBank.shortName, isDark),
                      _verifyRow('Reference / Receipt', _verifiedResult!.reference ?? _refController.text, isDark),
                      _verifyRow(
                        'Amount Confirmed',
                        '${currencyFormatter.format(_verifiedResult!.amount ?? widget.totalAmount)} ${_verifiedResult!.currency}',
                        isDark,
                        highlight: true,
                      ),
                      _verifyRow('Sender', _verifiedResult!.senderName ?? widget.customerName, isDark),
                      _verifyRow('Receiver', _verifiedResult!.receiverName ?? 'Ethio Premium Trading S.C.', isDark),
                      _verifyRow(
                        'Settlement Match',
                        _verifiedResult!.settlementMatched == true ? 'MATCHED (High Confidence)' : 'Confirmed',
                        isDark,
                        statusColor: AppColors.success,
                      ),
                      if (_verifiedResult!.requestId != null)
                        _verifyRow('Verify.ET Request ID', _verifiedResult!.requestId!, isDark, isMonospace: true),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: _confirmAndProceed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.success,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.done_all, color: Colors.white, size: 20),
                      const SizedBox(width: 10),
                      Text(
                        isAm ? 'ትዕዛዙን አጠናቅቅ' : 'Complete Order with Verified Payment',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 16),
              Center(
                child: Text(
                  'Powered by Verify.ET · Ethiopian Bank Verification Infrastructure',
                  style: TextStyle(
                    fontSize: 10,
                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _verifyRow(String label, String value, bool isDark, {bool highlight = false, Color? statusColor, bool isMonospace = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: highlight ? FontWeight.w800 : FontWeight.w600,
                color: statusColor ?? (highlight ? AppColors.redPrimary : (isDark ? AppColors.pureWhite : AppColors.lightTextPrimary)),
                fontFamily: isMonospace ? 'monospace' : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
