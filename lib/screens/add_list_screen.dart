import 'package:flutter/material.dart';

import '../models/shopping_list.dart';
import '../services/shopping_service.dart';

class AddListScreen extends StatefulWidget {
  const AddListScreen({super.key});

  @override
  State<AddListScreen> createState() => _AddListScreenState();
}

class _AddListScreenState extends State<AddListScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _shoppingService = ShoppingService();
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String _selectedColor = 'blue';

  final List<Map<String, dynamic>> _colorOptions = [
    {'name': 'Azul', 'value': 'blue', 'color': Color(0xFF6C63FF)},
    {'name': 'Verde', 'value': 'green', 'color': Color(0xFF00BFA6)},
    {
      'name': 'Vermelho',
      'value': 'red',
      'color': Color(0xFFE53935),
    }, // VERMELHO CORRIGIDO
    {'name': 'Laranja', 'value': 'orange', 'color': Color(0xFFFFA726)},
    {'name': 'Roxo', 'value': 'purple', 'color': Color(0xFFAB47BC)},
    {'name': 'Rosa', 'value': 'pink', 'color': Color(0xFFEC407A)},
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
    _animationController.forward();
  }

  Color _getColorFromString(String colorName) {
    final colors = {
      'blue': const Color(0xFF6C63FF),
      'green': const Color(0xFF00BFA6),
      'red': const Color(0xFFE53935), // VERMELHO CORRIGIDO
      'orange': const Color(0xFFFFA726),
      'purple': const Color(0xFFAB47BC),
      'pink': const Color(0xFFEC407A),
    };
    return colors[colorName] ?? const Color(0xFF6C63FF);
  }

  void _createList() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final newList = ShoppingList(
        id: _shoppingService.generateListId(),
        title: _nameController.text,
        description: _descriptionController.text.isNotEmpty
            ? _descriptionController.text
            : null,
        items: [],
        createdAt: DateTime.now(),
        color: _selectedColor,
      );

      Navigator.pop(context, newList);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: theme.colorScheme.onSurface.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 18,
              color: theme.colorScheme.onSurface,
            ),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Nova Lista',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ),
      body: ScaleTransition(
        scale: _scaleAnimation,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      // Campo Nome
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: theme.cardTheme.color,
                          boxShadow: [
                            BoxShadow(
                              color: isDark
                                  ? Colors.black.withOpacity(0.3)
                                  : Colors.blueGrey.withOpacity(0.1),
                              blurRadius: 15,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: TextFormField(
                          controller: _nameController,
                          style: TextStyle(
                            color: theme.colorScheme.onSurface,
                            fontWeight: FontWeight.w500,
                          ),
                          decoration: InputDecoration(
                            labelText: 'Nome da Lista *',
                            labelStyle: TextStyle(
                              color: theme.colorScheme.onSurface.withOpacity(
                                0.6,
                              ),
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.all(20),
                            hintText: 'Ex: Compras do Mês',
                            hintStyle: TextStyle(
                              color: theme.colorScheme.onSurface.withOpacity(
                                0.4,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Por favor, digite um nome para a lista';
                            }
                            return null;
                          },
                          onChanged: (value) => setState(() {}),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Campo Descrição
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: theme.cardTheme.color,
                          boxShadow: [
                            BoxShadow(
                              color: isDark
                                  ? Colors.black.withOpacity(0.3)
                                  : Colors.blueGrey.withOpacity(0.1),
                              blurRadius: 15,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: TextFormField(
                          controller: _descriptionController,
                          style: TextStyle(
                            color: theme.colorScheme.onSurface,
                            fontWeight: FontWeight.w500,
                          ),
                          decoration: InputDecoration(
                            labelText: 'Descrição (opcional)',
                            labelStyle: TextStyle(
                              color: theme.colorScheme.onSurface.withOpacity(
                                0.6,
                              ),
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.all(20),
                            hintText: 'Ex: Lista de compras mensal',
                            hintStyle: TextStyle(
                              color: theme.colorScheme.onSurface.withOpacity(
                                0.4,
                              ),
                            ),
                          ),
                          maxLines: 2,
                          onChanged: (value) => setState(() {}),
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Seção de Cores
                      Text(
                        'Cor da Lista',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: _colorOptions.map((colorOption) {
                          final isSelected =
                              _selectedColor == colorOption['value'];
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            child: ChoiceChip(
                              label: Text(
                                colorOption['name'],
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? Colors.white
                                      : colorOption['color'],
                                ),
                              ),
                              selected: isSelected,
                              onSelected: (selected) {
                                setState(() {
                                  _selectedColor = colorOption['value'];
                                });
                              },
                              selectedColor: colorOption['color'],
                              backgroundColor: colorOption['color'].withOpacity(
                                0.1,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: BorderSide(
                                  color: isSelected
                                      ? colorOption['color']
                                      : colorOption['color'].withOpacity(0.3),
                                  width: isSelected ? 2 : 1,
                                ),
                              ),
                              elevation: isSelected ? 4 : 0,
                              shadowColor: colorOption['color'].withOpacity(
                                0.3,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 32),

                      // Preview da Lista
                      Text(
                        'Preview',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 16),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              _getColorFromString(
                                _selectedColor,
                              ).withOpacity(0.15),
                              _getColorFromString(
                                _selectedColor,
                              ).withOpacity(0.05),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: _getColorFromString(
                              _selectedColor,
                            ).withOpacity(0.3),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: _getColorFromString(
                                _selectedColor,
                              ).withOpacity(0.1),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    _getColorFromString(_selectedColor),
                                    _getColorFromString(
                                      _selectedColor,
                                    ).withOpacity(0.7),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: _getColorFromString(
                                      _selectedColor,
                                    ).withOpacity(0.4),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.shopping_bag_rounded,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _nameController.text.isEmpty
                                  ? 'Sua Lista'
                                  : _nameController.text,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: _getColorFromString(_selectedColor),
                              ),
                              textAlign: TextAlign.center,
                            ),
                            if (_descriptionController.text.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Text(
                                _descriptionController.text,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: _getColorFromString(
                                    _selectedColor,
                                  ).withOpacity(0.7),
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Botão Criar
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _createList,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _getColorFromString(_selectedColor),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 8,
                      shadowColor: _getColorFromString(
                        _selectedColor,
                      ).withOpacity(0.4),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_rounded, size: 24),
                        const SizedBox(width: 8),
                        Text(
                          'Criar Lista',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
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
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
