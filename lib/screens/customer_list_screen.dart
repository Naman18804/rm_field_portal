import 'package:material_ui/material_ui.dart';
import 'package:rm_field_portal/core/theme/app_colors.dart';
import 'package:rm_field_portal/core/theme/app_spacing.dart';
import 'package:rm_field_portal/core/theme/app_text_styles.dart';
import 'package:rm_field_portal/models/customer.dart';
import 'package:rm_field_portal/models/mock_portal_data.dart';
import 'package:rm_field_portal/screens/customer_detail_screen.dart';
import 'package:rm_field_portal/widgets/customer_list_card.dart';

/// Screen 3: Searchable & filterable Customer / Lead Directory.
class CustomerListScreen extends StatefulWidget {
  const CustomerListScreen({super.key});

  @override
  State<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends State<CustomerListScreen> {
  final TextEditingController _searchController = TextEditingController();
  CustomerFilter _selectedFilter = CustomerFilter.all;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _matchesFilter(Customer customer, CustomerFilter filter) {
    return switch (filter) {
      CustomerFilter.all => true,
      CustomerFilter.hotLeads => customer.status == CustomerStatus.hot,
      CustomerFilter.pendingKyc => customer.status == CustomerStatus.pendingKyc,
      CustomerFilter.closed => customer.status == CustomerStatus.closed,
    };
  }

  String _chipLabel(CustomerFilter filter) {
    final count = MockPortalData.customers
        .where((customer) => _matchesFilter(customer, filter))
        .length;
    return '${filter.baseLabel} ($count)';
  }

  List<Customer> get _filteredCustomers {
    return MockPortalData.customers.where((customer) {
      if (!_matchesFilter(customer, _selectedFilter)) return false;
      if (_searchQuery.trim().isEmpty) return true;

      final query = _searchQuery.trim().toLowerCase();
      return customer.name.toLowerCase().contains(query) ||
          customer.cif.toLowerCase().contains(query);
    }).toList();
  }

  void _openCustomerDetail(Customer customer) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CustomerDetailScreen(customer: customer),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final customers = _filteredCustomers;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Customer Directory'),
        actions: [
          IconButton(
            tooltip: 'Filter directory',
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(
                    content: Text('Use the filter chips below to narrow leads'),
                  ),
                );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _SearchAndFilterHeader(
            controller: _searchController,
            selectedFilter: _selectedFilter,
            labelBuilder: _chipLabel,
            onSearchChanged: (value) {
              setState(() => _searchQuery = value);
            },
            onFilterSelected: (filter) {
              setState(() => _selectedFilter = filter);
            },
          ),
          Expanded(
            child: customers.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Text(
                        'No customers match "$_searchQuery".',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodySecondary,
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: customers.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.s12),
                    itemBuilder: (context, index) {
                      final customer = customers[index];
                      return CustomerListCard(
                        customer: customer,
                        onTap: () => _openCustomerDetail(customer),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _SearchAndFilterHeader extends StatelessWidget {
  const _SearchAndFilterHeader({
    required this.controller,
    required this.selectedFilter,
    required this.labelBuilder,
    required this.onSearchChanged,
    required this.onFilterSelected,
  });

  final TextEditingController controller;
  final CustomerFilter selectedFilter;
  final String Function(CustomerFilter) labelBuilder;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<CustomerFilter> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(color: AppColors.divider),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: AppSpacing.searchFieldHeight,
            child: TextField(
              controller: controller,
              onChanged: onSearchChanged,
              style: AppTextStyles.bodyPrimary,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.scaffoldBackground,
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.textSecondary,
                ),
                hintText: 'Search by name or CIF...',
                hintStyle: AppTextStyles.bodySecondary,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadii.inputAndButton),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadii.inputAndButton),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadii.inputAndButton),
                  borderSide: const BorderSide(color: AppColors.secondaryNavy),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.s12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: CustomerFilter.values.map((filter) {
                final isSelected = filter == selectedFilter;
                return Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.sm),
                  child: ChoiceChip(
                    label: Text(
                      labelBuilder(filter),
                      style: AppTextStyles.caption.copyWith(
                        color: isSelected
                            ? AppColors.white
                            : AppColors.textSecondary,
                      ),
                    ),
                    selected: isSelected,
                    showCheckmark: false,
                    selectedColor: AppColors.primaryBrand,
                    backgroundColor: AppColors.scaffoldBackground,
                    side: BorderSide(
                      color: isSelected
                          ? AppColors.primaryBrand
                          : AppColors.divider,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppRadii.chipAndBrand,
                      ),
                    ),
                    onSelected: (_) => onFilterSelected(filter),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
