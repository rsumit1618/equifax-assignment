import 'package:flutter/material.dart';
import 'package:equifax_assignment/core/theme/app_colors.dart';

class SearchableDropdownSheet extends StatefulWidget {
  final String title;
  final List<String> items;
  final ValueChanged<String> onSelected;
  final bool showSearch;
  final IconData? itemLeadingIcon;
  final Widget Function(String item)? itemLeadingWidgetBuilder;
  final String? searchHint;

  const SearchableDropdownSheet({
    super.key, required this.title, required this.items, required this.onSelected,
    this.showSearch = true, this.itemLeadingIcon, this.itemLeadingWidgetBuilder, this.searchHint,
  });

  static Future<void> show({
    required BuildContext context, required String title, required List<String> items,
    required ValueChanged<String> onSelected, bool showSearch = true,
    IconData? itemLeadingIcon, Widget Function(String item)? itemLeadingWidgetBuilder, String? searchHint,
  }) {
    return showModalBottomSheet(
      context: context, isScrollControlled: true, backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => SearchableDropdownSheet(
        title: title, items: items, onSelected: onSelected, showSearch: showSearch,
        itemLeadingIcon: itemLeadingIcon, itemLeadingWidgetBuilder: itemLeadingWidgetBuilder, searchHint: searchHint,
      ),
    );
  }

  @override
  State<SearchableDropdownSheet> createState() => _SearchableDropdownSheetState();
}

class _SearchableDropdownSheetState extends State<SearchableDropdownSheet> {
  late final TextEditingController _searchController;
  late List<String> _filteredItems;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _filteredItems = List.from(widget.items);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() {
      if (query.trim().isEmpty) {
        _filteredItems = List.from(widget.items);
      } else {
        _filteredItems = widget.items.where((i) => i.toLowerCase().contains(query.trim().toLowerCase())).toList();
      }
    });
  }

  Widget? _buildLeadingWidget(String item) {
    if (widget.itemLeadingWidgetBuilder != null) return widget.itemLeadingWidgetBuilder!(item);
    if (widget.itemLeadingIcon != null) return Icon(widget.itemLeadingIcon, size: 20, color: AppColors.primary);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final sheetHeight = widget.showSearch
        ? MediaQuery.of(context).size.height * 0.65 + bottomInset
        : MediaQuery.of(context).size.height * 0.50 + bottomInset;

    return Container(
      height: sheetHeight,
      padding: EdgeInsets.only(left: 20, right: 20, top: 12, bottom: 20 + bottomInset),
      child: Column(
        children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 16),
          Text(widget.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 16),
          if (widget.showSearch) ...[
            TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: widget.searchHint ?? 'Search options...',
                prefixIcon: const Icon(Icons.search, color: AppColors.primary),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(icon: const Icon(Icons.clear, size: 18), onPressed: () => setState(() { _searchController.clear(); _onSearchChanged(''); }))
                    : null,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.border)),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
              ),
            ),
            const SizedBox(height: 12),
          ],
          Expanded(
            child: _filteredItems.isEmpty
                ? const Center(child: Text('No matching items found', style: TextStyle(color: AppColors.textSecondary)))
                : ListView.separated(
                    itemCount: _filteredItems.length,
                    separatorBuilder: (context, index) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = _filteredItems[index];
                      final isOther = item == 'Other';
                      return Material(
                        color: Colors.transparent,
                        child: ListTile(
                          dense: true, leading: _buildLeadingWidget(item),
                          title: Text(item, style: TextStyle(fontSize: 15, fontWeight: isOther ? FontWeight.bold : FontWeight.w500, color: isOther ? AppColors.secondary : AppColors.textPrimary)),
                          trailing: isOther ? const Icon(Icons.edit_outlined, size: 18, color: AppColors.secondary) : null,
                          onTap: () { Navigator.of(context).pop(); widget.onSelected(item); },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
