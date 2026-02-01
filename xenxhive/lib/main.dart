import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';

void main() => runApp(const XenchiveApp());

class XenchiveApp extends StatelessWidget {
  const XenchiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    final p = _Palette();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'XENCHIVE',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: p.bgTop,
        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
        colorScheme: ColorScheme.fromSeed(seedColor: p.cyan),
      ),
      home: const Dashboard(),
    );
  }
}

/* ------------------------------ DASHBOARD ------------------------------ */

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final p = _Palette();

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [p.bgTop, p.bgBottom],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _SideBar(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 26),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _Header(),
                      const SizedBox(height: 18),
                      const _HeroStatsRow(),
                      const SizedBox(height: 18),
                      const _InsightsRow(),
                      const SizedBox(height: 18),
                      const _TimelineAndActionsRow(),
                      const SizedBox(height: 8),
                      Text(
                        "XENCHIVE — Because every achievement deserves proof.",
                        style: GoogleFonts.plusJakartaSans(
                          color: Colors.white24,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ------------------------------ SIDEBAR ------------------------------ */

class _SideBar extends StatelessWidget {
  const _SideBar();

  @override
  Widget build(BuildContext context) {
    final p = _Palette();
    Widget item(IconData icon, {bool active = false}) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            decoration: BoxDecoration(
              color: active ? p.card.withOpacity(.55) : p.card.withOpacity(.28),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(.06)),
              boxShadow: [p.glowSmall],
            ),
            height: 54,
            width: 54,
            child:
                Icon(icon, color: active ? p.cyan : Colors.white60, size: 24),
          ),
        );

    return Container(
      width: 92,
      margin: const EdgeInsets.fromLTRB(18, 18, 8, 18),
      decoration: BoxDecoration(
        color: p.card.withOpacity(.35),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Colors.white.withOpacity(.06)),
        boxShadow: [p.shadow],
      ),
      child: Column(
        children: [
          const SizedBox(height: 14),
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [p.cyan, p.violet],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
              ),
              boxShadow: [p.glowSmall],
            ),
            child: const Center(
              child: Icon(Icons.hub_rounded, color: Colors.black, size: 26),
            ),
          ),
          const SizedBox(height: 20),
          item(Icons.space_dashboard_rounded, active: true),
          item(Icons.analytics_outlined),
          item(Icons.task_alt_rounded),
          item(Icons.verified_user_outlined),
          item(Icons.settings_outlined),
          const Spacer(),
        ],
      ),
    );
  }
}

/* ------------------------------ HEADER ------------------------------ */

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final p = _Palette();

    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome back, Abdul 👋",
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: .2,
                )),
            const SizedBox(height: 2),
            Text("Here’s your verified journey at a glance.",
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white60,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                )),
          ],
        ),
        const Spacer(),
        Expanded(
          child: Container(
            height: 46,
            margin: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              color: p.card.withOpacity(.45),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withOpacity(.06)),
            ),
            child: const TextField(
              cursorColor: Colors.white,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: Colors.white70),
                hintText: "Search…",
                hintStyle: TextStyle(color: Colors.white60),
                border: InputBorder.none,
              ),
            ),
          ),
        ),
        _chipIcon(Icons.notifications_none_rounded),
        const SizedBox(width: 10),
        _avatarChip("A", "Abdul"),
      ],
    );
  }

  Widget _chipIcon(IconData icon) {
    final p = _Palette();
    return Container(
      height: 44,
      width: 44,
      decoration: BoxDecoration(
        color: p.card.withOpacity(.45),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(.06)),
      ),
      child: Icon(icon, color: Colors.white70),
    );
  }

  Widget _avatarChip(String initial, String name) {
    final p = _Palette();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: p.card.withOpacity(.45),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.white.withOpacity(.06)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: p.cyan,
            child: Text(initial,
                style: const TextStyle(
                    color: Colors.black, fontWeight: FontWeight.w800)),
          ),
          const SizedBox(width: 8),
          Text(name,
              style: GoogleFonts.plusJakartaSans(
                  color: Colors.white70, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

/* ------------------------------ HERO STATS ------------------------------ */

class _HeroStatsRow extends StatelessWidget {
  const _HeroStatsRow();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (c, cons) {
      final narrow = cons.maxWidth < 1100;
      final children = const [
        _KpiCard(
          icon: Icons.verified_rounded,
          title: "Verified Records",
          value: "24",
          hint: "+6 this month",
        ),
        _KpiCard(
          icon: Icons.pending_actions_rounded,
          title: "Pending Approvals",
          value: "3",
          hint: "avg 2 days SLA",
        ),
        _KpiCard(
          icon: Icons.stacked_bar_chart_rounded,
          title: "Profile Completion",
          value: "87%",
          hint: "keep going!",
        ),
      ];

      if (narrow) {
        return Column(
          children: [
            Row(children: [
              Expanded(child: children[0]),
              const SizedBox(width: 14),
              Expanded(child: children[1])
            ]),
            const SizedBox(height: 14),
            Row(children: [Expanded(child: children[2])]),
          ],
        );
      }
      return Row(
        children: [
          Expanded(child: children[0]),
          const SizedBox(width: 14),
          Expanded(child: children[1]),
          const SizedBox(width: 14),
          Expanded(child: children[2]),
        ],
      );
    });
  }
}

