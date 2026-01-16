import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../donation/donate_screen.dart';

class CampaignDetailScreen extends StatelessWidget {
  final Map<String, dynamic> campaign;

  const CampaignDetailScreen({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    final double raised = (campaign['raisedAmount'] ?? 0).toDouble();
    final double target = (campaign['targetAmount'] ?? 1).toDouble();
    final double progress = raised / target;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Campaign Details"),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderImage(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCategoryTag(),
                  const SizedBox(height: 12),
                  _buildTitleAndDescription(),
                  const SizedBox(height: 24),
                  _buildProgressSection(raised, target, progress),
                  const SizedBox(height: 32),
                  _buildDonateButton(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderImage() {
    return Image.network(
      AppConstants.categoryImages[campaign['category']] ?? "",
      height: 230,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        height: 230,
        color: Colors.grey[300],
        child: const Icon(Icons.image_not_supported, size: 50),
      ),
    );
  }

  Widget _buildCategoryTag() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        campaign['category'] ?? "General",
        style: const TextStyle(
          color: AppConstants.primaryGreen,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildTitleAndDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          campaign['title'] ?? "No Title",
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Text(
          campaign['description'] ?? "No Description provided.",
          style: const TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
        ),
      ],
    );
  }

  Widget _buildProgressSection(double raised, double target, double progress) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "ETB $raised raised",
              style: const TextStyle(
                fontWeight: FontWeight.bold, 
                color: AppConstants.primaryGreen,
              ),
            ),
            Text(
              "Target: ETB $target",
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: progress.clamp(0.0, 1.0),
          minHeight: 8,
          borderRadius: BorderRadius.circular(10),
          color: AppConstants.primaryGreen,
          backgroundColor: Colors.green[100],
        ),
      ],
    );
  }

  Widget _buildDonateButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppConstants.primaryGreen,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DonateScreen(campaignId: campaign['title']),
            ),
          );
        },
        child: const Text(
          "Donate Now",
          style: TextStyle(
            fontSize: 18, 
            fontWeight: FontWeight.bold, 
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}