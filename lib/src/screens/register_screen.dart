import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:inventory_system/src/models/product.dart';
import 'package:inventory_system/src/widgets/input_widget.dart';
import 'package:inventory_system/src/widgets/modal_widget.dart';
import 'package:inventory_system/src/widgets/pop_menu_widget.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final codeController = TextEditingController();
  final nameController = TextEditingController();
  final amountController = TextEditingController();
  final searchCodeController = TextEditingController();

  final List<Product> products = [
    Product(code: 'C1000', name: 'Produto 1', amount: 5),
    Product(code: 'C1001', name: 'Produto 2', amount: 10),
    Product(code: 'C1002', name: 'Produto 3', amount: 15),
  ];

  List<Product> displayedProducts = [];

  @override
  void initState() {
    super.initState();
    displayedProducts = List.from(products);
  }

  @override
  void dispose() {
    codeController.dispose();
    nameController.dispose();
    amountController.dispose();
    searchCodeController.dispose();
    super.dispose();
  }

  void _addProduct() {
    if (codeController.text.isEmpty ||
        nameController.text.isEmpty ||
        amountController.text.isEmpty) return;

    final int amount = int.tryParse(amountController.text) ?? 0;

    final newProduct = Product(
      code: codeController.text,
      name: nameController.text,
      amount: amount < 0 ? 0 : amount,
    );

    setState(() {
      products.add(newProduct);
      displayedProducts = List.from(products);
      codeController.clear();
      nameController.clear();
      amountController.clear();
    });
  }

  void _editProduct(Product product) {
    final codeEditController = TextEditingController(text: product.code);
    final nameEditController = TextEditingController(text: product.name);
    final amountEditController =
        TextEditingController(text: product.amount.toString());

    ModalWidget.show(
      context,
      title: 'Editar ${product.name}',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InputWidget(label: 'Código', controller: codeEditController),
          const SizedBox(height: 10),
          InputWidget(label: 'Nome', controller: nameEditController),
          const SizedBox(height: 10),
          InputWidget(label: 'Quantidade', controller: amountEditController),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            setState(() {
              final int newAmount =
                  int.tryParse(amountEditController.text) ?? 0;
              product.code = codeEditController.text;
              product.name = nameEditController.text;
              product.amount = newAmount < 0 ? 0 : newAmount;
              displayedProducts = List.from(products);
            });
            Navigator.pop(context);
          },
          child: const Text('Salvar'),
        ),
      ],
    );
  }

  void _decreaseProduct(Product product) {
    final baixaController = TextEditingController();

    ModalWidget.show(
      context,
      title: 'Dar baixa em ${product.name}',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InputWidget(label: 'Quantidade', controller: baixaController),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            setState(() {
              final int decreaseAmount =
                  int.tryParse(baixaController.text) ?? 0;
              product.amount =
                  (product.amount - decreaseAmount) < 0 ? 0 : product.amount - decreaseAmount;
            });
            Navigator.pop(context);
          },
          child: const Text('Salvar'),
        ),
      ],
    );
  }

  void _increaseProduct(Product product) {
    final entradaController = TextEditingController();

    ModalWidget.show(
      context,
      title: 'Entrada em ${product.name}',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InputWidget(label: 'Quantidade', controller: entradaController),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            setState(() {
              final int increaseAmount =
                  int.tryParse(entradaController.text) ?? 0;
              product.amount = product.amount + (increaseAmount < 0 ? 0 : increaseAmount);
            });
            Navigator.pop(context);
          },
          child: const Text('Salvar'),
        ),
      ],
    );
  }

  void _searchProduct() {
    final query = searchCodeController.text.trim();
    setState(() {
      if (query.isEmpty) {
        displayedProducts = List.from(products);
      } else {
        displayedProducts = products.where((p) => p.code == query).toList();
      }
    });
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Theme.of(context).cardColor,
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistema de Estoque'),
        automaticallyImplyLeading: false,
        actions: [
          PopMenuWidget(
            icon: const Icon(Icons.menu),
            onSelected: (value) {
              context.goNamed(value);
            },
            items: const [
              PopupMenuItem(value: 'report', child: Text('Relatório')),
              PopupMenuItem(value: 'login', child: Icon(Icons.logout)),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Cadastro',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  InputWidget(
                    label: 'Código Único',
                    controller: codeController,
                    keyboardType: TextInputType.text,
                  ),
                  const SizedBox(height: 10),
                  InputWidget(
                    label: 'Nome',
                    controller: nameController,
                    keyboardType: TextInputType.text,
                  ),
                  const SizedBox(height: 10),
                  InputWidget(
                    label: 'Quantidade',
                    controller: amountController,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _addProduct,
                      child: const Text('Cadastrar'),
                    ),
                  ),
                ],
              ),
            ),
            _buildCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pesquisar',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  InputWidget(
                    label: 'Código Único',
                    controller: searchCodeController,
                    keyboardType: TextInputType.text,
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _searchProduct,
                      child: const Text('Pesquisar'),
                    ),
                  ),
                ],
              ),
            ),
            _buildCard(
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
                        columns: [
                          DataColumn(
                            label: SizedBox(
                              width: columnWidth,
                              child: Text('Código Único', textAlign: TextAlign.center),
                            ),
                          ),
                          DataColumn(
                            label: SizedBox(
                              width: columnWidth,
                              child: Text('Nome', textAlign: TextAlign.center),
                            ),
                          ),
                          DataColumn(
                            label: SizedBox(
                              width: columnWidth,
                              child: Text('Quantidade', textAlign: TextAlign.center),
                            ),
                          ),
                          DataColumn(
                            label: SizedBox(
                              width: columnWidth,
                              child: Text('Editar', textAlign: TextAlign.center),
                            ),
                          ),
                          DataColumn(
                            label: SizedBox(
                              width: columnWidth,
                              child: Text('Entrada', textAlign: TextAlign.center),
                            ),
                          ),
                          DataColumn(
                            label: SizedBox(
                              width: columnWidth,
                              child: Text('Baixa', textAlign: TextAlign.center),
                            ),
                          ),
                        ],
                        rows: displayedProducts.map((product) {
                          return DataRow(
                            cells: [
                              DataCell(
                                SizedBox(width: columnWidth, child: Center(child: Text(product.code))),
                              ),
                              DataCell(
                                SizedBox(width: columnWidth, child: Center(child: Text(product.name))),
                              ),
                              DataCell(
                                SizedBox(width: columnWidth, child: Center(child: Text(product.amount.toString()))),
                              ),
                              DataCell(
                                SizedBox(
                                  width: columnWidth,
                                  child: Center(
                                    child: IconButton(icon: const Icon(Icons.edit), onPressed: () => _editProduct(product)),
                                  ),
                                ),
                              ),
                              DataCell(
                                SizedBox(
                                  width: columnWidth,
                                  child: Center(
                                    child: IconButton(icon: const Icon(Icons.upload), onPressed: () => _increaseProduct(product)),
                                  ),
                                ),
                              ),
                              DataCell(
                                SizedBox(
                                  width: columnWidth,
                                  child: Center(
                                    child: IconButton(icon: const Icon(Icons.download), onPressed: () => _decreaseProduct(product)),
                                  ),
                                ),
                              ),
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
