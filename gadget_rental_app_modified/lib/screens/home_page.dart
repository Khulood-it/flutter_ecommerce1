import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/shop_provider.dart';
import '../widgets/home_banner.dart';
import '../widgets/page_header.dart';
import '../widgets/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool showAllDeals = false;
  bool showAllTrending = false;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ShopProvider>();
    final products = provider.products;

    final todayDeals = products.take(4).toList();
    final trendingDevices = products.skip(4).toList();

    final visibleDeals =
        showAllDeals ? todayDeals : todayDeals.take(2).toList();

    final visibleTrending =
        showAllTrending ? trendingDevices : trendingDevices.take(2).toList();

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          color: const Color(0xff0E8F83),
          backgroundColor: Colors.white,
          onRefresh: () async {
            await provider.fetchProducts();
          },
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 120),
                children: [
                  const PageHeader(
                    title: 'Gadget Rental',
                    subtitle: 'Rent premium devices for your daily needs',
                    icon: Icons.devices_rounded,
                  ),

                  const HomeBanner(),

                  if (provider.errorMessage != null && products.isNotEmpty)
                    _messageBox(
                      icon: Icons.info_rounded,
                      text: provider.errorMessage!,
                      color: Colors.orange,
                    ),

                  if (provider.isLoading)
                    const Padding(
                      padding: EdgeInsets.only(top: 90),
                      child: Center(
                        child: Column(
                          children: [
                            CircularProgressIndicator(),
                            SizedBox(height: 14),
                            Text(
                              'Loading products...',
                              style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else if (provider.errorMessage != null && products.isEmpty)
                    _errorView(provider)
                  else ...[
                    _sectionTitle(
                      title: 'Today Deals',
                      subtitle: 'Fresh devices selected for today',
                      isExpanded: showAllDeals,
                      onTap: () {
                        setState(() {
                          showAllDeals = !showAllDeals;
                        });
                      },
                    ),

                    const SizedBox(height: 18),

                    _productsGrid(visibleDeals),

                    const SizedBox(height: 34),

                    _sectionTitle(
                      title: 'Trending Devices',
                      subtitle: 'Most rented gadgets right now',
                      isExpanded: showAllTrending,
                      onTap: () {
                        setState(() {
                          showAllTrending = !showAllTrending;
                        });
                      },
                    ),

                    const SizedBox(height: 18),

                    _productsGrid(visibleTrending),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _productsGrid(List products) {
    return GridView.builder(
      itemCount: products.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 210,
        mainAxisSpacing: 22,
        crossAxisSpacing: 22,
        childAspectRatio: 0.62,
      ),
      itemBuilder: (context, index) {
        return ProductCard(product: products[index]);
      },
    );
  }

  Widget _errorView(ShopProvider provider) {
    return Padding(
      padding: const EdgeInsets.only(top: 70),
      child: Column(
        children: [
          const Icon(
            Icons.cloud_off_rounded,
            color: Colors.red,
            size: 64,
          ),
          const SizedBox(height: 16),
          Text(
            provider.errorMessage ?? 'Something went wrong',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.red,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: 170,
            height: 48,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff0E8F83),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () async {
                await provider.fetchProducts();
              },
              icon: const Icon(Icons.refresh_rounded),
              label: const Text(
                'Try Again',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _messageBox({
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        border: Border.all(color: color.withOpacity(0.45)),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle({
    required String title,
    required String subtitle,
    required bool isExpanded,
    required VoidCallback onTap,
  }) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xff111827),
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: const Color(0xffE8F6F4),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              isExpanded ? 'Show less' : 'See all',
              style: const TextStyle(
                color: Color(0xff0E8F83),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}