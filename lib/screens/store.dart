import 'package:antway/services/ProfileService.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:solar_icons/solar_icons.dart';

class StorePage extends StatefulWidget {
  const StorePage({super.key});

  @override
  State<StorePage> createState() => _StorePageState();
}

class _StorePageState extends State<StorePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfileService>();

    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Custom App Bar
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: Colors.white,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              "Antway Store",
              style: GoogleFonts.poppins(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            actions: [
              _buildCurrencyChip("assets/images/coin.png", profile.coins.toString(), const Color(0xFFFFB300)),
              const SizedBox(width: 8),
              _buildCurrencyChip("assets/images/gem.png", profile.gems.toString(), const Color(0xFF2F80ED)),
              const SizedBox(width: 16),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  labelColor: const Color(0xFF2F80ED),
                  unselectedLabelColor: Colors.black38,
                  labelStyle: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600),
                  tabs: const [
                    Tab(text: "Skinler"),
                    Tab(text: "Güçlendirici"),
                    Tab(text: "Özel"),
                  ],
                ),
              ),
            ),
          ),

          // Store Content
          SliverPadding(
            padding: const EdgeInsets.all(24),
            sliver: SliverFillRemaining(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildSkinGrid(),
                  _buildPowerUpList(),
                  _buildSpecialOffers(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrencyChip(String iconPath, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(iconPath, width: 16, height: 16),
          const SizedBox(width: 6),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkinGrid() {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        final skins = [
          {'name': 'İşçi Karınca', 'price': 'Başlangıç', 'image': 'assets/images/ant_idle.png', 'isGem': false},
          {'name': 'Altın Karınca', 'price': '1000', 'image': 'assets/images/ant_idle.png', 'isGem': false},
          {'name': 'Siber Karınca', 'price': '50', 'image': 'assets/images/ant_idle.png', 'isGem': true},
          {'name': 'Ateş Karıncası', 'price': '2500', 'image': 'assets/images/ant_idle.png', 'isGem': false},
        ];
        return _buildStoreItem(skins[index]);
      },
    );
  }

  Widget _buildStoreItem(Map<String, dynamic> item) {
    bool isGem = item['isGem'] as bool;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF0F0F0)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 100,
            padding: const EdgeInsets.all(16),
            child: Image.asset(item['image'] as String),
          ),
          const SizedBox(height: 8),
          Text(
            item['name'] as String,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (item['price'] != 'Başlangıç')
                  Image.asset(
                    isGem ? 'assets/images/gem.png' : 'assets/images/coin.png',
                    width: 14,
                    height: 14,
                  ),
                if (item['price'] != 'Başlangıç') const SizedBox(width: 6),
                Text(
                  item['price'] as String,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: item['price'] == 'Başlangıç' ? Colors.green : Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPowerUpList() {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _buildListStoreItem(
          "XP Takviyesi",
          "1 Saat boyunca 2x XP kazanımı sağlar.",
          "250",
          SolarIconsBold.routing,
          const Color(0xFF2F80ED),
        ),
        _buildListStoreItem(
          "Odak Kalkanı",
          "Timer durdurulduğunda ceza almanı engeller.",
          "500",
          SolarIconsBold.shieldCheck,
          const Color(0xFF27AE60),
        ),
      ],
    );
  }

  Widget _buildListStoreItem(String title, String desc, String price, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF0F0F0)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                Text(
                  desc,
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.black38),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFB300).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Image.asset('assets/images/coin.png', width: 14, height: 14),
                const SizedBox(width: 6),
                Text(
                  price,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFFFFB300),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecialOffers() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2F80ED), Color(0xFF56CCF2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Sınırlı Süre!",
                style: GoogleFonts.poppins(color: Colors.white70, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                "Mavi Kristal Paketi",
                style: GoogleFonts.poppins(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(SolarIconsBold.star, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    "100 Mücevher + Özel Avatar Çerçevesi",
                    style: GoogleFonts.poppins(color: Colors.white, fontSize: 13),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF2F80ED),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: Text("Satın Al - 49.99 TL", style: GoogleFonts.poppins(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
