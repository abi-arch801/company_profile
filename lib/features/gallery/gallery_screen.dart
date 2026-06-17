import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_image.dart';
import '../../core/widgets/filter_chips_row.dart';
import '../../data/dummy/dummy_gallery.dart';
import '../../data/models/gallery_model.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});
  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  String _cat = 'Semua';

  List<String> get _categories => ['Semua', ...dummyGallery.map((g) => g.category).toSet()];
  List<GalleryModel> get _filtered => _cat == 'Semua' ? dummyGallery : dummyGallery.where((g) => g.category == _cat).toList();

  @override
  Widget build(BuildContext context) {
    final list = _filtered;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(slivers: [
        _appBar(),
SliverToBoxAdapter(
  child: Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Column(
      children: [
        FilterChipsRow(
          chips: _categories,
          selected: _cat,
          onSelected: (v) => setState(() => _cat = v),
        ),
        const SizedBox(height: 12),
      ],
    ),
  ),
),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (ctx, i) => GestureDetector(
                onTap: () => _showImage(ctx, list, i),
                child: _GalleryItem(gallery: list[i]),
              ),
              childCount: list.length,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.0,
            ),
          ),
        ),
      ]),
    );
  }

  void _showImage(BuildContext context, List<GalleryModel> list, int startIndex) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => _GalleryViewer(items: list, startIndex: startIndex)));
  }

SliverAppBar _appBar() {
  return SliverAppBar(
    expandedHeight: 160,
    pinned: true,
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
    flexibleSpace: LayoutBuilder(
      builder: (context, constraints) {
        final top = MediaQuery.of(context).padding.top;
        final collapsedHeight = kToolbarHeight + top;
        final expandedHeight = 160 + top;

        final t = ((constraints.maxHeight - collapsedHeight) /
                (expandedHeight - collapsedHeight))
            .clamp(0.0, 1.0);

        final leftPadding = 56 - (40 * t);

        return FlexibleSpaceBar(
          titlePadding: EdgeInsets.fromLTRB(leftPadding, 0, 16, 12),
          title: const Text(
            'Galeri Kami',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 17,
            ),
          ),
          background: Container(
            decoration: const BoxDecoration(gradient: AppColors.heroGradient),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 56, 20, 52),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text(
                    'Dokumentasi kantor, workshop, instalasi & tim',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${dummyGallery.length} Foto',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}
}


class _GalleryItem extends StatelessWidget {
  final GalleryModel gallery;
  const _GalleryItem({required this.gallery});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [AppColors.softShadow],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(fit: StackFit.expand, children: [
          AppImage(url: gallery.imageUrl),
          Container(decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Color(0xCC000000)], stops: [0.5, 1.0]))),
          Positioned(
            bottom: 10, left: 10, right: 10,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.8), borderRadius: BorderRadius.circular(10)),
                child: Text(gallery.category, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(height: 4),
              Text(gallery.title, style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700, height: 1.3), maxLines: 2, overflow: TextOverflow.ellipsis),
            ]),
          ),
          Positioned(top: 8, right: 8, child: Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.4), shape: BoxShape.circle),
            child: const Icon(Icons.zoom_out_map_rounded, color: Colors.white, size: 14),
          )),
        ]),
      ),
    );
  }
}

class _GalleryViewer extends StatefulWidget {
  final List<GalleryModel> items;
  final int startIndex;
  const _GalleryViewer({required this.items, required this.startIndex});
  @override
  State<_GalleryViewer> createState() => _GalleryViewerState();
}

class _GalleryViewerState extends State<_GalleryViewer> {
  late int _current;
  late PageController _ctrl;

  @override
  void initState() {
    super.initState();
    _current = widget.startIndex;
    _ctrl = PageController(initialPage: widget.startIndex);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final item = widget.items[_current];
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(children: [
        PageView.builder(
          controller: _ctrl,
          onPageChanged: (i) => setState(() => _current = i),
          itemCount: widget.items.length,
          itemBuilder: (_, i) => InteractiveViewer(
minScale: 1,
maxScale: 4,
child: Center(
child: AppImage(url: widget.items[i].imageUrl),
),
)
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.5), shape: BoxShape.circle), child: const Icon(Icons.close_rounded, color: Colors.white, size: 22)),
              ),
              Text('${_current + 1} / ${widget.items.length}', style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontWeight: FontWeight.w600)),
            ]),
          ),
        ),
        Positioned(
          bottom: 0, left: 0, right: 0,
          child: Container(
            decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black87])),
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(20)),
                child: Text(item.category, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(height: 8),
              Text(item.title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
              if (item.description.isNotEmpty)
                Padding(padding: const EdgeInsets.only(top: 4), child: Text(item.description, style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 13))),
            ]),
          ),
        ),
      ]),
    );
  }
}
