import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../core/models.dart';

const kGradient = LinearGradient(
  colors: [kPrimary, kPurple],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const kShadow = [
  BoxShadow(color: Color(0x1A331D71), blurRadius: 18, offset: Offset(0, 8)),
];

const kWarnBg = Color(0xFFFFF6DD);
const kPinkBg = Color(0xFFFFEAF4);
const kGreenBg = Color(0xFFDDF5E6);

void showMsg(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(text),
      behavior: SnackBarBehavior.floating,
      backgroundColor: kDark,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ));
}

class GradientPage extends StatelessWidget {
  const GradientPage({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [kBg0, kBg1],
          stops: [0.0, 0.4],
        ),
      ),
      child: child,
    );
  }
}

class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 46,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(size / 3);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: radius,
        boxShadow: kShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: SizedBox(
            width: size,
            height: size,
            child: Icon(icon, color: kInk),
          ),
        ),
      ),
    );
  }
}

/// Screen with a title, scrolling body and optional bottom button.
class PageScaffold extends StatelessWidget {
  const PageScaffold({
    super.key,
    required this.title,
    required this.children,
    this.bottom,
    this.showBack = true,
    this.actions,
  });

  final String title;
  final List<Widget> children;
  final Widget? bottom;
  final bool showBack;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientPage(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
                child: Row(
                  children: [
                    if (showBack) ...[
                      RoundIconButton(
                        icon: Icons.arrow_back_rounded,
                        onTap: () => Navigator.of(context).maybePop(),
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: kInk,
                            letterSpacing: -0.3),
                      ),
                    ),
                    ...?actions,
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                  children: children,
                ),
              ),
              if (bottom != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                  child: bottom,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
    this.margin = const EdgeInsets.only(bottom: 12),
    this.color = Colors.white,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final EdgeInsets margin;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: kShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

class BigButton extends StatelessWidget {
  const BigButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.outlined = false,
    this.danger = false,
  });

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool outlined;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final accent = danger ? kDanger : kPrimary;
    final shape = BorderRadius.circular(18);
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon,
              size: 20,
              color: outlined ? accent : (enabled ? Colors.white : kMuted)),
          const SizedBox(width: 8),
        ],
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: outlined ? accent : (enabled ? Colors.white : kMuted),
          ),
        ),
      ],
    );

    if (outlined) {
      return SizedBox(
        width: double.infinity,
        height: 56,
        child: OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: accent,
            side: BorderSide(color: enabled ? accent : kBorder, width: 1.5),
            shape: RoundedRectangleBorder(borderRadius: shape),
          ),
          child: content,
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: enabled ? kGradient : null,
          color: enabled ? null : kBorder,
          borderRadius: shape,
          boxShadow: enabled ? kShadow : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: shape,
            onTap: onTap,
            child: Center(child: content),
          ),
        ),
      ),
    );
  }
}

class Pill extends StatelessWidget {
  const Pill(this.text, {super.key, this.kind = PillKind.purple});

  final String text;
  final PillKind kind;

  @override
  Widget build(BuildContext context) {
    Color bg, fg;
    switch (kind) {
      case PillKind.green:
        bg = kGreenBg;
        fg = const Color(0xFF1E7A43);
        break;
      case PillKind.amber:
        bg = const Color(0xFFFFEFD0);
        fg = const Color(0xFF9A5B00);
        break;
      case PillKind.pink:
        bg = kPinkBg;
        fg = kDanger;
        break;
      case PillKind.purple:
        bg = kSoft;
        fg = kPrimary;
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(text,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: fg)),
    );
  }
}

PillKind urgencyKind(Urgency u) {
  if (u == Urgency.urgent) return PillKind.pink;
  if (u == Urgency.high) return PillKind.amber;
  return PillKind.green;
}

String urgencyText(Urgency u) {
  if (u == Urgency.urgent) return 'Urgent';
  if (u == Urgency.high) return 'High';
  return 'Normal';
}

class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.action, this.onAction});

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 12, 0, 10),
      child: Row(
        children: [
          Expanded(
            child: Text(title,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w800, color: kInk)),
          ),
          if (action != null)
            GestureDetector(
              onTap: onAction,
              child: Text(action!,
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w700, color: kPrimary)),
            ),
        ],
      ),
    );
  }
}

class IconBox extends StatelessWidget {
  const IconBox(this.icon, {super.key, this.size = 48, this.color = kSoft});

  final IconData icon;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
          color: color, borderRadius: BorderRadius.circular(size / 3)),
      child: Icon(icon, size: size * 0.5, color: kPrimary),
    );
  }
}

class Avatar extends StatelessWidget {
  const Avatar(this.name, {super.key, this.size = 44});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(shape: BoxShape.circle, gradient: kGradient),
      child: Text(initialsOf(name),
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: size * 0.36)),
    );
  }
}

class ProgressLine extends StatelessWidget {
  const ProgressLine(this.value, {super.key});

  final double value;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: LinearProgressIndicator(
        value: value,
        minHeight: 8,
        backgroundColor: kSoft,
        valueColor: AlwaysStoppedAnimation<Color>(
            value >= 1 ? const Color(0xFF1E7A43) : kPrimary),
      ),
    );
  }
}

