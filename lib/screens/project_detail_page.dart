import 'package:flutter/material.dart';

class ProjectDetailPage extends StatelessWidget {
  const ProjectDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFFE57905)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'DETAIL PROJECT',
          style: TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // -- STEPPER TAHAPAN --
            _buildStepper(currentStep: 1),
            const SizedBox(height: 24),

            // -- KARTU DETAIL UTAMA --
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 2, blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Tahap 1 Pembayaran 40% Production', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 16),

                  const Text('Project Product', style: TextStyle(color: Colors.grey)),
                  const Text('Modern klasik Mater Badroom', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const Text('Mater Badroom', style: TextStyle(color: Color(0xFFE57905))),
                  const Divider(height: 32),

                  const Text('Deadline Pembayaran', style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  Row(children: const [
                    Icon(Icons.calendar_today_outlined, size: 16, color: Colors.grey),
                    SizedBox(width: 8),
                    Text('7 November - 10 November 2025', style: TextStyle(fontWeight: FontWeight.bold)),
                  ]),
                  const SizedBox(height: 16),
                  const _WarningBox(text: 'Bayar sebelum Deadline berakhir. Jika lewat batas waktu, project akan tertunda atau dibatalkan.'),
                  const Divider(height: 32),

                  const Text('Billing Information', style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [
                    Text('Pembayaran tahap 1 (40%)'),
                    Text('Rp100.000', style: TextStyle(fontWeight: FontWeight.bold)),
                  ]),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 8),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [
                    Text('Total amount price', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('Rp100.000', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ]),
                  const SizedBox(height: 16),
                  const _WarningBox(text: 'Pembayaran ini tidak dapat dikembalikan karena langsung digunakan untuk produksi material dan pengerjaan.'),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF4A3A2A),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          ),
          child: const Text('Bayar Sekarang', style: TextStyle(color: Colors.white, fontSize: 16)),
        ),
      ),
    );
  }

  // Helper widget untuk membuat stepper
  Widget _buildStepper({required int currentStep}) {
    return Row(
      children: [
        _buildStep(stepNumber: 1, label: 'Tahap 1', isActive: currentStep >= 1),
        const Expanded(child: Divider(thickness: 1.5)),
        _buildStep(stepNumber: 2, label: 'Tahap 2', isActive: currentStep >= 2),
        const Expanded(child: Divider(thickness: 1.5)),
        _buildStep(stepNumber: 3, label: 'Tahap 3', isActive: currentStep >= 3),
      ],
    );
  }

  // Helper widget untuk membuat satu item di dalam stepper
  Widget _buildStep({required int stepNumber, required String label, required bool isActive}) {
    final activeColor = const Color(0xFFE57905);
    final inactiveColor = Colors.grey.shade400;

    return Column(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isActive ? activeColor : Colors.transparent,
            shape: BoxShape.circle,
            border: Border.all(color: isActive ? activeColor : inactiveColor, width: 2),
          ),
          child: Center(
            child: Text(
              stepNumber.toString(),
              style: TextStyle(color: isActive ? Colors.white : inactiveColor, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: isActive ? activeColor : inactiveColor, fontSize: 12)),
      ],
    );
  }
}

// Helper widget untuk kotak peringatan
class _WarningBox extends StatelessWidget {
  final String text;
  const _WarningBox({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFE57905).withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE57905)),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: Color(0xFFE57905)),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(color: Color(0xFFE57905), fontSize: 12))),
        ],
      ),
    );
  }
}