import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_image.dart';
import '../../core/widgets/empty_state_widget.dart';
import '../../core/widgets/filter_chips_row.dart';
import '../../data/dummy/dummy_products.dart';
import '../../data/models/product_model.dart';
import 'product_detail_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});
  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  String _category = 'Semua';
  String _search = '';

  static const _categories = ['Semua', 'Domestik', 'Klinik', 'Rumah Sakit', 'Industri', 'Custom'];

  List<ProductModel> get _filtered => dummyProducts.where((p) {
    final catOk = _category == 'Semua' || p.category == _category;
    final searchOk = _search.isEmpty || p.name.toLowerCase().contains(_search.toLowerCase()) || p.description.toLowerCase().contains(_search.toLowerCase());
    return catOk && searchOk;
  }).toList();

  @override
  Widget build(BuildContext context) {
    final products = _filtered;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(slivers: [
        _appBar(),
        SliverToBoxAdapter(
  child: Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Column(children: [
          _searchBar(),
          FilterChipsRow(chips: _categories, selected: _category, onSelected: (v) => setState(() => _category = v)),
          const SizedBox(height: 4),
           ]),
  ),
),
        products.isEmpty
            ? SliverFillRemaining(child: EmptyStateWidget(
                icon: Icons.search_off_rounded, title: 'Produk tidak ditemukan',
                subtitle: 'Coba ubah kata kunci atau filter kategori',
                actionLabel: 'Reset Filter', onAction: () => setState(() { _category = 'Semua'; _search = ''; }),
              ))
            : SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                sliver: SliverList(delegate: SliverChildBuilderDelegate(
                  (ctx, i) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _ProductCard(product: products[i]),
                  ),
                  childCount: products.length,
                )),
              ),
      ]),
    );
  }

  SliverAppBar _appBar() {
  final hasBackButton = Navigator.canPop(context);

  return SliverAppBar(
    expandedHeight: 145,
    pinned: true,
    centerTitle: false,
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
    flexibleSpace: LayoutBuilder(
      builder: (context, constraints) {
        final double leftPadding;
        if (hasBackButton) {
          final top = MediaQuery.of(context).padding.top;
          final collapsedHeight = kToolbarHeight + top;
          final expandedHeight = 145 + top;

          final t = ((constraints.maxHeight - collapsedHeight) /
                  (expandedHeight - collapsedHeight))
              .clamp(0.0, 1.0);

          // t = 1 saat expanded (title di kiri), t = 0 saat collapsed
          // (title bergeser ke kanan supaya tidak bertumpukan dengan tombol back).
          leftPadding = 16 + (40 * (1 - t));
        } else {
          leftPadding = 16;
        }

        return FlexibleSpaceBar(
          titlePadding: EdgeInsets.fromLTRB(leftPadding, 0, 16, 14),
          title: const Text(
            'Produk IPAL',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 17,
            ),
          ),
          background: const _ProductHeaderBackground(),
        );
      },
    ),
  );
}

  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
      child: Container(
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), boxShadow: [AppColors.softShadow]),
        child: TextField(
          onChanged: (v) => setState(() => _search = v),
          decoration: InputDecoration(
            hintText: 'Cari produk IPAL...',
            prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textMuted, size: 20),
            suffixIcon: _search.isNotEmpty
                ? IconButton(icon: const Icon(Icons.clear_rounded, size: 18, color: AppColors.textMuted), onPressed: () => setState(() => _search = ''))
                : null,
            border: InputBorder.none, enabledBorder: InputBorder.none, focusedBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final ProductModel product;
  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product))),
      child: Container(
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20), boxShadow: [AppColors.softShadow]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Stack(children: [
            AppImage(url: product.imageUrl, height: 190, width: double.infinity, borderRadius: const BorderRadius.vertical(top: Radius.circular(20))),
            if (product.badge.isNotEmpty)
              Positioned(top: 12, left: 12, child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(gradient: AppColors.accentGradient, borderRadius: BorderRadius.circular(20)),
                child: Text(product.badge, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
              )),
            Positioned(top: 12, right: 12, child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.95), borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8)]),
              child: Text(product.capacity, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800, fontSize: 12)),
            )),
            Positioned(bottom: 12, left: 12, child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
              decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.55), borderRadius: BorderRadius.circular(20)),
              child: Text(product.category, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600)),
            )),
          ]),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(product.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: AppColors.textDark, letterSpacing: -0.3)),
                  const SizedBox(height: 6),
                  Text(product.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: AppColors.textBody, fontSize: 13, height: 1.5)),
                ])),
                const SizedBox(width: 12),
                Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18)),
              ]),
              const SizedBox(height: 14),
              const Divider(color: AppColors.divider),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(child: _chip(Icons.water_drop_rounded, product.capacity, AppColors.primary)),
                const SizedBox(width: 8),
                Expanded(child: _chip(Icons.place_rounded, product.usageAreas.first, AppColors.accent)),
                const SizedBox(width: 8),
                Expanded(child: product.price > 0
                    ? _chip(Icons.payments_rounded, 'Rp ${(product.price / 1000000).toStringAsFixed(0)}Jt', AppColors.success)
                    : _chip(Icons.support_agent_rounded, 'Konsultasi', AppColors.warning)),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _chip(IconData icon, String text, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    decoration: BoxDecoration(color: color.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(10)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 12, color: color), const SizedBox(width: 4),
      Flexible(child: Text(text, overflow: TextOverflow.ellipsis, style: TextStyle(color: color, fontSize: 10.5, fontWeight: FontWeight.w700))),
    ]),
  );
}

class _ProductHeaderBackground extends StatelessWidget {
  const _ProductHeaderBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.heroGradient),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 56, 20, 52),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text(
                'Pilih solusi IPAL\nyang tepat untuk Anda',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.75),
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${dummyProducts.length} Produk',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}