class _KpiCard extends StatelessWidget {
  final IconData icon;
  final String title, value, hint;

  const _KpiCard(
      {required this.icon,
      required this.title,
      required this.value,
      required this.hint});

  @override
  Widget build(BuildContext context) {
    final p = _Palette();
    return _Glass(
      padding: const EdgeInsets.all(18),
      child: SizedBox(
        height: 160,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _BadgeIcon(icon: icon),
            const SizedBox(height: 12),
            Text(title,
                style: GoogleFonts.plusJakartaSans(
                    color: Colors.white70,
                    fontWeight: FontWeight.w700,
                    fontSize: 13)),
            const SizedBox(height: 6),
            TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 700),
              tween: Tween(begin: 0, end: 1),
              builder: (_, v, __) => Opacity(
                opacity: v,
                child: Text(value,
                    style: GoogleFonts.plusJakartaSans(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800)),
              ),
            ),
            const Spacer(),
            Text(hint,
                style: GoogleFonts.plusJakartaSans(
                    color: p.cyan, fontWeight: FontWeight.w800, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}

/* ------------------------------ INSIGHTS ------------------------------ */

class _InsightsRow extends StatelessWidget {
  const _InsightsRow();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (c, cons) {
      final narrow = cons.maxWidth < 1100;

      // Left: bar chart
      final left = _Glass(
        padding: const EdgeInsets.all(18),
        child: SizedBox(
          height: 300,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _BadgeIcon(icon: Icons.bar_chart_rounded),
              const SizedBox(height: 10),
              Text("Participation Spectrum",
                  style: GoogleFonts.plusJakartaSans(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 16)),
              const SizedBox(height: 6),
              const Expanded(child: _BarChart()),
            ],
          ),
        ),
      );

      // Right: donut chart (taller to fit legend comfortably)
      final right = _Glass(
        padding: const EdgeInsets.all(18),
        child: SizedBox(
          height: 340,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _BadgeIcon(icon: Icons.donut_large_rounded),
              const SizedBox(height: 10),
              Text("Skill Composition",
                  style: GoogleFonts.plusJakartaSans(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 16)),
              const SizedBox(height: 6),
              const Expanded(
                  child: _DonutChart()), // this now sizes itself safely
            ],
          ),
        ),
      );

      if (narrow) {
        return Column(
          children: [
            Row(children: [Expanded(child: left)]),
            const SizedBox(height: 14),
            Row(children: [Expanded(child: right)]),
          ],
        );
      }
      return Row(
        children: [
          Expanded(child: left),
          const SizedBox(width: 14),
          Expanded(child: right),
        ],
      );
    });
  }
}

class _BarChart extends StatelessWidget {
  const _BarChart();

  @override
  Widget build(BuildContext context) {
    final p = _Palette();
    final items = [
      ('Academics', 8.0),
      ('Co-Curricular', 6.0),
      ('Research', 3.0),
      ('Community', 2.0),
      ('Internship', 1.0),
    ];
    return BarChart(
      BarChartData(
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (v, m) => Text("${v.toInt()}",
                  style: const TextStyle(color: Colors.white54, fontSize: 11)),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (v, m) => Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(items[v.toInt()].$1,
                    style:
                        const TextStyle(color: Colors.white70, fontSize: 11)),
              ),
            ),
          ),
        ),
        barGroups: [
          for (int i = 0; i < items.length; i++)
            BarChartGroupData(x: i, barRods: [
              BarChartRodData(
                toY: items[i].$2,
                width: 22,
                borderRadius: BorderRadius.circular(10),
                gradient: LinearGradient(
                  colors: [p.cyan, p.pink],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              )
            ])
        ],
      ),
    );
  }
}

/* --- Donut chart: sized to card; legend fixed; no overflow --- */
class _DonutChart extends StatelessWidget {
  const _DonutChart();