class StatTile extends StatelessWidget {
  const StatTile(this.value, this.label, {super.key, this.color = kPrimary});

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: kShadow,
        ),
        child: Column(
          children: [
            Text(value,
                style: TextStyle(
                    fontSize: 24, fontWeight: FontWeight.w800, color: color)),
            const SizedBox(height: 2),
            Text(label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: kMuted)),
          ],
        ),
      ),
    );
  }
}

/// Single-choice chips. Set scroll to true for one horizontal row.
class ChipRow extends StatelessWidget {
  const ChipRow({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.scroll = false,
  });

  final List<String> options;
  final String selected;
  final ValueChanged<String> onChanged;
  final bool scroll;

  Widget _chip(String o) {
    final on = o == selected;
    return GestureDetector(
      onTap: () => onChanged(o),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: on ? kPrimary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: on ? kPrimary : kBorder),
        ),
        child: Text(o,
            style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: on ? Colors.white : kInk)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (scroll) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final o in options)
              Padding(padding: const EdgeInsets.only(right: 8), child: _chip(o)),
          ],
        ),
      );
    }
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [for (final o in options) _chip(o)],
    );
  }
}

class QtyStepper extends StatelessWidget {
  const QtyStepper({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 1,
  });

  final int value;
  final ValueChanged<int> onChanged;
  final int min;

  Widget _btn(IconData icon, VoidCallback? onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration:
            BoxDecoration(color: kSoft, borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: onTap == null ? kMuted : kPrimary),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _btn(Icons.remove_rounded, value > min ? () => onChanged(value - 1) : null),
          Text('$value',
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.w800, color: kInk)),
          _btn(Icons.add_rounded, () => onChanged(value + 1)),
        ],
      ),
    );
  }
}

/// "Step 1 of 3" progress bar used in sign-up.
class StepBar extends StatelessWidget {
  const StepBar({super.key, required this.current, this.total = 3});

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Step $current of $total',
              style: const TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w700, color: kMuted)),
          const SizedBox(height: 8),
          Row(
            children: [
              for (var i = 1; i <= total; i++)
                Expanded(
                  child: Container(
                    height: 6,
                    margin: EdgeInsets.only(right: i < total ? 6 : 0),
                    decoration: BoxDecoration(
                      color: i <= current ? kPrimary : kSoft,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

InputDecoration fieldDecoration(String label, {IconData? icon, String? hint}) {
  return InputDecoration(
    labelText: label.isEmpty ? null : label,
    hintText: hint,
    prefixIcon: icon == null ? null : Icon(icon, color: kPurple),
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: kBorder),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: kBorder),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: kPrimary, width: 1.6),
    ),
  );
}

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Text(text,
          style: const TextStyle(
              fontSize: 14, fontWeight: FontWeight.w800, color: kInk)),
    );
  }
}

class EmptyNote extends StatelessWidget {
  const EmptyNote(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Text(text, style: const TextStyle(color: kMuted)),
    );
  }
}

/// Card for a request or donation in a list.
class ListingCard extends StatelessWidget {
  const ListingCard(this.item, {super.key, this.onTap});

  final Listing item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isReq = item.kind == ListingKind.request;
    final urgent = item.urgency == Urgency.urgent;
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          IconBox(item.icon,
              size: 56, color: urgent ? kPinkBg : kSoft),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w800, color: kInk)),
                const SizedBox(height: 3),
                Text('${item.owner} • ${item.distance}',
                    style: const TextStyle(fontSize: 12.5, color: kMuted)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    if (isReq && item.urgency != Urgency.normal)
                      Pill(urgencyText(item.urgency),
                          kind: urgencyKind(item.urgency)),
                    Pill(item.purpose),
                    if (!isReq) Pill(item.condition, kind: PillKind.green),
                  ],
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: kMuted),
        ],
      ),
    );
  }
}

/// Compact row for "My donations".
class ItemRow extends StatelessWidget {
  const ItemRow(this.entry, {super.key, this.onTap});

  final MyEntry entry;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          IconBox(entry.icon, size: 48),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.title,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w800, color: kInk)),
                const SizedBox(height: 2),
                Text(entry.subtitle,
                    style: const TextStyle(fontSize: 12.5, color: kMuted)),
              ],
            ),
          ),
          Pill(entry.badge, kind: entry.kind),
        ],
      ),
    );
  }
}

/// Full card with progress bar, for "My requests".
class EntryCard extends StatelessWidget {
  const EntryCard(this.entry, {super.key, this.onTap});

  final MyEntry entry;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(entry.title,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w800, color: kInk)),
                    const SizedBox(height: 2),
                    Text(entry.subtitle,
                        style: const TextStyle(fontSize: 12.5, color: kMuted)),
                  ],
                ),
              ),
              Pill(entry.badge, kind: entry.kind),
            ],
          ),
          const SizedBox(height: 14),
          ProgressLine(entry.progress),
          const SizedBox(height: 8),
          Text(entry.status,
              style: const TextStyle(fontSize: 12.5, color: kInk)),
        ],
      ),
    );
  }
}
