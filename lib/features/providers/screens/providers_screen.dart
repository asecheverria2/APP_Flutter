import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/colors.dart';
import '../models/provider_model.dart';

class ProvidersScreen extends StatefulWidget {
  const ProvidersScreen({super.key});

  @override
  State<ProvidersScreen> createState() => _ProvidersScreenState();
}

class _ProvidersScreenState extends State<ProvidersScreen> {
  List<Provider> providers = [
    Provider(
      id: '1',
      name: 'Provedor Uno',
      email: 'prov_uno@gmail.com',
      address: 'Guayaquil',
      phoneNumber: '0998415555',
    ),
    Provider(
      id: '2',
      name: 'Provedor Dos',
      email: 'prov_uno@gmail.com',
      address: 'Ambato',
      phoneNumber: '0995684196',
    ),
  ];

  void _addProvider(Provider provider) {
    setState(() {
      providers.add(provider);
    });
  }

  void _updateProvider(int index, Provider provider) {
    setState(() {
      providers[index] = provider;
    });
  }

  void _deleteProvider(int index) {
    setState(() {
      providers.removeAt(index);
    });
  }

  void _showCreateProviderDialog() {
    showDialog(
      context: context,
      builder: (context) => CreateProviderDialog(onAdd: _addProvider),
    );
  }

  void _showEditProviderDialog(int index) {
    showDialog(
      context: context,
      builder: (context) => CreateProviderDialog(
        onAdd: (provider) => _updateProvider(index, provider),
        existingProvider: providers[index],
      ),
    );
  }

  void _showDeleteConfirmation(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar Provedor'),
        content: const Text('Seguro que quieres eliminar este Provedor?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              _deleteProvider(index);
              Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Provedores'),
        backgroundColor: AppColors.oxfordBlue,
        foregroundColor: AppColors.white,
      ),
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: _showCreateProviderDialog,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.orangeWeb,
                foregroundColor: AppColors.white,
              ),
              child: const Text('Crear Nuevo Provedor'),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                  columns: const [
                    DataColumn(label: Text('Identificación')),
                    DataColumn(label: Text('Nombre')),
                    DataColumn(label: Text('Email')),
                    DataColumn(label: Text('Dirección')),
                    DataColumn(label: Text('Teléfono')),
                    DataColumn(label: Text('')),
                  ],
                  rows: providers.asMap().entries.map((entry) {
                    final index = entry.key;
                    final provider = entry.value;
                    return DataRow(cells: [
                      DataCell(Text(provider.id)),
                      DataCell(Text(provider.name)),
                      DataCell(Text(provider.email)),
                      DataCell(Text(provider.address)),
                      DataCell(Text(provider.phoneNumber)),
                      DataCell(Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => _showEditProviderDialog(index),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _showDeleteConfirmation(index),
                          ),
                        ],
                      )),
                    ]);
                  }).toList(),
                ),
            ),
          ),
        ],
      ),
    );
  }
}

class CreateProviderDialog extends StatefulWidget {
  final Function(Provider) onAdd;
  final Provider? existingProvider;

  const CreateProviderDialog({super.key, required this.onAdd, this.existingProvider});

  @override
  State<CreateProviderDialog> createState() => _CreateProviderDialogState();
}

class _CreateProviderDialogState extends State<CreateProviderDialog> {
  late final TextEditingController _idController;
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _addressController;
  late final TextEditingController _phoneController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _idController = TextEditingController(text: widget.existingProvider?.id ?? '');
    _nameController = TextEditingController(text: widget.existingProvider?.name ?? '');
    _emailController = TextEditingController(text: widget.existingProvider?.email ?? '');
    _addressController = TextEditingController(text: widget.existingProvider?.address ?? '');
    _phoneController = TextEditingController(text: widget.existingProvider?.phoneNumber ?? '');
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final provider = Provider(
        id: _idController.text,
        name: _nameController.text,
        email: _emailController.text,
        address: _addressController.text,
        phoneNumber: _phoneController.text,
      );
      widget.onAdd(provider);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingProvider != null;
    return AlertDialog(
      title: Text(isEditing ? 'Editar Provedor' : 'Crear Nuevo Provedor'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: TextFormField(
                  controller: _idController,
                  decoration: const InputDecoration(labelText: 'Identificación'),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) => value!.isEmpty ? 'Requerido' : null,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Nombre'),
                  validator: (value) => value!.isEmpty ? 'Requerido' : null,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value!.isEmpty) return 'Requerido';
                    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                    if (!emailRegex.hasMatch(value)) return 'Formato de email inválido';
                    return null;
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(labelText: 'Dirección'),
                  validator: (value) => value!.isEmpty ? 'Requerido' : null,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: TextFormField(
                  controller: _phoneController,
                  decoration: const InputDecoration(labelText: 'Teléfono'),
                  keyboardType: TextInputType.phone,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) => value!.isEmpty ? 'Requerido' : null,
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: _submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.orangeWeb,
          ),
          child: Text(isEditing ? 'Actualizar' : 'Crear'),
        ),
      ],
    );
  }
}