  @override
  Widget build(BuildContext context) {
    final p = _Palette();

    return LayoutBuilder(
      builder: (context, constraints) {
        // Give the legend a bit more room and keep a tiny safety margin
        const legendHeight = 72.0; // was 56
        const safety = 8.0;
        final chartHeight =
            (constraints.maxHeight - legendHeight - safety).clamp(120.0, 600.0);

        // Radius auto-scales to available height (prevents tiny overflows)
        final radius =
            (chartHeight / 2 - 36).clamp(44.0, 90.0); // dynamic radius
        const centerRadius = 54.0;

        List<PieChartSectionData> sections = [
          PieChartSectionData(
            value: 40,
            title: '40%',
            color: p.cyan,
            radius: radius,
            titleStyle: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.w800, fontSize: 12),
            borderSide:
                BorderSide(color: Colors.black.withOpacity(.08), width: 2),
            titlePositionPercentageOffset: .6,
          ),
          PieChartSectionData(
            value: 30,
            title: '30%',
            color: p.pink,
            radius: radius,
            titleStyle: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.w800, fontSize: 12),
            borderSide:
                BorderSide(color: Colors.black.withOpacity(.08), width: 2),
            titlePositionPercentageOffset: .6,
          ),
          PieChartSectionData(
            value: 15,
            title: '15%',
            color: p.violet,
            radius: radius,
            titleStyle: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.w800, fontSize: 12),
            borderSide:
                BorderSide(color: Colors.black.withOpacity(.08), width: 2),
            titlePositionPercentageOffset: .6,
          ),
          PieChartSectionData(
            value: 10,
            title: '10%',
            color: Colors.orangeAccent,
            radius: radius,
            titleStyle: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.w800, fontSize: 12),
            borderSide:
                BorderSide(color: Colors.black.withOpacity(.08), width: 2),
            titlePositionPercentageOffset: .6,
          ),
          PieChartSectionData(
            value: 5,
            title: '5%',
            color: Colors.tealAccent,
            radius: radius,
            titleStyle: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.w800, fontSize: 12),
            borderSide:
                BorderSide(color: Colors.black.withOpacity(.08), width: 2),
            titlePositionPercentageOffset: .6,
          ),
        ];

        return Column(
          children: [
            SizedBox(
              height: chartHeight,
              width: double.infinity,
              child: PieChart(
                PieChartData(
                  startDegreeOffset: -90,
                  sections: sections,
                  sectionsSpace: 3,
                  centerSpaceRadius: centerRadius,
                  centerSpaceColor: Colors.black12,
                  borderData: FlBorderData(show: false),
                  pieTouchData: PieTouchData(enabled: false),
                ),
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: legendHeight,
              child: Center(
                child: Wrap(
                  spacing: 12,
                  runSpacing: 6, // a little vertical breathing room
                  alignment: WrapAlignment.center,
                  children: const [
                    _LegendDot('Academic'),
                    _LegendDot('Co-Curricular'),
                    _LegendDot('Research'),
                    _LegendDot('Community'),
                    _LegendDot('Internship'),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/* ------------------------------ TIMELINE & ACTIONS ------------------------------ */

class _TimelineAndActionsRow extends StatelessWidget {
  const _TimelineAndActionsRow();

  @override
  Widget build(BuildContext context) {
    final actions = _Glass(
      padding: const EdgeInsets.all(18),
      child: Center(
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: 16,
          runSpacing: 12,
          children: const [
            _ActionButton(icon: Icons.add_rounded, label: "Add Activity"),
            _ActionButton(
                icon: Icons.file_download_outlined, label: "Export Report"),
            _ActionButton(icon: Icons.share_rounded, label: "Share Portfolio"),
          ],
        ),
      ),
    );

    final timeline = _Glass(
      padding: const EdgeInsets.all(18),
      child: SizedBox(
        height: 320,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _BadgeIcon(icon: Icons.timeline_rounded),
            const SizedBox(height: 10),
            Text("Latest verified activities",
                style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 16)),
            const SizedBox(height: 6),
            const Expanded(child: _ActivityFeed()),
          ],
        ),
      ),
    );

    return LayoutBuilder(builder: (c, cons) {
      final narrow = cons.maxWidth < 1100;
      if (narrow) {
        return Column(
          children: [
            Row(children: [Expanded(child: timeline)]),
            const SizedBox(height: 14),
            Row(children: [Expanded(child: actions)]),
          ],
        );
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 2, child: timeline),
          const SizedBox(width: 14),
          Expanded(child: actions),
        ],
      );
    });
  }
}

class _ActivityFeed extends StatelessWidget {
  const _ActivityFeed();

  @override
  Widget build(BuildContext context) {
    final items = const [
      _ActivityRow(
        icon: Icons.emoji_events_rounded,
        title: "Smart India Hackathon — Winner",
        meta: "+100 pts • Apr 2025",
        status: _Status.verified,
      ),
      _ActivityRow(
        icon: Icons.description_rounded,
        title: "Research Paper (IJERT) — Published",
        meta: "Verified • Mar 2025",
        status: _Status.verified,
      ),
      _ActivityRow(
        icon: Icons.school_rounded,
        title: "NPTEL Course — In Progress",
        meta: "Awaiting Faculty Approval",
        status: _Status.pending,
      ),
      _ActivityRow(
        icon: Icons.mic_none_rounded,
        title: "MAD Club Workshop — Speaker",
        meta: "Internal Event • Attested",
        status: _Status.attested,
      ),
    ];
    return ListView.separated(
      itemBuilder: (_, i) => items[i],
      separatorBuilder: (_, __) => Divider(height: 18, color: Colors.white12),
      itemCount: items.length,
    );
  }
}

enum _Status { verified, pending, attested }

class _ActivityRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String meta;
  final _Status status;
  const _ActivityRow(
      {required this.icon,
      required this.title,
      required this.meta,
      required this.status});

  @override
  Widget build(BuildContext context) {
    final p = _Palette();
    Color badgeColor;
    String label;
    switch (status) {
      case _Status.verified:
        badgeColor = p.cyan;
        label = "Verified";
        break;
      case _Status.pending:
        badgeColor = Colors.amberAccent;
        label = "Pending";
        break;
      case _Status.attested:
        badgeColor = p.violet;
        label = "Attested";
        break;
    }

    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: badgeColor.withOpacity(.18),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: badgeColor),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: GoogleFonts.plusJakartaSans(
                      color: Colors.white, fontWeight: FontWeight.w700)),
              const SizedBox(height: 2),
              Text(meta,
                  style: GoogleFonts.plusJakartaSans(
                      color: Colors.white60,
                      fontWeight: FontWeight.w600,
                      fontSize: 12)),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: badgeColor.withOpacity(.15),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(label,
              style: GoogleFonts.plusJakartaSans(
                  color: badgeColor,
                  fontWeight: FontWeight.w800,
                  fontSize: 12)),
        )
      ],
    );
  }
}

