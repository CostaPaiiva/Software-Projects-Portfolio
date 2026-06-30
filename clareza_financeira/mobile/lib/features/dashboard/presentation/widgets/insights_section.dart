import 'package:flutter/material.dart';
import 'package:clareza_financeira/features/insights/domain/entities/insight.dart';

class InsightsSection extends StatelessWidget {
  final List<Insight> insights;

  const InsightsSection({super.key, required this.insights});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Insights Rápidos', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            if (insights.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24.0),
                child: Center(child: Text('Nenhum insight disponível no momento.')),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: insights.length,
                itemBuilder: (context, index) {
                  return _InsightTile(insight: insights[index]);
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _InsightTile extends StatelessWidget {
  final Insight insight;

  const _InsightTile({required this.insight});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.lightbulb_outline, color: Colors.amber),
      title: Text(insight.title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(insight.message),
      dense: true,
    );
  }
}

