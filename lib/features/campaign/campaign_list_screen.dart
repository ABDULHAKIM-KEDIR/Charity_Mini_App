import 'package:flutter/material.dart';
import '../../core/constants.dart';
import 'campaign_detail_screen.dart';

class CampaignListScreen extends StatefulWidget {
  final String? category;
  const CampaignListScreen({super.key, this.category});

  @override
  State<CampaignListScreen> createState() => _CampaignListScreenState();
}

class _CampaignListScreenState extends State<CampaignListScreen> {
  
  final List<Map<String, dynamic>> allCampaigns = [
    {
      "title": "School Supplies for Rural Ethiopia",
      "category": "Education",
      "raisedAmount": 45000.0,
      "targetAmount": 100000.0,
      "donors": 234,
      "description": "Providing essential learning materials to students in remote villages."
    },
    {
      "title": "Emergency Food Relief",
      "category": "Food",
      "raisedAmount": 78000.0,
      "targetAmount": 150000.0,
      "donors": 456,
      "description": "Distributing food packages to families affected by drought."
    },
    {
      "title": "Medical Equipment for Clinics",
      "category": "Medical",
      "raisedAmount": 32000.0,
      "targetAmount": 80000.0,
      "donors": 178,
      "description": "Helping local clinics get the tools they need to save lives."
    },
    {
      "title": "Clean Water Initiative",
      "category": "Infrastructure",
      "raisedAmount": 56000.0,
      "targetAmount": 120000.0,
      "donors": 312,
      "description": "Building sustainable water wells for communities."
    },
  ];

  List<Map<String, dynamic>> displayedCampaigns = [];
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    
    displayedCampaigns = widget.category == null
        ? allCampaigns
        : allCampaigns.where((c) => c['category'] == widget.category).toList();
  }

  void _filterSearch(String query) {
    setState(() {
      searchQuery = query;
      displayedCampaigns = allCampaigns.where((campaign) {
        final matchesQuery = campaign['title'].toLowerCase().contains(query.toLowerCase());
        final matchesCategory = widget.category == null || campaign['category'] == widget.category;
        return matchesQuery && matchesCategory;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category ?? "All Campaigns", style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: _filterSearch,
              decoration: InputDecoration(
                hintText: "Search campaigns...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),
          
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: displayedCampaigns.length,
              itemBuilder: (context, index) {
                final item = displayedCampaigns[index];
                return _buildHorizontalCard(context, item);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalCard(BuildContext context, Map<String, dynamic> campaign) {
    double progress = campaign['raisedAmount'] / campaign['targetAmount'];

    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => CampaignDetailScreen(campaign: campaign)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[200]!),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                AppConstants.categoryImages[campaign['category']] ?? "",
                width: 80, height: 80, fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey, width: 80, height: 80),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(campaign['category'], style: const TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold)),
                  Text(campaign['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(value: progress, color: Colors.green, backgroundColor: Colors.grey[200], minHeight: 4),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("ETB ${campaign['raisedAmount']}", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12)),
                      Text("${campaign['donors']} donors", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}