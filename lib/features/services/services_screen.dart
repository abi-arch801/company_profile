import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../data/dummy/dummy_services.dart';
import '../../data/models/service_model.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(slivers: [
        _appBar(),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _workflowCard(),
            const SizedBox(height: 24),
            const Text('Detail Layanan', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20, color: AppColors.textDark, letterSpacing: -0.3)),
            const SizedBox(height: 14),
            ...dummyServices.asMap().entries.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _ServiceCard(service: e.value, number: e.key + 1),
            )),
            const SizedBox(height: 8),
            _ctaCard(context),
            const SizedBox(height: 16),
          ]),
        )),
      ]),
    );
  }

  SliverAppBar _appBar() {
    return SliverAppBar(
      expandedHeight: 175,
      pinned: true,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      flexibleSpace: LayoutBuilder(
  builder: (context, constraints) {
    final top = MediaQuery.of(context).padding.top;
    final collapsedHeight = kToolbarHeight + top;
    final expandedHeight = 180 + top;

    final t = ((constraints.maxHeight - collapsedHeight) /
            (expandedHeight - collapsedHeight))
        .clamp(0.0, 1.0);

    final leftPadding = 50 - (34 * t); 
    // expanded: 16
    // collapsed: 50

    return FlexibleSpaceBar(
      titlePadding: EdgeInsets.fromLTRB(leftPadding, 0, 16, 14),
      title: const Text(
        'Layanan Kami',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: 17,
        ),
      ),
      background: Container(
        decoration: const BoxDecoration(gradient: AppColors.heroGradient),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 56, 20, 54),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Text(
                'End-to-end solusi IPAL profesional',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
              const SizedBox(height: 6),
              Row(
                children: dummyServices.take(5).map((s) => Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(s.icon, color: Colors.white, size: 15),
                )).toList(),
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

  Widget _workflowCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [AppColors.elevatedShadow],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Row(children: [
          Icon(Icons.route_rounded, color: Colors.white, size: 20),
          SizedBox(width: 10),
          Text('Alur Layanan End-to-End', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
        ]),
        const SizedBox(height: 4),
        Text('Dari konsultasi hingga serah terima, kami dampingi setiap langkah', style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12)),
        const SizedBox(height: 20),
        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: dummyServices.length,
            itemBuilder: (_, i) {
              final s = dummyServices[i];
              final isLast = i == dummyServices.length - 1;
              return Row(mainAxisSize: MainAxisSize.min, children: [
                SizedBox(width: 72, child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 10)]),
                    child: Center(child: Icon(s.icon, color: AppColors.primary, size: 20)),
                  ),
                  const SizedBox(height: 8),
                  Text(s.title, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 9.5, height: 1.3)),
                ])),
                if (!isLast) Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Row(children: [
                    Container(width: 12, height: 1.5, color: Colors.white.withValues(alpha: 0.4)),
                    Icon(Icons.chevron_right_rounded, color: Colors.white.withValues(alpha: 0.5), size: 14),
                  ]),
                ),
              ]);
            },
          ),
        ),
      ]),
    );
  }

  Widget _ctaCard(BuildContext context) {
    return AppCard(
      child: Column(children: [
        Container(padding: const EdgeInsets.all(14), decoration: const BoxDecoration(color: AppColors.primarySurface, shape: BoxShape.circle), child: const Icon(Icons.support_agent_rounded, color: AppColors.primary, size: 32)),
        const SizedBox(height: 14),
        const Text('Butuh Layanan Spesifik?', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: AppColors.textDark)),
        const SizedBox(height: 6),
        const Text('Hubungi tim kami untuk mendiskusikan kebutuhan proyek secara detail.', textAlign: TextAlign.center, style: TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.5)),
        const SizedBox(height: 18),
        AppButton(label: 'Diskusi via WhatsApp', icon: Icons.chat_rounded, style: AppButtonStyle.whatsapp,
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: const Text('Menghubungi tim layanan...'), backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), margin: const EdgeInsets.all(16),
          ))),
      ]),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  final ServiceModel service;
  final int number;
  const _ServiceCard({required this.service, required this.number});
  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> with SingleTickerProviderStateMixin {
  bool _expanded = false;
  late final AnimationController _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
  late final Animation<double> _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  void _toggle() {
    setState(() { _expanded = !_expanded; _expanded ? _ctrl.forward() : _ctrl.reverse(); });
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.service;
    return GestureDetector(
      onTap: _toggle,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [AppColors.softShadow],
          border: Border.all(color: _expanded ? AppColors.primary.withValues(alpha: 0.3) : Colors.transparent, width: 1.5),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Container(
                width: 50, height: 50,
                decoration: BoxDecoration(
                  gradient: _expanded ? AppColors.primaryGradient : const LinearGradient(colors: [AppColors.background, AppColors.background]),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(child: Icon(s.icon, color: _expanded ? Colors.white : AppColors.primary, size: 22)),
              ),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Text(s.title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: AppColors.textDark))),
                  if (s.duration.isNotEmpty) Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: AppColors.accentSurface, borderRadius: BorderRadius.circular(20)),
                    child: Text(s.duration, style: const TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.w700)),
                  ),
                ]),
                const SizedBox(height: 3),
                Text(s.description, style: const TextStyle(fontSize: 12, color: AppColors.textMuted, height: 1.4)),
              ])),
              const SizedBox(width: 10),
              AnimatedRotation(
                turns: _expanded ? 0.5 : 0,
                duration: const Duration(milliseconds: 300),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(color: _expanded ? AppColors.primary : AppColors.background, borderRadius: BorderRadius.circular(8)),
                  child: Icon(Icons.keyboard_arrow_down_rounded, color: _expanded ? Colors.white : AppColors.textMuted, size: 18),
                ),
              ),
            ]),
          ),
          SizeTransition(
            sizeFactor: _anim,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Divider(color: AppColors.divider, height: 1),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                child: Text(s.detail, style: const TextStyle(color: AppColors.textBody, fontSize: 13, height: 1.7)),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 10, 16, 4),
                child: Text('Tahapan:', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textDark, fontSize: 13)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 4),
                child: Column(children: s.steps.asMap().entries.map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(width: 22, height: 22, decoration: const BoxDecoration(color: AppColors.primarySurface, shape: BoxShape.circle), child: Center(child: Text('${e.key + 1}', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800, fontSize: 11)))),
                    const SizedBox(width: 10),
                    Expanded(child: Text(e.value, style: const TextStyle(color: AppColors.textBody, fontSize: 12, height: 1.5))),
                  ]),
                )).toList()),
              ),
              if (s.deliverables.isNotEmpty) ...[
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 6, 16, 4),
                  child: Text('Output & Deliverables:', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textDark, fontSize: 13)),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
                  child: Wrap(spacing: 8, runSpacing: 6, children: s.deliverables.map((d) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(color: AppColors.successSurface, borderRadius: BorderRadius.circular(20)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.check_circle_rounded, size: 12, color: AppColors.success), const SizedBox(width: 5),
                      Text(d, style: const TextStyle(color: AppColors.success, fontSize: 11, fontWeight: FontWeight.w600)),
                    ]),
                  )).toList()),
                ),
              ] else const SizedBox(height: 10),
            ]),
          ),
        ]),
      ),
    );
  }
}
