import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/filter_chips_row.dart';
import '../../core/widgets/empty_state_widget.dart';
import '../../data/dummy/dummy_faq.dart';
import '../../data/models/faq_model.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});
  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  String _cat = 'Semua';
  String _search = '';

  List<String> get _categories => ['Semua', ...dummyFaq.map((f) => f.category).toSet()];
  List<FaqModel> get _filtered => dummyFaq.where((f) {
    final catOk = _cat == 'Semua' || f.category == _cat;
    final searchOk = _search.isEmpty || f.question.toLowerCase().contains(_search.toLowerCase()) || f.answer.toLowerCase().contains(_search.toLowerCase());
    return catOk && searchOk;
  }).toList();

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
    child: Column(children: [
          _searchBar(),
          FilterChipsRow(chips: _categories, selected: _cat, onSelected: (v) => setState(() => _cat = v)),
          const SizedBox(height: 8),
    ]),
  ),
),
        list.isEmpty
            ? SliverFillRemaining(child: EmptyStateWidget(
                icon: Icons.help_outline_rounded, title: 'Pertanyaan tidak ditemukan',
                subtitle: 'Coba ubah kata kunci atau filter kategori',
                actionLabel: 'Reset', onAction: () => setState(() { _cat = 'Semua'; _search = ''; }),
              ))
            : SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                sliver: SliverList(delegate: SliverChildBuilderDelegate(
                  (ctx, i) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _FaqItem(faq: list[i], number: i + 1),
                  ),
                  childCount: list.length,
                )),
              ),
        SliverToBoxAdapter(child: _ctaCard(context)),
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ]),
    );
  }

  SliverAppBar _appBar() {
  return SliverAppBar(
    expandedHeight: 155,
    pinned: true,
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
    flexibleSpace: LayoutBuilder(
      builder: (context, constraints) {
        final top = MediaQuery.of(context).padding.top;
        final collapsedHeight = kToolbarHeight + top;
        final expandedHeight = 155 + top;

        final t = ((constraints.maxHeight - collapsedHeight) /
                (expandedHeight - collapsedHeight))
            .clamp(0.0, 1.0);

        final leftPadding = 56 - (40 * t);

        return FlexibleSpaceBar(
          titlePadding: EdgeInsets.fromLTRB(leftPadding, 0, 16, 14),
          title: const Text(
            'FAQ',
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
                    'Pertanyaan yang Sering Ditanyakan',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${dummyFaq.length} pertanyaan tersedia di ${_categories.length - 1} kategori',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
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

  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
      child: Container(
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), boxShadow: [AppColors.softShadow]),
        child: TextField(
          onChanged: (v) => setState(() => _search = v),
          decoration: InputDecoration(
            hintText: 'Cari pertanyaan...',
            prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textMuted, size: 20),
            suffixIcon: _search.isNotEmpty ? IconButton(icon: const Icon(Icons.clear_rounded, size: 18, color: AppColors.textMuted), onPressed: () => setState(() => _search = '')) : null,
            border: InputBorder.none, enabledBorder: InputBorder.none, focusedBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }

  Widget _ctaCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [AppColors.cardShadow],
        ),
        child: Row(children: [
          Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.help_center_rounded, color: Colors.white, size: 26)),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Pertanyaan tidak ada di sini?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14)),
            Text('Hubungi tim kami langsung via WhatsApp', style: TextStyle(color: Colors.white.withValues(alpha: 0.78), fontSize: 12)),
          ])),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: const Text('Membuka WhatsApp...'), backgroundColor: AppColors.success,
              behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), margin: const EdgeInsets.all(16),
            )),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: const Text('Chat', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800, fontSize: 13)),
            ),
          ),
        ]),
      ),
    );
  }
}

class _FaqItem extends StatefulWidget {
  final FaqModel faq;
  final int number;
  const _FaqItem({required this.faq, required this.number});
  @override
  State<_FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<_FaqItem> with SingleTickerProviderStateMixin {
  bool _expanded = false;
  late final AnimationController _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 280));
  late final Animation<double> _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  void _toggle() {
    setState(() { _expanded = !_expanded; _expanded ? _ctrl.forward() : _ctrl.reverse(); });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [AppColors.softShadow],
          border: Border.all(color: _expanded ? AppColors.primary.withValues(alpha: 0.35) : Colors.transparent, width: 1.5),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                width: 30, height: 30,
                decoration: BoxDecoration(
                  gradient: _expanded ? AppColors.primaryGradient : const LinearGradient(colors: [AppColors.primarySurface, AppColors.primarySurface]),
                  shape: BoxShape.circle,
                ),
                child: Center(child: Text('${widget.number}', style: TextStyle(color: _expanded ? Colors.white : AppColors.primary, fontWeight: FontWeight.w800, fontSize: 12))),
              ),
              const SizedBox(width: 12),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(widget.faq.question, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: _expanded ? AppColors.primary : AppColors.textDark, height: 1.4)),
              )),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(top: 3),
                child: AnimatedRotation(
                  turns: _expanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 280),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(color: _expanded ? AppColors.primary : AppColors.background, borderRadius: BorderRadius.circular(7)),
                    child: Icon(Icons.keyboard_arrow_down_rounded, color: _expanded ? Colors.white : AppColors.textMuted, size: 17),
                  ),
                ),
              ),
            ]),
          ),
          SizeTransition(
            sizeFactor: _anim,
            child: Column(children: [
              const Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Divider(color: AppColors.divider, height: 1)),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const SizedBox(width: 42),
                  Expanded(child: Text(widget.faq.answer, style: const TextStyle(color: AppColors.textBody, fontSize: 13, height: 1.72))),
                ]),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}
