import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:inventory_system/src/widgets/input_widget.dart';
import 'package:inventory_system/src/widgets/pop_menu_widget.dart';

class ReportItem {
  final String code;
  final String name;
  final int amount;
  final DateTime date;

  ReportItem({
    required this.code,
    required this.name,
    required this.amount,
    required this.date,
  });
}

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final codeController = TextEditingController();
  final startDateController = TextEditingController();
  final endDateController = TextEditingController();

  final List<ReportItem> reports = [
    ReportItem(code: 'C1000', name: 'Produto 1', amount: 5, date: DateTime(2025, 12, 1)),
    ReportItem(code: 'C1001', name: 'Produto 2', amount: 10, date: DateTime(2025, 12, 3)),
    ReportItem(code: 'C1002', name: 'Produto 3', amount: 15, date: DateTime(2025, 12, 5)),
    ReportItem(code: 'C1003', name: 'Produto 4', amount: 7, date: DateTime(2025, 12, 10)),
  ];

  List<ReportItem> displayedReports = [];

  @override
  void initState() {
    super.initState();
    displayedReports = List.from(reports);
  }

  @override
  void dispose() {
    codeController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    super.dispose();
  }

  void _filterReports() {
    final codeQuery = codeController.text.trim();
    final startDate = DateTime.tryParse(startDateController.text);
    final endDate = DateTime.tryParse(endDateController.text);

    setState(() {
      displayedReports = reports.where((report) {
        final matchCode = codeQuery.isEmpty || report.code == codeQuery;
        final matchStart = startDate == null || report.date.isAfter(startDate.subtract(const Duration(days: 1)));
        final matchEnd = endDate == null || report.date.isBefore(endDate.add(const Duration(days: 1)));
        return matchCode && matchStart && matchEnd;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistema de Estoque'),
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          PopMenuWidget(
            icon: const Icon(Icons.menu),
            onSelected: (value) {
              context.goNamed(value);
            },
            items: const [
              PopupMenuItem(value: 'register', child: Text('Cadastro')),
              PopupMenuItem(value: 'login', child: Icon(Icons.logout)),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Theme.of(context).cardColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Pesquisar', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 16),
                  InputWidget(
                    label: 'Código Único',
                    controller: codeController,
                    keyboardType: TextInputType.text,
                  ),
                  const SizedBox(height: 16),
                  Text('Pesquisar Usando Data', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: InputWidget(
                          label: 'Data Inicial (yyyy-mm-dd)',
                          controller: startDateController,
                          keyboardType: TextInputType.datetime,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: InputWidget(
                          label: 'Data Final (yyyy-mm-dd)',
                          controller: endDateController,
                          keyboardType: TextInputType.datetime,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _filterReports,
                      child: const Icon(Icons.search),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Theme.of(context).cardColor,
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  const double minColumnWidth = 120;
                  final double totalWidth = constraints.maxWidth;
                  final double columnWidth =
                      totalWidth / 6 > minColumnWidth ? totalWidth / 6 : minColumnWidth;

                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: columnWidth * 6,
                      child: DataTable(
                        columnSpacing: 0,
                        headingTextStyle: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                        columns: [
                          DataColumn(label: SizedBox(width: columnWidth, child: Center(child: Text('Código Único')))),
                          DataColumn(label: SizedBox(width: columnWidth, child: Center(child: Text('Nome')))),
                          DataColumn(label: SizedBox(width: columnWidth, child: Center(child: Text('Quantidade')))),
                          DataColumn(label: SizedBox(width: columnWidth, child: Center(child: Text('Data')))),
                          DataColumn(label: SizedBox(width: columnWidth, child: Center(child: Text('Movimentação')))),
                        ],
                        rows: displayedReports.map((report) {
                          return DataRow(
                            cells: [
                              DataCell(SizedBox(width: columnWidth, child: Center(child: Text(report.code)))),
                              DataCell(SizedBox(width: columnWidth, child: Center(child: Text(report.name)))),
                              DataCell(SizedBox(width: columnWidth, child: Center(child: Text(report.amount.toString())))),
                              DataCell(SizedBox(
                                  width: columnWidth,
                                  child: Center(child: Text('${report.date.year}-${report.date.month.toString().padLeft(2, '0')}-${report.date.day.toString().padLeft(2, '0')}')))),
                              DataCell(SizedBox(
                                  width: columnWidth,
                                  child: Center(child: Text(report.amount % 2 == 0 ? '+ ' : '- ')))),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
