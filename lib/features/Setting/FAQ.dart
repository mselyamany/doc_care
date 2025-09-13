import 'package:flutter/material.dart';

class FAQPage extends StatefulWidget {
  const FAQPage({super.key});

  @override
  State<FAQPage> createState() => _FAQPageState();
}

class _FAQPageState extends State<FAQPage> {
  late final List<FaqItem> _items = [
    FaqItem(
      q: "What should I expect during a doctor's appointment?",
      a: "During a doctor's appointment, you can expect to discuss your medical history, current symptoms or concerns, and any medications or treatments you are taking. The doctor will likely perform a physical exam and may order additional tests or procedures if necessary.",
      expanded: true,
    ),
    FaqItem(
      q: "What should I bring to my doctor's appointment?",
      a: "Bring an ID, insurance card, current medications list, previous reports, and your questions.",
    ),
    FaqItem(
      q: "What if I need to cancel or reschedule my appointment?",
      a: "Contact the clinic as early as possible. Many clinics require 24 hours notice.",
    ),
    FaqItem(
      q: "How do I make an appointment with a doctor?",
      a: "Use the app to search doctors by specialty, pick a slot, and confirm.",
    ),
    FaqItem(
      q: "How early should I arrive for my doctor's appointment?",
      a: "Arrive 10–15 minutes early to complete any paperwork.",
    ),
    FaqItem(
      q: "How long will my doctor's appointment take?",
      a: "Most visits take 15–30 minutes depending on your needs.",
    ),
    FaqItem(
      q: "How much will my doctor's appointment cost?",
      a: "Costs vary by provider and insurance. Check coverage or call the clinic.",
    ),
    FaqItem(
      q: "What should I look for in a good doctor?",
      a: "Experience in your condition, clear communication, good reviews, and convenient location.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('FAQ'),
        actions: [
          _RoundedSquareIconButton(
            icon: Icons.search,
            onTap: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemBuilder: (context, index) {
          final item = _items[index];
          return _FaqTile(
            item: item,
            onToggle: () => setState(() => item.expanded = !item.expanded),
          );
        },
        separatorBuilder: (_, __) => Divider(
          height: 1,
          thickness: 0.5,
          indent: 16,
          endIndent: 0,
          color: Theme.of(context).dividerColor,
        ),
        itemCount: _items.length,
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  const _FaqTile({required this.item, required this.onToggle});

  final FaqItem item;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        dividerColor: Colors.transparent,
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16),
        childrenPadding: const EdgeInsets.only(left: 16, right: 16, bottom: 12),
        title: Text(
          item.q,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        trailing: Icon(
          item.expanded ? Icons.expand_less : Icons.expand_more,
          color: Colors.black87,
        ),
        initiallyExpanded: item.expanded,
        onExpansionChanged: (_) => onToggle(),
        maintainState: true,
        children: [
          Text(
            item.a,
            style: const TextStyle(
              fontSize: 13.5,
              height: 1.35,
              color: Color(0xFF6B6B6B),
            ),
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

class _RoundedSquareIconButton extends StatelessWidget {
  const _RoundedSquareIconButton({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 34,
          height: 34,
          margin: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E5EA)),
            color: Colors.white,
          ),
          child: Icon(icon, size: 18, color: Colors.black),
        ),
      ),
    );
  }
}

class FaqItem {
  FaqItem({required this.q, required this.a, this.expanded = false});
  final String q;
  final String a;
  bool expanded;
}
