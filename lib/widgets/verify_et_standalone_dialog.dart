import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../services/verify_et_service.dart';

class VerifyEtStandaloneDialog extends StatefulWidget {
  const VerifyEtStandaloneDialog({super.key});

  static void show(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => const VerifyEtStandaloneDialog(),
    );
  }

  @override
  State<VerifyEtStandaloneDialog> createState() => _VerifyEtStandaloneDialogState();
}

class _VerifyEtStandaloneDialogState extends State<VerifyEtStandaloneDialog> {
  String _selectedBankId = 'cbe';
  final _refController = TextEditingController();
  final _suffixController = TextEditingController();
  final _phoneController = TextEditingController();

  bool _isVerifying = false;
  String? _statusText;
  VerifyEtResult? _verifiedResult;
  String? _errorMessage;

  @override
  void dispose() {
    _refController.dispose();
    _suffixController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  EthiopianBankInfo get _selectedBank =>
      VerifyEtService.getBank(_selectedBankId) ?? VerifyEtService.supportedBanks.first;

  void _fillSample(String sampleType) {
    if (sampleType == 'cbe') {
      setState(() {
        _selectedBankId = 'cbe';
        _refController.text = 'fHCxy98214Example';
        _suffixController.clear();
        _errorMessage = null;
      });
    } else if (sampleType == 'telebirr') {
      setState(() {
        _selectedBankId = 'telebirr';
        _refController.text = 'DET8FJGUJ4';
        _suffixController.clear();
        _errorMessage = null;
      });
    } else if (sampleType == 'boa') {
      setState(() {
        _selectedBankId = 'boa';
        _refController.text = 'FT26001234';
        _suffixController.text = '77441';
        _errorMessage = null;
      });
    }
  }

  Future<void> _handleVerify() async {
    final ref = _refController.text.trim();
    if (ref.isEmpty) {
      setState(() {
        _errorMessage = 'Please provide a receipt number or transaction reference.';
      });
      return;
    }

    if (_selectedBank.requiresSuffix && _suffixController.text.trim().length != 5) {
      setState(() {
        _errorMessage = 'Bank of Abyssinia requires a 5-digit account suffix.';
      });
      return;
    }

    setState(() {
      _isVerifying = true;
      _errorMessage = null;
      _statusText = 'Verifying with Verify.ET API gateway...';
    });

    final result = await VerifyEtService.verifyTransaction(
      bank: _selectedBankId,
      reference: ref,
      suffix: _selectedBank.requiresSuffix ? _suffixController.text.trim() : null,
      phone: _selectedBank.requiresPhone ? _phoneController.text.trim() : null,
    );

    if (!mounted) return;

    setState(() {
      _isVerifying = false;
      if (result.verified) {
        _verifiedResult = result;
      } else {
        _errorMessage = result.message ?? 'Verification failed. Please check the receipt reference.';
      }
    });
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
        width: 600,
        padding: const EdgeInsets.all(28),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                        Expanded(
                          child: Text(
                            isAm ? 'የባንክ ክፍያ ማረጋገጫ መሳሪያ' : 'Verify Bank Transaction',
                            overflow: TextOverflow.ellipsis,
                            style: AppTheme.headingFont(
                              context,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                isAm
                    ? 'በVerify.ET የተደገፈ የኢትዮጵያ ባንኮች (CBE, BOA, Telebirr, Awash, Dashen) የክፍያ ደረሰኝ ማረጋገጫ።'
                    : 'Check any Ethiopian bank transaction receipt, reference number, or settlement account confirmation via Verify.ET.',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                ),
              ),
              const SizedBox(height: 20),

              // Sample quick actions
              Row(
                children: [
                  Text(
                    isAm ? 'ፈጣን የሙከራ ናሙና:' : 'Quick Test Samples:',
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(width: 8),
                  Wrap(
                    spacing: 6,
                    children: [
                      _sampleChip('CBE Receipt', () => _fillSample('cbe')),
                      _sampleChip('Telebirr', () => _fillSample('telebirr')),
                      _sampleChip('BOA FT', () => _fillSample('boa')),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Bank Selector
              Text(
                isAm ? 'ባንክ ይምረጡ' : 'Select Bank',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: VerifyEtService.supportedBanks.map((b) {
                  final isSelected = b.id == _selectedBankId;
                  return InkWell(
                    onTap: () {
                      setState(() {
                        _selectedBankId = b.id;
                        _verifiedResult = null;
                        _errorMessage = null;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? (isDark ? AppColors.darkBorderLight : Colors.black)
                            : (isDark ? AppColors.darkCard : AppColors.lightCard),
                        border: Border.all(
                          color: isSelected ? AppColors.redPrimary : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                        ),
                      ),
                      child: Text(
                        isAm ? b.nameAm : b.shortName,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                          color: isSelected ? Colors.white : (isDark ? AppColors.pureWhite : AppColors.lightTextPrimary),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 18),

              // Reference Input
              TextField(
                controller: _refController,
                decoration: InputDecoration(
                  labelText: isAm ? _selectedBank.referenceLabelAm : _selectedBank.referenceLabelEn,
                  hintText: isAm ? _selectedBank.referenceHintAm : _selectedBank.referenceHintEn,
                  border: const OutlineInputBorder(borderRadius: BorderRadius.zero),
                  prefixIcon: const Icon(Icons.receipt, size: 20),
                ),
              ),

              if (_selectedBank.requiresSuffix) ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _suffixController,
                  maxLength: 5,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: '5-Digit Account Suffix (Required for BOA)',
                    border: OutlineInputBorder(borderRadius: BorderRadius.zero),
                    prefixIcon: Icon(Icons.pin, size: 20),
                  ),
                ),
              ],

              if (_selectedBank.requiresPhone) ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'CBE Birr Phone Number',
                    border: OutlineInputBorder(borderRadius: BorderRadius.zero),
                    prefixIcon: Icon(Icons.phone, size: 20),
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

              const SizedBox(height: 18),

              // Verify button
              ElevatedButton(
                onPressed: _isVerifying ? null : _handleVerify,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.redPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isVerifying
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation(Colors.white)),
                          ),
                          const SizedBox(width: 10),
                          Text(_statusText ?? 'Verifying with Verify.ET...', style: const TextStyle(color: Colors.white)),
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.verified, size: 18, color: Colors.white),
                          const SizedBox(width: 8),
                          Text(
                            isAm ? 'ደረሰኝ አረጋግጥ' : 'Verify Transaction (Verify.ET)',
                            style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.white),
                          ),
                        ],
                      ),
              ),

              if (_verifiedResult != null) ...[
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.08),
                    border: Border.all(color: AppColors.success),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.verified, color: AppColors.success, size: 24),
                          const SizedBox(width: 10),
                          Text(
                            isAm ? 'ክፍያው ተረጋግጧል' : 'Transaction Authenticated',
                            style: AppTheme.headingFont(
                              context,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppColors.success,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _row('Bank', _verifiedResult!.bank?.toUpperCase() ?? _selectedBank.shortName, isDark),
                      _row('Reference Number', _verifiedResult!.reference ?? _refController.text, isDark),
                      _row('Verified Amount', '${currencyFormatter.format(_verifiedResult!.amount ?? 0)} ${_verifiedResult!.currency}', isDark, isBold: true),
                      _row('Sender Name', _verifiedResult!.senderName ?? 'N/A', isDark),
                      _row('Settlement Match', _verifiedResult!.settlementMatched == true ? 'MATCHED' : 'Verified', isDark),
                      if (_verifiedResult!.requestId != null)
                        _row('Verify.ET Request ID', _verifiedResult!.requestId!, isDark),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _sampleChip(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        color: AppColors.redPrimary.withValues(alpha: 0.1),
        child: Text(
          label,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.redPrimary),
        ),
      ),
    );
  }

  Widget _row(String label, String value, bool isDark, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 11, color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
                color: isBold ? AppColors.redPrimary : (isDark ? AppColors.pureWhite : AppColors.lightTextPrimary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
