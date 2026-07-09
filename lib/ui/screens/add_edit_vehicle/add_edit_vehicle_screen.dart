import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/enums/condition.dart';
import '../../../data/enums/item_format.dart';
import '../../../data/enums/vehicle_category.dart';
import '../../../data/models/diecast_vehicle.dart';
import '../../../providers/core_providers.dart';
import '../../../providers/vehicle_providers.dart';
import '../../../services/barcode_lookup_service.dart';
import '../../widgets/disclaimer_banner.dart';

/// Add/Edit form. [vehicleId] null means "add new"; set means "edit
/// existing". [prefillBarcode] lets a caller land here with a barcode
/// already known (e.g. a future scan-first entry point).
class AddEditVehicleScreen extends ConsumerWidget {
  final String? vehicleId;
  final String? prefillBarcode;

  const AddEditVehicleScreen({super.key, this.vehicleId, this.prefillBarcode});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (vehicleId == null) {
      return _VehicleForm(vehicleId: null, initialVehicle: null, prefillBarcode: prefillBarcode);
    }

    final vehicleAsync = ref.watch(vehicleByIdProvider(vehicleId!));
    return vehicleAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(title: const Text('Edit Vehicle')),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Scaffold(
        appBar: AppBar(title: const Text('Edit Vehicle')),
        body: Center(child: Text('Error: $error')),
      ),
      data: (vehicle) {
        if (vehicle == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Edit Vehicle')),
            body: const Center(child: Text('Vehicle not found.')),
          );
        }
        return _VehicleForm(vehicleId: vehicleId, initialVehicle: vehicle);
      },
    );
  }
}

class _VehicleForm extends ConsumerStatefulWidget {
  final String? vehicleId;
  final DiecastVehicle? initialVehicle;
  final String? prefillBarcode;

  const _VehicleForm({
    required this.vehicleId,
    required this.initialVehicle,
    this.prefillBarcode,
  });

  @override
  ConsumerState<_VehicleForm> createState() => _VehicleFormState();
}

