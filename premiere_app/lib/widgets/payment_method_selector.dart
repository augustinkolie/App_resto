import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

enum PaymentMethod { orangeMoney, paypal, creditCard }

class PaymentMethodSelector extends StatefulWidget {
  final Function(PaymentMethod) onMethodSelected;
  final PaymentMethod initialMethod;

  const PaymentMethodSelector({
    super.key,
    required this.onMethodSelected,
    this.initialMethod = PaymentMethod.creditCard,
  });

  @override
  State<PaymentMethodSelector> createState() => _PaymentMethodSelectorState();
}

class _PaymentMethodSelectorState extends State<PaymentMethodSelector> {
  late PaymentMethod _selectedMethod;

  @override
  void initState() {
    super.initState();
    _selectedMethod = widget.initialMethod;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Moyen de paiement',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        _buildMethodItem(
          method: PaymentMethod.orangeMoney,
          title: 'Orange Money',
          icon: Icons.smartphone,
          color: Colors.orange[700]!,
        ),
        const SizedBox(height: 8),
        _buildMethodItem(
          method: PaymentMethod.paypal,
          title: 'PayPal',
          icon: Icons.account_balance_wallet_outlined,
          color: const Color(0xFF003087),
        ),
        const SizedBox(height: 8),
        _buildMethodItem(
          method: PaymentMethod.creditCard,
          title: 'Carte Bancaire',
          icon: Icons.credit_card,
          color: Colors.blue[800]!,
        ),
        const SizedBox(height: 20),
        _buildDynamicFields(),
      ],
    );
  }

  Widget _buildMethodItem({
    required PaymentMethod method,
    required String title,
    required IconData icon,
    required Color color,
  }) {
    bool isSelected = _selectedMethod == method;

    return GestureDetector(
      onTap: () {
        setState(() => _selectedMethod = method);
        widget.onMethodSelected(method);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.05) : Colors.grey[50],
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? color : Colors.grey[200]!,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected ? color : Colors.grey[200],
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : Colors.grey[600],
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.poppins(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? color : Colors.black87,
                ),
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: color, size: 24)
                  .animate()
                  .scale(duration: 200.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildDynamicFields() {
    Widget content;
    switch (_selectedMethod) {
      case PaymentMethod.orangeMoney:
        content = Column(
          key: const ValueKey('orange'),
          children: [
            _buildInputField(
              label: 'Numéro Orange Money',
              hint: 'Ex: 07 00 00 00 00',
              icon: Icons.phone_android,
              keyboardType: TextInputType.phone,
            ),
          ],
        );
        break;
      case PaymentMethod.paypal:
        content = Column(
          key: const ValueKey('paypal'),
          children: [
            _buildInputField(
              label: 'Email PayPal',
              hint: 'votre@email.com',
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
            ),
          ],
        );
        break;
      case PaymentMethod.creditCard:
        content = Column(
          key: const ValueKey('card'),
          children: [
            _buildInputField(
              label: 'Numéro de carte',
              hint: '0000 0000 0000 0000',
              icon: Icons.credit_card,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildInputField(
                    label: 'Expiration',
                    hint: 'MM/AA',
                    icon: Icons.calendar_today,
                    keyboardType: TextInputType.datetime,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInputField(
                    label: 'CVV',
                    hint: '123',
                    icon: Icons.lock_outline,
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
          ],
        );
        break;
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.1),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
      child: content,
    );
  }

  Widget _buildInputField({
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        hintStyle: GoogleFonts.poppins(color: Colors.grey, fontSize: 13),
        prefixIcon: Icon(icon, color: Colors.orange, size: 20),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.orange, width: 1),
        ),
        labelStyle: GoogleFonts.poppins(fontSize: 14),
      ),
    );
  }
}
