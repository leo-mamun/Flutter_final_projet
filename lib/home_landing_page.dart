import 'package:flutter/material.dart';
import 'package:homeservices/pages/login_page.dart';
import 'package:homeservices/pages/register_page.dart';
import 'package:homeservices/pages/provider_list_page.dart';

class HomeLandingPage extends StatelessWidget {
  const HomeLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        titleSpacing: 16,
        title: Row(
          children: [
            const Icon(Icons.home_repair_service_outlined, color: Colors.blue),
            const SizedBox(width: 8),
            Text(
              'ServiceHub',
              style: TextStyle(
                color: Colors.blue.shade700,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Login()),
            ),
            child: const Text('Sign In'),
          ),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RegisterPage()),
              ),
              child: const Text('Join as Provider'),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProviderListPage()),
        ),
        child: const Icon(Icons.list),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ---------- HERO ----------
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1C62E3), Color(0xFF10A86F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Column(
                    children: [
                      const Text(
                        'Find Trusted Local Service Providers',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Connect with verified professionals for home services, repairs, and '
                        'maintenance. Quality work, guaranteed.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: 16, height: 1.4),
                      ),
                      const SizedBox(height: 28),
                      const _SearchBar(),
                      const SizedBox(height: 18),
                      const _PopularServicesChips(),
                    ],
                  ),
                ),
              ),
            ),
            // ---------- BROWSE SERVICES ----------
            const _SectionTitle(
              title: 'Browse Services',
              subtitle: 'Find the right professional for any job around your home',
            ),
            const SizedBox(height: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _ServicesGrid(),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ---------------- Widgets ----------------

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 720;
    final svcCtrl = TextEditingController();
    final zipCtrl = TextEditingController();

    final boxDecoration = BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: const [BoxShadow(blurRadius: 14, color: Colors.black12, offset: Offset(0, 6))],
    );

    final inputs = [
      Expanded(
        flex: 5,
        child: _RoundedField(
          controller: svcCtrl,
          hint: 'What service do you need?',
          icon: Icons.search,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        flex: 3,
        child: _RoundedField(
          controller: zipCtrl,
          hint: 'Enter your zip code',
          icon: Icons.location_on_outlined,
        ),
      ),
      const SizedBox(width: 12),
      SizedBox(
        height: 52,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE05A00),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(horizontal: 22),
          ),
          onPressed: () {
            // Hook search functionality here
          },
          child: const Text('Find Providers', style: TextStyle(fontWeight: FontWeight.w700)),
        ),
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: boxDecoration,
      child: isNarrow
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                inputs[0],
                const SizedBox(height: 10),
                inputs[2],
                const SizedBox(height: 10),
                inputs[4],
              ],
            )
          : Row(children: inputs),
    );
  }
}

class _RoundedField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  const _RoundedField({required this.controller, required this.hint, required this.icon});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFF8FAFD),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE3E7EF)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE3E7EF)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.blue.shade400),
        ),
      ),
    );
  }
}

class _PopularServicesChips extends StatelessWidget {
  const _PopularServicesChips();

  @override
  Widget build(BuildContext context) {
    final items = ['Plumbing', 'Electrical', 'House Cleaning', 'Handyman', 'HVAC', 'Painting'];
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 10,
      runSpacing: 10,
      children: items
          .map((e) => Chip(
                label: Text(e),
                backgroundColor: Colors.white.withOpacity(.15),
                labelStyle: const TextStyle(color: Colors.white),
                side: BorderSide(color: Colors.white.withOpacity(.25)),
              ))
          .toList(),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  const _SectionTitle({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 28, 16, 8),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

class _ServicesGrid extends StatelessWidget {
  const _ServicesGrid();

  final _cards = const [
    _ServiceCard(icon: Icons.plumbing, title: 'Plumbing', providers: 124),
    _ServiceCard(icon: Icons.electrical_services, title: 'Electrical', providers: 89),
    _ServiceCard(icon: Icons.cleaning_services, title: 'Cleaning', providers: 156),
    _ServiceCard(icon: Icons.handyman, title: 'Handyman', providers: 203),
    _ServiceCard(icon: Icons.ac_unit, title: 'HVAC', providers: 67),
    _ServiceCard(icon: Icons.format_paint, title: 'Painting', providers: 92),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    int cross = 2;
    if (width > 600) cross = 3;
    if (width > 900) cross = 5;

    return GridView.count(
      crossAxisCount: cross,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: _cards,
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final int providers;
  const _ServiceCard({required this.icon, required this.title, required this.providers});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          // Navigate to service list
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 28),
              const SizedBox(height: 10),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text(
                '$providers providers',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}