class _VehicleFormState extends ConsumerState<_VehicleForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _releaseYearController;
  late final TextEditingController _seriesController;
  late final TextEditingController _colorController;
  late final TextEditingController _quantityController;
  late final TextEditingController _manufacturerController;
  late final TextEditingController _scaleController;
  late final TextEditingController _toyNumberController;
  late final TextEditingController _collectorNumberController;
  late final TextEditingController _barcodeController;
  late final TextEditingController _baseCodeController;
  late final TextEditingController _wheelTypeController;
  late final TextEditingController _purchasePriceController;
  late final TextEditingController _storageLocationController;
  late final TextEditingController _notesController;
  late final TextEditingController _manualValuationController;

  ItemFormat _itemFormat = ItemFormat.carded;
  Condition _condition = Condition.nearMint;
  VehicleCategory _category = VehicleCategory.mainline;
  DateTime? _purchaseDate;
  bool _isFavorite = false;
  bool _isSaving = false;

  /// Add mode only: picked-but-not-yet-persisted photo source paths. Copied
  /// into managed storage once the vehicle is actually saved.
  final List<String> _pendingPhotoPaths = [];

  bool get _isEditMode => widget.vehicleId != null;

  @override
  void initState() {
    super.initState();
    final v = widget.initialVehicle;

    _nameController = TextEditingController(text: v?.name ?? '');
    _releaseYearController =
        TextEditingController(text: v?.releaseYear.toString() ?? '');
    _seriesController = TextEditingController(text: v?.series ?? '');
    _colorController = TextEditingController(text: v?.color ?? '');
    _quantityController =
        TextEditingController(text: (v?.quantityOwned ?? 1).toString());
    _manufacturerController =
        TextEditingController(text: v?.manufacturerRepresented ?? '');
    _scaleController = TextEditingController(text: v?.scale ?? '');
    _toyNumberController = TextEditingController(text: v?.toyNumber ?? '');
    _collectorNumberController =
        TextEditingController(text: v?.collectorNumber ?? '');
    _barcodeController =
        TextEditingController(text: v?.upcBarcode ?? widget.prefillBarcode ?? '');
    _baseCodeController = TextEditingController(text: v?.baseCode ?? '');
    _wheelTypeController = TextEditingController(text: v?.wheelType ?? '');
    _purchasePriceController =
        TextEditingController(text: v?.purchasePrice?.toString() ?? '');
    _storageLocationController =
        TextEditingController(text: v?.storageLocation ?? '');
    _notesController = TextEditingController(text: v?.notes ?? '');
    _manualValuationController =
        TextEditingController(text: v?.manualValuation?.toString() ?? '');

    _itemFormat = v?.itemFormat ?? ItemFormat.carded;
    _condition = v?.condition ?? Condition.nearMint;
    _category = v?.category ?? VehicleCategory.mainline;
    _purchaseDate = v?.purchaseDate;
    _isFavorite = v?.isFavorite ?? false;

    if (!_isEditMode &&
        widget.prefillBarcode != null &&
        widget.prefillBarcode!.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _lookupBarcode(widget.prefillBarcode!);
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _releaseYearController.dispose();
    _seriesController.dispose();
    _colorController.dispose();
    _quantityController.dispose();
    _manufacturerController.dispose();
    _scaleController.dispose();
    _toyNumberController.dispose();
    _collectorNumberController.dispose();
    _barcodeController.dispose();
    _baseCodeController.dispose();
    _wheelTypeController.dispose();
    _purchasePriceController.dispose();
    _storageLocationController.dispose();
    _notesController.dispose();
    _manualValuationController.dispose();
    super.dispose();
  }

  Future<void> _scanBarcode() async {
    final result = await context.push<String>('/scanner');
    if (result == null || !mounted) return;
    _barcodeController.text = result;
    await _lookupBarcode(result);
  }

  Future<void> _lookupBarcode(String barcode) async {
    final lookupService = ref.read(barcodeLookupServiceProvider);
    final result = await lookupService.lookup(barcode);
    if (!mounted) return;

    switch (result) {
      case BarcodeMatchedOwned(:final vehicle):
        final viewExisting = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Already in your collection'),
            content: Text(
              'This barcode matches "${vehicle.name}", which you already own. '
              'View that item instead?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Continue Adding'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('View Existing'),
              ),
            ],
          ),
        );
        if (viewExisting == true && mounted) {
          context.pushReplacement('/vehicle/${vehicle.id}');
        }
      case BarcodeMatchedCatalog(:final entry):
        setState(() {
          if (_nameController.text.isEmpty) _nameController.text = entry.name;
          if (_seriesController.text.isEmpty) {
            _seriesController.text = entry.series;
          }
          if (_colorController.text.isEmpty) _colorController.text = entry.color;
          if (_releaseYearController.text.isEmpty) {
            _releaseYearController.text = entry.releaseYear.toString();
          }
          if (_scaleController.text.isEmpty) _scaleController.text = entry.scale;
          if (_toyNumberController.text.isEmpty) {
            _toyNumberController.text = entry.toyNumber ?? '';
          }
          if (_collectorNumberController.text.isEmpty) {
            _collectorNumberController.text = entry.collectorNumber ?? '';
          }
          if (_baseCodeController.text.isEmpty) {
            _baseCodeController.text = entry.baseCode ?? '';
          }
          if (_wheelTypeController.text.isEmpty) {
            _wheelTypeController.text = entry.wheelType ?? '';
          }
          _itemFormat = entry.itemFormat;
          _condition = entry.condition;
          _category = entry.category;
        });
        _showSnackBar('Matched demo catalog: ${entry.name}. Fields prefilled — '
            'double-check before saving.');
      case BarcodeNoMatch():
        _showSnackBar(AppStrings.barcodeNoMatch);
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _pickPhoto(ImageSource source) async {
    final picked = await ImagePicker().pickImage(source: source, imageQuality: 85);
    if (picked == null) return;

    if (_isEditMode) {
      await ref
          .read(photoRepositoryProvider)
          .addPhotoFromPickedFile(widget.vehicleId!, picked.path);
    } else {
      setState(() => _pendingPhotoPaths.add(picked.path));
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _purchaseDate ?? DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _purchaseDate = picked);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    final now = DateTime.now();
    final vehicle = DiecastVehicle(
      id: widget.vehicleId ?? '',
      name: _nameController.text.trim(),
      releaseYear: int.parse(_releaseYearController.text.trim()),
      series: _seriesController.text.trim(),
      color: _colorController.text.trim(),
      itemFormat: _itemFormat,
      condition: _condition,
      quantityOwned: int.parse(_quantityController.text.trim()),
      manufacturerRepresented: _emptyToNull(_manufacturerController.text),
      scale: _emptyToNull(_scaleController.text),
      toyNumber: _emptyToNull(_toyNumberController.text),
      collectorNumber: _emptyToNull(_collectorNumberController.text),
      upcBarcode: _emptyToNull(_barcodeController.text),
      baseCode: _emptyToNull(_baseCodeController.text),
      wheelType: _emptyToNull(_wheelTypeController.text),
      category: _category,
      purchasePrice: _parseDouble(_purchasePriceController.text),
      purchaseDate: _purchaseDate,
      storageLocation: _emptyToNull(_storageLocationController.text),
      notes: _emptyToNull(_notesController.text),
      isFavorite: _isFavorite,
      manualValuation: _parseDouble(_manualValuationController.text),
      createdAt: widget.initialVehicle?.createdAt ?? now,
      updatedAt: now,
    );

    final vehicleRepository = ref.read(vehicleRepositoryProvider);
    final photoRepository = ref.read(photoRepositoryProvider);

    try {
      if (_isEditMode) {
        await vehicleRepository.updateVehicle(vehicle);
      } else {
        final newId = await vehicleRepository.addVehicle(vehicle);
        for (final path in _pendingPhotoPaths) {
          await photoRepository.addPhotoFromPickedFile(newId, path);
        }
      }
      if (mounted) context.pop();
    } catch (e) {
      if (mounted) _showSnackBar('Could not save: $e');
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  String? _emptyToNull(String value) => value.trim().isEmpty ? null : value.trim();

  double? _parseDouble(String value) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : double.tryParse(trimmed);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditMode ? 'Edit Vehicle' : 'Add Vehicle'),
        actions: [
          IconButton(
            icon: Icon(_isFavorite ? Icons.star : Icons.star_border,
                color: _isFavorite ? AppColors.accent : null),
            onPressed: () => setState(() => _isFavorite = !_isFavorite),
            tooltip: 'Favorite',
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            _SectionHeader('Photos'),
            const SizedBox(height: 8),
            _PhotoSection(
              isEditMode: _isEditMode,
              vehicleId: widget.vehicleId,
              pendingPaths: _pendingPhotoPaths,
              onAddCamera: () => _pickPhoto(ImageSource.camera),
              onAddGallery: () => _pickPhoto(ImageSource.gallery),
              onRemovePending: (path) =>
                  setState(() => _pendingPhotoPaths.remove(path)),
            ),
            const SizedBox(height: 24),

            _SectionHeader('Core Details'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Vehicle Name / Casting *'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _releaseYearController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Release Year *'),
                    validator: (v) {
                      final year = int.tryParse(v?.trim() ?? '');
                      if (year == null || year < 1900 || year > 2100) {
                        return 'Enter a valid year';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Quantity Owned *'),
                    validator: (v) {
                      final qty = int.tryParse(v?.trim() ?? '');
                      if (qty == null || qty < 1) return 'Must be at least 1';
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _seriesController,
              decoration: const InputDecoration(labelText: 'Series / Line *'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _colorController,
              decoration: const InputDecoration(labelText: 'Color *'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<ItemFormat>(
                    initialValue: _itemFormat,
                    decoration: const InputDecoration(labelText: 'Carded / Loose *'),
                    items: ItemFormat.values
                        .map((f) => DropdownMenuItem(value: f, child: Text(f.label)))
                        .toList(),
                    onChanged: (v) => setState(() => _itemFormat = v!),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<Condition>(
                    initialValue: _condition,
                    decoration: const InputDecoration(labelText: 'Condition *'),
                    items: Condition.values
                        .map((c) => DropdownMenuItem(value: c, child: Text(c.label)))
                        .toList(),
                    onChanged: (v) => setState(() => _condition = v!),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            _SectionHeader('Category'),
            const SizedBox(height: 8),
            DropdownButtonFormField<VehicleCategory>(
              initialValue: _category,
              decoration: const InputDecoration(labelText: 'Category'),
              items: VehicleCategory.values
                  .map((c) => DropdownMenuItem(value: c, child: Text(c.label)))
                  .toList(),
              onChanged: (v) => setState(() => _category = v!),
            ),
            const SizedBox(height: 24),

            _SectionHeader('Identifiers (optional)'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _barcodeController,
                    decoration: const InputDecoration(labelText: 'UPC / Barcode'),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: _scanBarcode,
                  icon: const Icon(Icons.qr_code_scanner, size: 18),
                  label: const Text('Scan'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              AppStrings.barcodeLimitationNotice,
              style: TextStyle(fontSize: 11, color: AppColors.textDisabled),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _toyNumberController,
              decoration: const InputDecoration(labelText: 'Toy Number'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _collectorNumberController,
              decoration: const InputDecoration(labelText: 'Collector / Card Number'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _baseCodeController,
              decoration: const InputDecoration(labelText: 'Base Code'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _wheelTypeController,
              decoration: const InputDecoration(labelText: 'Wheel Type'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _manufacturerController,
              decoration:
                  const InputDecoration(labelText: 'Manufacturer / Make-Model Represented'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _scaleController,
              decoration: const InputDecoration(labelText: 'Scale (e.g. 1:64)'),
            ),
            const SizedBox(height: 24),

            _SectionHeader('Purchase & Storage (optional)'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _purchasePriceController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Purchase Price'),
            ),
            const SizedBox(height: 12),
            InkWell(
              onTap: _pickDate,
              child: InputDecorator(
                decoration: const InputDecoration(labelText: 'Purchase Date'),
                child: Text(
                  _purchaseDate == null
                      ? 'Not set'
                      : '${_purchaseDate!.month}/${_purchaseDate!.day}/${_purchaseDate!.year}',
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _storageLocationController,
              decoration: const InputDecoration(labelText: 'Storage Location'),
            ),
            const SizedBox(height: 24),

            _SectionHeader('Notes'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _notesController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Notes'),
            ),
            const SizedBox(height: 24),

            _SectionHeader('Manual Valuation (optional)'),
            const SizedBox(height: 8),
            const DisclaimerBanner(message: AppStrings.manualValuationExplainer),
            const SizedBox(height: 8),
            TextFormField(
              controller: _manualValuationController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Your Valuation'),
            ),
            const SizedBox(height: 32),

            FilledButton(
              onPressed: _isSaving ? null : _save,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: _isSaving
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(_isEditMode ? 'Save Changes' : 'Add Vehicle'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: AppColors.accent,
        letterSpacing: 0.3,
      ),
    );
  }
}

class _PhotoSection extends ConsumerWidget {
  final bool isEditMode;
  final String? vehicleId;
  final List<String> pendingPaths;
  final VoidCallback onAddCamera;
  final VoidCallback onAddGallery;
  final ValueChanged<String> onRemovePending;

  const _PhotoSection({
    required this.isEditMode,
    required this.vehicleId,
    required this.pendingPaths,
    required this.onAddCamera,
    required this.onAddGallery,
    required this.onRemovePending,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Widget> thumbnails = [];

    if (isEditMode && vehicleId != null) {
      final photosAsync = ref.watch(photosForVehicleProvider(vehicleId!));
      photosAsync.whenData((photos) {
        for (final photo in photos) {
          thumbnails.add(_PhotoThumb(
            filePath: photo.filePath,
            onRemove: () => ref.read(photoRepositoryProvider).removePhoto(photo),
          ));
        }
      });
    } else {
      for (final path in pendingPaths) {
        thumbnails.add(_PhotoThumb(
          filePath: path,
          onRemove: () => onRemovePending(path),
        ));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (thumbnails.isNotEmpty)
          SizedBox(
            height: 90,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: thumbnails
                  .map((t) => Padding(padding: const EdgeInsets.only(right: 8), child: t))
                  .toList(),
            ),
          ),
        if (thumbnails.isNotEmpty) const SizedBox(height: 8),
        Row(
          children: [
            OutlinedButton.icon(
              onPressed: onAddCamera,
              icon: const Icon(Icons.photo_camera_outlined, size: 18),
              label: const Text('Camera'),
            ),
            const SizedBox(width: 8),
            OutlinedButton.icon(
              onPressed: onAddGallery,
              icon: const Icon(Icons.photo_library_outlined, size: 18),
              label: const Text('Gallery'),
            ),
          ],
        ),
      ],
    );
  }
}

class _PhotoThumb extends StatelessWidget {
  final String filePath;
  final VoidCallback onRemove;

  const _PhotoThumb({required this.filePath, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.file(
            File(filePath),
            width: 90,
            height: 90,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stack) => Container(
              width: 90,
              height: 90,
              color: AppColors.surfaceRaised,
              child: const Icon(Icons.broken_image_outlined),
            ),
          ),
        ),
        Positioned(
          top: 2,
          right: 2,
          child: GestureDetector(
            onTap: onRemove,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.black54,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(2),
              child: const Icon(Icons.close, size: 14, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
