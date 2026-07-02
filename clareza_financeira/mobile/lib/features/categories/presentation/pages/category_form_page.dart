import 'package:clareza_financeira/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:clareza_financeira/features/categories/domain/entities/category.dart';
import 'package:clareza_financeira/features/categories/presentation/providers/category_provider.dart';

class CategoryFormPage extends StatefulWidget {
  final Category? category;

  const CategoryFormPage({super.key, this.category});

  @override
  State<CategoryFormPage> createState() => _CategoryFormPageState();
}

class _CategoryFormPageState extends State<CategoryFormPage> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late CategoryType _type;
  late String _icon;
  late String _color;

  bool get _isEditing => widget.category != null;

  @override
  void initState() {
    super.initState();
    _name = widget.category?.name ?? '';
    _type = widget.category?.type ?? CategoryType.expense;
    _icon = widget.category?.icon ?? 'default';
    _color = widget.category?.color ?? '#9E9E9E';
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    final provider = Provider.of<CategoryProvider>(context, listen: false);
    final newCategory = Category(
      id: widget.category?.id ?? '',
      name: _name,
      type: _type,
      icon: _icon,
      color: _color,
    );

    final success = _isEditing ? await provider.updateCategory(newCategory) : await provider.addCategory(newCategory);

    if (success && mounted) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Categoria salva com sucesso!')),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.errorMessage ?? 'Falha ao salvar categoria.'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Categoria' : 'Nova Categoria'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFBFC), Color(0xFFFFF1F4), Color(0xFFFFFBFC)],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(22.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppColors.premiumGradient,
                          ),
                          child: const Icon(Icons.category_outlined, color: Colors.white),
                        ),
                        const SizedBox(height: 24),
                        TextFormField(
                          initialValue: _name,
                          decoration: const InputDecoration(labelText: 'Nome'),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'O nome é obrigatório.';
                            }
                            return null;
                          },
                          onSaved: (value) => _name = value!,
                        ),
                        const SizedBox(height: 24),
                        _TypeSelector(
                          initialType: _type,
                          onChanged: (newType) => setState(() => _type = newType),
                        ),
                        const SizedBox(height: 24),
                        _ColorPicker(
                          initialColor: _color,
                          onChanged: (newColor) => setState(() => _color = newColor),
                        ),
                        const SizedBox(height: 24),
                        _IconPicker(
                          initialIcon: _icon,
                          onChanged: (newIcon) => setState(() => _icon = newIcon),
                        ),
                        const SizedBox(height: 28),
                        ElevatedButton(
                          onPressed: _submit,
                          child: const Text('Salvar'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TypeSelector extends StatelessWidget {
  final CategoryType initialType;
  final Function(CategoryType) onChanged;

  const _TypeSelector({required this.initialType, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Tipo', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        SegmentedButton<CategoryType>(
          segments: const [
            ButtonSegment(value: CategoryType.expense, label: Text('Despesa'), icon: Icon(Icons.arrow_downward)),
            ButtonSegment(value: CategoryType.income, label: Text('Receita'), icon: Icon(Icons.arrow_upward)),
          ],
          selected: {initialType},
          onSelectionChanged: (newSelection) => onChanged(newSelection.first),
        ),
      ],
    );
  }
}

class _ColorPicker extends StatelessWidget {
  final String initialColor;
  final Function(String) onChanged;

  static const List<String> _colors = [
    '#F44336', '#E91E63', '#9C27B0', '#673AB7', '#3F51B5', '#2196F3',
    '#00BCD4', '#009688', '#4CAF50', '#8BC34A', '#CDDC39', '#FFC107',
    '#FF9800', '#FF5722', '#795548', '#607D8B',
  ];

  const _ColorPicker({required this.initialColor, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Cor', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _colors.map((color) {
            final isSelected = color == initialColor;
            return GestureDetector(
              onTap: () => onChanged(color),
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Category(id: '', name: '', type: CategoryType.expense, color: color).colorValue,
                child: isSelected ? const Icon(Icons.check, color: Colors.white) : null,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _IconPicker extends StatelessWidget {
  final String initialIcon;
  final Function(String) onChanged;

  const _IconPicker({required this.initialIcon, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Ícone', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: Category.iconMap.entries.map((entry) {
            final key = entry.key;
            final icon = entry.value;
            final isSelected = key == initialIcon;
            return GestureDetector(
              onTap: () => onChanged(key),
              child: CircleAvatar(
                radius: 20,
                backgroundColor: isSelected ? Theme.of(context).primaryColor : Colors.grey[200],
                child: Icon(
                  icon,
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
