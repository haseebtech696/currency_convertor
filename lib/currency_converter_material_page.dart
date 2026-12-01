// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

class CurrencyInfo {
  final String code;
  final String name;
  final String symbol;
  final double rateToUsd;

  const CurrencyInfo({
    required this.code,
    required this.name,
    required this.symbol,
    required this.rateToUsd,
  });
}

class CurrencyConverterMaterialPage extends StatefulWidget {
  const CurrencyConverterMaterialPage({super.key});

  @override
  State<CurrencyConverterMaterialPage> createState() =>
      _CurrencyConverterMaterialPageState();
}

class _CurrencyConverterMaterialPageState
    extends State<CurrencyConverterMaterialPage> {
  static const Map<String, CurrencyInfo> _currencies = {
    'USD': CurrencyInfo(code: 'USD', name: 'US Dollar', symbol: '\$', rateToUsd: 1.0),
    'EUR': CurrencyInfo(code: 'EUR', name: 'Euro', symbol: '€', rateToUsd: 0.92),
    'GBP': CurrencyInfo(code: 'GBP', name: 'British Pound', symbol: '£', rateToUsd: 0.79),
    'INR': CurrencyInfo(code: 'INR', name: 'Indian Rupee', symbol: '₹', rateToUsd: 83.50),
    'JPY': CurrencyInfo(code: 'JPY', name: 'Japanese Yen', symbol: '¥', rateToUsd: 155.20),
    'AUD': CurrencyInfo(code: 'AUD', name: 'Australian Dollar', symbol: 'A\$', rateToUsd: 1.52),
    'CAD': CurrencyInfo(code: 'CAD', name: 'Canadian Dollar', symbol: 'C\$', rateToUsd: 1.37),
    'AED': CurrencyInfo(code: 'AED', name: 'UAE Dirham', symbol: 'AED', rateToUsd: 3.67),
    'CNY': CurrencyInfo(code: 'CNY', name: 'Chinese Yuan', symbol: '¥', rateToUsd: 7.23),
    'SGD': CurrencyInfo(code: 'SGD', name: 'Singapore Dollar', symbol: 'S\$', rateToUsd: 1.35),
  };

  String _fromCurrency = 'USD';
  String _toCurrency = 'INR';
  double _convertedResult = 0.0;
  final TextEditingController _textEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _textEditingController.addListener(_calculateConversion);
  }

  void _calculateConversion() {
    final amount = double.tryParse(_textEditingController.text) ?? 0.0;
    final fromRate = _currencies[_fromCurrency]?.rateToUsd ?? 1.0;
    final toRate = _currencies[_toCurrency]?.rateToUsd ?? 1.0;

    setState(() {
      _convertedResult = (amount / fromRate) * toRate;
    });
  }

  void _swapCurrencies() {
    setState(() {
      final temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;
    });
    _calculateConversion();
  }

  String _formatAmount(double value) {
    if (value == 0) return '0.00';
    final parts = value.toStringAsFixed(2).split('.');
    final regexp = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    final formattedInteger =
        parts[0].replaceAllMapped(regexp, (match) => '${match[1]},');
    return '$formattedInteger.${parts[1]}';
  }

  @override
  void dispose() {
    _textEditingController.removeListener(_calculateConversion);
    _textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fromInfo = _currencies[_fromCurrency]!;
    final toInfo = _currencies[_toCurrency]!;
    final exchangeRate = toInfo.rateToUsd / fromInfo.rateToUsd;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F172A),
              Color(0xFF1E293B),
              Color(0xFF334155),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // App Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: const BoxDecoration(
                          color: Color.fromRGBO(255, 193, 7, 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.currency_exchange,
                          color: Colors.amber,
                          size: 32,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Currency Converter',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // Result Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.indigo.shade600,
                          Colors.purple.shade600,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromRGBO(156, 39, 176, 0.3),
                          blurRadius: 20,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text(
                          'Converted Amount',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color.fromRGBO(255, 255, 255, 0.8),
                          ),
                        ),
                        const SizedBox(height: 10),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            '${toInfo.symbol} ${_formatAmount(_convertedResult)}',
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(255, 255, 255, 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '1 ${fromInfo.code} = ${_formatAmount(exchangeRate)} ${toInfo.code}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Main Input & Selector Form Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xE61E293B),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: const Color.fromRGBO(255, 255, 255, 0.1),
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromRGBO(0, 0, 0, 0.2),
                          blurRadius: 15,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Amount TextField
                        TextField(
                          controller: _textEditingController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: InputDecoration(
                            labelText: 'Enter Amount',
                            labelStyle: const TextStyle(color: Colors.grey),
                            hintText: 'e.g. 100',
                            hintStyle: const TextStyle(
                              color: Color.fromRGBO(158, 158, 158, 0.5),
                            ),
                            prefixIcon: Icon(
                              Icons.attach_money,
                              color: Colors.indigo.shade300,
                            ),
                            suffixIcon: _textEditingController.text.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(
                                      Icons.clear,
                                      color: Colors.grey,
                                    ),
                                    onPressed: () {
                                      _textEditingController.clear();
                                    },
                                  )
                                : null,
                            filled: true,
                            fillColor: const Color(0xFF0F172A),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: Colors.indigo.shade400,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Currency Selector Row
                        Row(
                          children: [
                            // From Currency Dropdown
                            Expanded(
                              child: _buildCurrencyDropdown(
                                label: 'From',
                                value: _fromCurrency,
                                onChanged: (newValue) {
                                  if (newValue != null) {
                                    setState(() {
                                      _fromCurrency = newValue;
                                    });
                                    _calculateConversion();
                                  }
                                },
                              ),
                            ),

                            // Swap Button
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              child: Material(
                                color: Colors.indigo.shade600,
                                shape: const CircleBorder(),
                                elevation: 4,
                                child: InkWell(
                                  customBorder: const CircleBorder(),
                                  onTap: _swapCurrencies,
                                  child: const Padding(
                                    padding: EdgeInsets.all(12.0),
                                    child: Icon(
                                      Icons.swap_horiz,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // To Currency Dropdown
                            Expanded(
                              child: _buildCurrencyDropdown(
                                label: 'To',
                                value: _toCurrency,
                                onChanged: (newValue) {
                                  if (newValue != null) {
                                    setState(() {
                                      _toCurrency = newValue;
                                    });
                                    _calculateConversion();
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Action Button
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: _calculateConversion,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.indigo.shade600,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 4,
                            ),
                            child: const Text(
                              'Convert Currency',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCurrencyDropdown({
    required String label,
    required String value,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color.fromRGBO(255, 255, 255, 0.08),
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: const Color(0xFF1E293B),
              icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
              onChanged: onChanged,
              items: _currencies.keys.map((String code) {
                final currency = _currencies[code]!;
                return DropdownMenuItem<String>(
                  value: code,
                  child: Row(
                    children: [
                      Text(
                        currency.symbol,
                        style: TextStyle(
                          color: Colors.indigo.shade300,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          code,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}