/* ------------------------------ PRIMITIVES ------------------------------ */

class _Glass extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  const _Glass({required this.child, this.padding = EdgeInsets.zero});

  @override
  Widget build(BuildContext context) {
    final p = _Palette();
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: p.card.withOpacity(.45),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Colors.white.withOpacity(.06)),
        boxShadow: [p.shadow],
      ),
      padding: padding,
      child: child,
    );
  }
}

class _BadgeIcon extends StatelessWidget {
  final IconData icon;
  const _BadgeIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    final p = _Palette();
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: p.cyan.withOpacity(.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: p.cyan),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final p = _Palette();
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(999),
      child: Ink(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [p.cyan.withOpacity(.22), p.violet.withOpacity(.22)],
          ),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: Colors.white.withOpacity(.08)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: p.cyan),
            const SizedBox(width: 8),
            Text(label,
                style: GoogleFonts.plusJakartaSans(
                    color: Colors.white, fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }
}

/* ------------------------------ LEGEND DOT ------------------------------ */

class _LegendDot extends StatelessWidget {
  final String text;
  final Color? color;
  const _LegendDot(this.text, {this.color});

  @override
  Widget build(BuildContext context) {
    final p = _Palette();
    final map = {
      'Academic': p.cyan,
      'Co-Curricular': p.pink,
      'Research': p.violet,
      'Community': Colors.orangeAccent,
      'Internship': Colors.tealAccent,
    };
    final c = color ?? map[text] ?? Colors.white;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
                color: c, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}

/* ------------------------------ THEME ------------------------------ */

class _Palette {
  final Color bgTop = const Color(0xFF0E0B2B);
  final Color bgBottom = const Color(0xFF16123A);
  final Color card = const Color(0xFF1A163B);
  final Color cyan = const Color(0xFF00E0FF);
  final Color pink = const Color(0xFFFF7AD9);
  final Color violet = const Color(0xFF8E7CFF);

  BoxShadow get shadow => BoxShadow(
      color: Colors.black.withOpacity(.3),
      blurRadius: 28,
      offset: const Offset(0, 10));
  BoxShadow get glowSmall => BoxShadow(
      color: cyan.withOpacity(.35), blurRadius: 16, offset: const Offset(0, 6));
}
