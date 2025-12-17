/// Écran d'historique
library;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/constants.dart';
import '../../core/utils/helpers.dart';
import '../../shared/widgets/custom_app_bar.dart';
import '../../shared/models/scan_result.dart';
import 'history_service.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen>
    with SingleTickerProviderStateMixin {
  final HistoryService _historyService = HistoryService();
  late TabController _tabController;
  List<ScanResult> _history = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadHistory();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadHistory() async {
    setState(() => _isLoading = true);
    final data = await _historyService.getHistory();
    if (mounted) {
      setState(() {
        _history = data;
        _isLoading = false;
      });
    }
  }

  Future<void> _deleteItem(String id) async {
    await _historyService.deleteItem(id);
    _loadHistory();
  }

  Future<void> _clearAll() async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await DialogHelper.showConfirmDialog(
      context,
      title: l10n.clearHistory,
      message: l10n.confirmClearHistory,
      confirmText: l10n.delete,
    );

    if (confirm) {
      await _historyService.clearHistory();
      _loadHistory();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CustomAppBar(
        title: l10n.history,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.white),
            onPressed: _history.isEmpty ? null : _clearAll,
            tooltip: l10n.clearHistory,
          ),
        ],
      ),
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            labelColor: AppColors.primaryColor,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppColors.primaryColor,
            tabs: [
              const Tab(icon: Icon(Icons.list), text: "Tout"),
              const Tab(icon: Icon(Icons.picture_as_pdf), text: "PDF"),
              Tab(icon: const Icon(Icons.translate), text: l10n.translate_),
            ],
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : TabBarView(
                    controller: _tabController,
                    children: [
                      _buildList(_history),
                      _buildList(
                        _history.where((e) => e.type == ScanType.pdf).toList(),
                      ),
                      _buildList(
                        _history
                            .where((e) => e.type == ScanType.translation)
                            .toList(),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(List<ScanResult> items) {
    final l10n = AppLocalizations.of(context)!;

    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Opacity(
              opacity: 0.5,
              child: Icon(Icons.history, size: 64, color: Colors.grey[400]),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.noHistory,
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSizes.paddingSmall),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Dismissible(
          key: Key(item.id),
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          direction: DismissDirection.endToStart,
          onDismissed: (_) => _deleteItem(item.id),
          child: Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: _buildIcon(item.type),
              title: Text(
                item.type == ScanType.translation
                    ? "${item.sourceLanguage} → ${item.targetLanguage}"
                    : item.content,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (item.translatedContent != null)
                    Text(
                      item.translatedContent!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  const SizedBox(height: 4),
                  Text(
                    FormatHelper.formatDateTime(item.timestamp),
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
              trailing: item.type == ScanType.translation
                  ? IconButton(
                      icon: const Icon(Icons.copy, size: 20),
                      onPressed: () {
                        Clipboard.setData(
                          ClipboardData(text: item.translatedContent ?? ""),
                        );
                        DialogHelper.showSuccess(context, l10n.copied);
                      },
                    )
                  : null,
              onTap: () => _showDetails(item),
            ),
          ),
        );
      },
    );
  }

  Widget _buildIcon(ScanType type) {
    switch (type) {
      case ScanType.pdf:
        return const CircleAvatar(
          backgroundColor: Color(0xFFE3F2FD),
          child: Icon(Icons.picture_as_pdf, color: AppColors.info),
        );
      case ScanType.translation:
        return const CircleAvatar(
          backgroundColor: Color(0xFFFFF3E0),
          child: Icon(Icons.translate, color: AppColors.warning),
        );
    }
  }

  void _showDetails(ScanResult item) {
    // Implémentation simple d'un dialogue de détails
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(item.type == ScanType.pdf ? "PDF" : "Traduction"),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Contenu:",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
              SelectableText(item.content),
              if (item.translatedContent != null) ...[
                const SizedBox(height: 16),
                Text(
                  "Traduction:",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
                SelectableText(item.translatedContent!),
              ],
              const SizedBox(height: 16),
              Text(
                "Date: ${FormatHelper.formatDateTime(item.timestamp)}",
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context)!.close),
          ),
        ],
      ),
    );
  }
}
