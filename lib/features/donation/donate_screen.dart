import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants.dart';
import '../../core/routes.dart';
import 'chapa_service.dart';

class DonateScreen extends StatefulWidget {
  final String campaignId;
  const DonateScreen({super.key, required this.campaignId});

  @override
  State<DonateScreen> createState() => _DonateScreenState();
}

class _DonateScreenState extends State<DonateScreen> {
  
  double? selectedAmount;
  String selectedPaymentMethod = "Telebirr";
  bool isLoading = false;

  final TextEditingController _customAmountController = TextEditingController();
  final List<double> presetAmounts = [100, 500, 1000, 5000];


  void _handleAmountSelection(double amount) {
    setState(() {
      selectedAmount = amount;
      _customAmountController.text = amount.toStringAsFixed(0);
    });
  }

  Future<void> _processPayment() async {
    if (selectedAmount == null || selectedAmount! <= 0) return;

    setState(() => isLoading = true);

  
    final checkoutUrl = await ChapaService.initializePayment(
      email: "donor@example.com", 
      amount: selectedAmount!,
      txRef: "tx-${DateTime.now().millisecondsSinceEpoch}",
      campaignTitle: widget.campaignId,
    );

    setState(() => isLoading = false);

    if (checkoutUrl != null) {
      final Uri url = Uri.parse(checkoutUrl);
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      }
    } else {
      
      _showSuccessDialog();
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle,
              color: AppConstants.primaryColor,
              size: 80,
            ),
            const SizedBox(height: 16),
            const Text(
              "Thank You!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "Your donation of ${AppConstants.currency} ${selectedAmount?.toStringAsFixed(0)} to ${widget.campaignId} was successful.",
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            _buildDialogButton(),
          ],
        ),
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("Select Amount (${AppConstants.currency})"),
            const SizedBox(height: 16),
            _buildPresetGrid(),
            const SizedBox(height: 24),
            _buildCustomAmountField(),
            const SizedBox(height: 32),
            _buildSectionTitle("Payment Method"),
            const SizedBox(height: 16),
            _buildPaymentOptions(),
            if (selectedAmount != null && selectedAmount! > 0)
              _buildSummaryCard(),
            const SizedBox(height: 100), 
          ],
        ),
      ),
      bottomSheet: _buildBottomButton(),
    );
  }



  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppConstants.primaryColor,
      elevation: 0,
      title: const Text(
        "Make a Donation",
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    );
  }

  Widget _buildPresetGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2.5,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: presetAmounts.length,
      itemBuilder: (context, index) {
        bool isSelected = selectedAmount == presetAmounts[index];
        return InkWell(
          onTap: () => _handleAmountSelection(presetAmounts[index]),
          child: Container(
            decoration: BoxDecoration(
              color: isSelected ? AppConstants.lightGreen : Colors.white,
              border: Border.all(
                color: isSelected
                    ? AppConstants.primaryColor
                    : Colors.grey[200]!,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(
                AppConstants.defaultBorderRadius,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              "${AppConstants.currency} ${presetAmounts[index].toInt()}",
              style: TextStyle(
                color: isSelected ? AppConstants.primaryColor : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCustomAmountField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Or enter custom amount",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _customAmountController,
          keyboardType: TextInputType.number,
          onChanged: (val) =>
              setState(() => selectedAmount = double.tryParse(val)),
          decoration: InputDecoration(
            prefixText: "${AppConstants.currency}  ",
            hintText: "Enter amount",
            filled: true,
            fillColor: Colors.grey[50],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                AppConstants.defaultBorderRadius,
              ),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                AppConstants.defaultBorderRadius,
              ),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentOptions() {
    return Column(
      children: [
        _buildPaymentTile(
          "Telebirr",
          "Mobile payment",
          "TB",
          const Color(0xFFFFF3E0),
        ),
        const SizedBox(height: 12),
        _buildPaymentTile(
          "Commercial Bank",
          "Bank transfer",
          "CBE",
          const Color(0xFFE3F2FD),
        ),
      ],
    );
  }

  Widget _buildPaymentTile(String title, String sub, String code, Color bg) {
    bool isSelected = selectedPaymentMethod == title;
    return InkWell(
      onTap: () => setState(() => selectedPaymentMethod = title),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? AppConstants.primaryColor : Colors.grey[100]!,
          ),
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        ),
        child: Row(
          children: [
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Text(
                code,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    sub,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
            Radio(
              value: title,
              groupValue: selectedPaymentMethod,
              activeColor: AppConstants.primaryColor,
              onChanged: (v) =>
                  setState(() => selectedPaymentMethod = v.toString()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      margin: const EdgeInsets.only(top: 32),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF1FBF4),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildSummaryRow(
            "Donation Amount",
            "${AppConstants.currency} ${selectedAmount!.toStringAsFixed(0)}",
          ),
          const SizedBox(height: 8),
          _buildSummaryRow("Processing Fee", "${AppConstants.currency} 0.00"),
          const Divider(height: 24),
          _buildSummaryRow(
            "Total",
            "${AppConstants.currency} ${selectedAmount!.toStringAsFixed(0)}",
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String val, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          val,
          style: const TextStyle(
            color: AppConstants.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomButton() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      decoration: const BoxDecoration(color: Colors.white),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppConstants.primaryColor,
            disabledBackgroundColor: Colors.green[200],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          onPressed: (selectedAmount != null && !isLoading)
              ? _processPayment
              : null,
          child: isLoading
              ? const CircularProgressIndicator(color: Colors.white)
              : const Text(
                  "Proceed to Pay",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildDialogButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppConstants.primaryColor,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () {
          
          Navigator.pushNamedAndRemoveUntil(
            context,
            Routes.home,
            (route) => false,
          );
        },
        child: const Text(
          "Back to Home",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
