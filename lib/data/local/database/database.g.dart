// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $VehiclesTable extends Vehicles
    with TableInfo<$VehiclesTable, VehicleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehiclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _releaseYearMeta = const VerificationMeta(
    'releaseYear',
  );
  @override
  late final GeneratedColumn<int> releaseYear = GeneratedColumn<int>(
    'release_year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seriesMeta = const VerificationMeta('series');
  @override
  late final GeneratedColumn<String> series = GeneratedColumn<String>(
    'series',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemFormatMeta = const VerificationMeta(
    'itemFormat',
  );
  @override
  late final GeneratedColumn<String> itemFormat = GeneratedColumn<String>(
    'item_format',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conditionMeta = const VerificationMeta(
    'condition',
  );
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityOwnedMeta = const VerificationMeta(
    'quantityOwned',
  );
  @override
  late final GeneratedColumn<int> quantityOwned = GeneratedColumn<int>(
    'quantity_owned',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _manufacturerRepresentedMeta =
      const VerificationMeta('manufacturerRepresented');
  @override
  late final GeneratedColumn<String> manufacturerRepresented =
      GeneratedColumn<String>(
        'manufacturer_represented',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _scaleMeta = const VerificationMeta('scale');
  @override
  late final GeneratedColumn<String> scale = GeneratedColumn<String>(
    'scale',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _toyNumberMeta = const VerificationMeta(
    'toyNumber',
  );
  @override
  late final GeneratedColumn<String> toyNumber = GeneratedColumn<String>(
    'toy_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _collectorNumberMeta = const VerificationMeta(
    'collectorNumber',
  );
  @override
  late final GeneratedColumn<String> collectorNumber = GeneratedColumn<String>(
    'collector_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _upcBarcodeMeta = const VerificationMeta(
    'upcBarcode',
  );
  @override
  late final GeneratedColumn<String> upcBarcode = GeneratedColumn<String>(
    'upc_barcode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _baseCodeMeta = const VerificationMeta(
    'baseCode',
  );
  @override
  late final GeneratedColumn<String> baseCode = GeneratedColumn<String>(
    'base_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wheelTypeMeta = const VerificationMeta(
    'wheelType',
  );
  @override
  late final GeneratedColumn<String> wheelType = GeneratedColumn<String>(
    'wheel_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('mainline'),
  );
  static const VerificationMeta _purchasePriceMeta = const VerificationMeta(
    'purchasePrice',
  );
  @override
  late final GeneratedColumn<double> purchasePrice = GeneratedColumn<double>(
    'purchase_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<DateTime> purchaseDate = GeneratedColumn<DateTime>(
    'purchase_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _storageLocationMeta = const VerificationMeta(
    'storageLocation',
  );
  @override
  late final GeneratedColumn<String> storageLocation = GeneratedColumn<String>(
    'storage_location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _manualValuationMeta = const VerificationMeta(
    'manualValuation',
  );
  @override
  late final GeneratedColumn<double> manualValuation = GeneratedColumn<double>(
    'manual_valuation',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    releaseYear,
    series,
    color,
    itemFormat,
    condition,
    quantityOwned,
    manufacturerRepresented,
    scale,
    toyNumber,
    collectorNumber,
    upcBarcode,
    baseCode,
    wheelType,
    category,
    purchasePrice,
    purchaseDate,
    storageLocation,
    notes,
    isFavorite,
    manualValuation,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicles';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('release_year')) {
      context.handle(
        _releaseYearMeta,
        releaseYear.isAcceptableOrUnknown(
          data['release_year']!,
          _releaseYearMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_releaseYearMeta);
    }
    if (data.containsKey('series')) {
      context.handle(
        _seriesMeta,
        series.isAcceptableOrUnknown(data['series']!, _seriesMeta),
      );
    } else if (isInserting) {
      context.missing(_seriesMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('item_format')) {
      context.handle(
        _itemFormatMeta,
        itemFormat.isAcceptableOrUnknown(data['item_format']!, _itemFormatMeta),
      );
    } else if (isInserting) {
      context.missing(_itemFormatMeta);
    }
    if (data.containsKey('condition')) {
      context.handle(
        _conditionMeta,
        condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta),
      );
    } else if (isInserting) {
      context.missing(_conditionMeta);
    }
    if (data.containsKey('quantity_owned')) {
      context.handle(
        _quantityOwnedMeta,
        quantityOwned.isAcceptableOrUnknown(
          data['quantity_owned']!,
          _quantityOwnedMeta,
        ),
      );
    }
    if (data.containsKey('manufacturer_represented')) {
      context.handle(
        _manufacturerRepresentedMeta,
        manufacturerRepresented.isAcceptableOrUnknown(
          data['manufacturer_represented']!,
          _manufacturerRepresentedMeta,
        ),
      );
    }
    if (data.containsKey('scale')) {
      context.handle(
        _scaleMeta,
        scale.isAcceptableOrUnknown(data['scale']!, _scaleMeta),
      );
    }
    if (data.containsKey('toy_number')) {
      context.handle(
        _toyNumberMeta,
        toyNumber.isAcceptableOrUnknown(data['toy_number']!, _toyNumberMeta),
      );
    }
    if (data.containsKey('collector_number')) {
      context.handle(
        _collectorNumberMeta,
        collectorNumber.isAcceptableOrUnknown(
          data['collector_number']!,
          _collectorNumberMeta,
        ),
      );
    }
    if (data.containsKey('upc_barcode')) {
      context.handle(
        _upcBarcodeMeta,
        upcBarcode.isAcceptableOrUnknown(data['upc_barcode']!, _upcBarcodeMeta),
      );
    }
    if (data.containsKey('base_code')) {
      context.handle(
        _baseCodeMeta,
        baseCode.isAcceptableOrUnknown(data['base_code']!, _baseCodeMeta),
      );
    }
    if (data.containsKey('wheel_type')) {
      context.handle(
        _wheelTypeMeta,
        wheelType.isAcceptableOrUnknown(data['wheel_type']!, _wheelTypeMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('purchase_price')) {
      context.handle(
        _purchasePriceMeta,
        purchasePrice.isAcceptableOrUnknown(
          data['purchase_price']!,
          _purchasePriceMeta,
        ),
      );
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    }
    if (data.containsKey('storage_location')) {
      context.handle(
        _storageLocationMeta,
        storageLocation.isAcceptableOrUnknown(
          data['storage_location']!,
          _storageLocationMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('manual_valuation')) {
      context.handle(
        _manualValuationMeta,
        manualValuation.isAcceptableOrUnknown(
          data['manual_valuation']!,
          _manualValuationMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      releaseYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}release_year'],
      )!,
      series: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}series'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      )!,
      itemFormat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_format'],
      )!,
      condition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition'],
      )!,
      quantityOwned: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity_owned'],
      )!,
      manufacturerRepresented: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manufacturer_represented'],
      ),
      scale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scale'],
      ),
      toyNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}toy_number'],
      ),
      collectorNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collector_number'],
      ),
      upcBarcode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}upc_barcode'],
      ),
      baseCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}base_code'],
      ),
      wheelType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}wheel_type'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      purchasePrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}purchase_price'],
      ),
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}purchase_date'],
      ),
      storageLocation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}storage_location'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      manualValuation: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}manual_valuation'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $VehiclesTable createAlias(String alias) {
    return $VehiclesTable(attachedDatabase, alias);
  }
}

class VehicleRow extends DataClass implements Insertable<VehicleRow> {
  final String id;
  final String name;
  final int releaseYear;
  final String series;
  final String color;
  final String itemFormat;
  final String condition;
  final int quantityOwned;
  final String? manufacturerRepresented;
  final String? scale;
  final String? toyNumber;
  final String? collectorNumber;
  final String? upcBarcode;
  final String? baseCode;
  final String? wheelType;
  final String category;
  final double? purchasePrice;
  final DateTime? purchaseDate;
  final String? storageLocation;
  final String? notes;
  final bool isFavorite;
  final double? manualValuation;
  final DateTime createdAt;
  final DateTime updatedAt;
  const VehicleRow({
    required this.id,
    required this.name,
    required this.releaseYear,
    required this.series,
    required this.color,
    required this.itemFormat,
    required this.condition,
    required this.quantityOwned,
    this.manufacturerRepresented,
    this.scale,
    this.toyNumber,
    this.collectorNumber,
    this.upcBarcode,
    this.baseCode,
    this.wheelType,
    required this.category,
    this.purchasePrice,
    this.purchaseDate,
    this.storageLocation,
    this.notes,
    required this.isFavorite,
    this.manualValuation,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['release_year'] = Variable<int>(releaseYear);
    map['series'] = Variable<String>(series);
    map['color'] = Variable<String>(color);
    map['item_format'] = Variable<String>(itemFormat);
    map['condition'] = Variable<String>(condition);
    map['quantity_owned'] = Variable<int>(quantityOwned);
    if (!nullToAbsent || manufacturerRepresented != null) {
      map['manufacturer_represented'] = Variable<String>(
        manufacturerRepresented,
      );
    }
    if (!nullToAbsent || scale != null) {
      map['scale'] = Variable<String>(scale);
    }
    if (!nullToAbsent || toyNumber != null) {
      map['toy_number'] = Variable<String>(toyNumber);
    }
    if (!nullToAbsent || collectorNumber != null) {
      map['collector_number'] = Variable<String>(collectorNumber);
    }
    if (!nullToAbsent || upcBarcode != null) {
      map['upc_barcode'] = Variable<String>(upcBarcode);
    }
    if (!nullToAbsent || baseCode != null) {
      map['base_code'] = Variable<String>(baseCode);
    }
    if (!nullToAbsent || wheelType != null) {
      map['wheel_type'] = Variable<String>(wheelType);
    }
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || purchasePrice != null) {
      map['purchase_price'] = Variable<double>(purchasePrice);
    }
    if (!nullToAbsent || purchaseDate != null) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate);
    }
    if (!nullToAbsent || storageLocation != null) {
      map['storage_location'] = Variable<String>(storageLocation);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_favorite'] = Variable<bool>(isFavorite);
    if (!nullToAbsent || manualValuation != null) {
      map['manual_valuation'] = Variable<double>(manualValuation);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  VehiclesCompanion toCompanion(bool nullToAbsent) {
    return VehiclesCompanion(
      id: Value(id),
      name: Value(name),
      releaseYear: Value(releaseYear),
      series: Value(series),
      color: Value(color),
      itemFormat: Value(itemFormat),
      condition: Value(condition),
      quantityOwned: Value(quantityOwned),
      manufacturerRepresented: manufacturerRepresented == null && nullToAbsent
          ? const Value.absent()
          : Value(manufacturerRepresented),
      scale: scale == null && nullToAbsent
          ? const Value.absent()
          : Value(scale),
      toyNumber: toyNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(toyNumber),
      collectorNumber: collectorNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(collectorNumber),
      upcBarcode: upcBarcode == null && nullToAbsent
          ? const Value.absent()
          : Value(upcBarcode),
      baseCode: baseCode == null && nullToAbsent
          ? const Value.absent()
          : Value(baseCode),
      wheelType: wheelType == null && nullToAbsent
          ? const Value.absent()
          : Value(wheelType),
      category: Value(category),
      purchasePrice: purchasePrice == null && nullToAbsent
          ? const Value.absent()
          : Value(purchasePrice),
      purchaseDate: purchaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseDate),
      storageLocation: storageLocation == null && nullToAbsent
          ? const Value.absent()
          : Value(storageLocation),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isFavorite: Value(isFavorite),
      manualValuation: manualValuation == null && nullToAbsent
          ? const Value.absent()
          : Value(manualValuation),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory VehicleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      releaseYear: serializer.fromJson<int>(json['releaseYear']),
      series: serializer.fromJson<String>(json['series']),
      color: serializer.fromJson<String>(json['color']),
      itemFormat: serializer.fromJson<String>(json['itemFormat']),
      condition: serializer.fromJson<String>(json['condition']),
      quantityOwned: serializer.fromJson<int>(json['quantityOwned']),
      manufacturerRepresented: serializer.fromJson<String?>(
        json['manufacturerRepresented'],
      ),
      scale: serializer.fromJson<String?>(json['scale']),
      toyNumber: serializer.fromJson<String?>(json['toyNumber']),
      collectorNumber: serializer.fromJson<String?>(json['collectorNumber']),
      upcBarcode: serializer.fromJson<String?>(json['upcBarcode']),
      baseCode: serializer.fromJson<String?>(json['baseCode']),
      wheelType: serializer.fromJson<String?>(json['wheelType']),
      category: serializer.fromJson<String>(json['category']),
      purchasePrice: serializer.fromJson<double?>(json['purchasePrice']),
      purchaseDate: serializer.fromJson<DateTime?>(json['purchaseDate']),
      storageLocation: serializer.fromJson<String?>(json['storageLocation']),
      notes: serializer.fromJson<String?>(json['notes']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      manualValuation: serializer.fromJson<double?>(json['manualValuation']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'releaseYear': serializer.toJson<int>(releaseYear),
      'series': serializer.toJson<String>(series),
      'color': serializer.toJson<String>(color),
      'itemFormat': serializer.toJson<String>(itemFormat),
      'condition': serializer.toJson<String>(condition),
      'quantityOwned': serializer.toJson<int>(quantityOwned),
      'manufacturerRepresented': serializer.toJson<String?>(
        manufacturerRepresented,
      ),
      'scale': serializer.toJson<String?>(scale),
      'toyNumber': serializer.toJson<String?>(toyNumber),
      'collectorNumber': serializer.toJson<String?>(collectorNumber),
      'upcBarcode': serializer.toJson<String?>(upcBarcode),
      'baseCode': serializer.toJson<String?>(baseCode),
      'wheelType': serializer.toJson<String?>(wheelType),
      'category': serializer.toJson<String>(category),
      'purchasePrice': serializer.toJson<double?>(purchasePrice),
      'purchaseDate': serializer.toJson<DateTime?>(purchaseDate),
      'storageLocation': serializer.toJson<String?>(storageLocation),
      'notes': serializer.toJson<String?>(notes),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'manualValuation': serializer.toJson<double?>(manualValuation),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  VehicleRow copyWith({
    String? id,
    String? name,
    int? releaseYear,
    String? series,
    String? color,
    String? itemFormat,
    String? condition,
    int? quantityOwned,
    Value<String?> manufacturerRepresented = const Value.absent(),
    Value<String?> scale = const Value.absent(),
    Value<String?> toyNumber = const Value.absent(),
    Value<String?> collectorNumber = const Value.absent(),
    Value<String?> upcBarcode = const Value.absent(),
    Value<String?> baseCode = const Value.absent(),
    Value<String?> wheelType = const Value.absent(),
    String? category,
    Value<double?> purchasePrice = const Value.absent(),
    Value<DateTime?> purchaseDate = const Value.absent(),
    Value<String?> storageLocation = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isFavorite,
    Value<double?> manualValuation = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => VehicleRow(
    id: id ?? this.id,
    name: name ?? this.name,
    releaseYear: releaseYear ?? this.releaseYear,
    series: series ?? this.series,
    color: color ?? this.color,
    itemFormat: itemFormat ?? this.itemFormat,
    condition: condition ?? this.condition,
    quantityOwned: quantityOwned ?? this.quantityOwned,
    manufacturerRepresented: manufacturerRepresented.present
        ? manufacturerRepresented.value
        : this.manufacturerRepresented,
    scale: scale.present ? scale.value : this.scale,
    toyNumber: toyNumber.present ? toyNumber.value : this.toyNumber,
    collectorNumber: collectorNumber.present
        ? collectorNumber.value
        : this.collectorNumber,
    upcBarcode: upcBarcode.present ? upcBarcode.value : this.upcBarcode,
    baseCode: baseCode.present ? baseCode.value : this.baseCode,
    wheelType: wheelType.present ? wheelType.value : this.wheelType,
    category: category ?? this.category,
    purchasePrice: purchasePrice.present
        ? purchasePrice.value
        : this.purchasePrice,
    purchaseDate: purchaseDate.present ? purchaseDate.value : this.purchaseDate,
    storageLocation: storageLocation.present
        ? storageLocation.value
        : this.storageLocation,
    notes: notes.present ? notes.value : this.notes,
    isFavorite: isFavorite ?? this.isFavorite,
    manualValuation: manualValuation.present
        ? manualValuation.value
        : this.manualValuation,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  VehicleRow copyWithCompanion(VehiclesCompanion data) {
    return VehicleRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      releaseYear: data.releaseYear.present
          ? data.releaseYear.value
          : this.releaseYear,
      series: data.series.present ? data.series.value : this.series,
      color: data.color.present ? data.color.value : this.color,
      itemFormat: data.itemFormat.present
          ? data.itemFormat.value
          : this.itemFormat,
      condition: data.condition.present ? data.condition.value : this.condition,
      quantityOwned: data.quantityOwned.present
          ? data.quantityOwned.value
          : this.quantityOwned,
      manufacturerRepresented: data.manufacturerRepresented.present
          ? data.manufacturerRepresented.value
          : this.manufacturerRepresented,
      scale: data.scale.present ? data.scale.value : this.scale,
      toyNumber: data.toyNumber.present ? data.toyNumber.value : this.toyNumber,
      collectorNumber: data.collectorNumber.present
          ? data.collectorNumber.value
          : this.collectorNumber,
      upcBarcode: data.upcBarcode.present
          ? data.upcBarcode.value
          : this.upcBarcode,
      baseCode: data.baseCode.present ? data.baseCode.value : this.baseCode,
      wheelType: data.wheelType.present ? data.wheelType.value : this.wheelType,
      category: data.category.present ? data.category.value : this.category,
      purchasePrice: data.purchasePrice.present
          ? data.purchasePrice.value
          : this.purchasePrice,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      storageLocation: data.storageLocation.present
          ? data.storageLocation.value
          : this.storageLocation,
      notes: data.notes.present ? data.notes.value : this.notes,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      manualValuation: data.manualValuation.present
          ? data.manualValuation.value
          : this.manualValuation,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('releaseYear: $releaseYear, ')
          ..write('series: $series, ')
          ..write('color: $color, ')
          ..write('itemFormat: $itemFormat, ')
          ..write('condition: $condition, ')
          ..write('quantityOwned: $quantityOwned, ')
          ..write('manufacturerRepresented: $manufacturerRepresented, ')
          ..write('scale: $scale, ')
          ..write('toyNumber: $toyNumber, ')
          ..write('collectorNumber: $collectorNumber, ')
          ..write('upcBarcode: $upcBarcode, ')
          ..write('baseCode: $baseCode, ')
          ..write('wheelType: $wheelType, ')
          ..write('category: $category, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('storageLocation: $storageLocation, ')
          ..write('notes: $notes, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('manualValuation: $manualValuation, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    releaseYear,
    series,
    color,
    itemFormat,
    condition,
    quantityOwned,
    manufacturerRepresented,
    scale,
    toyNumber,
    collectorNumber,
    upcBarcode,
    baseCode,
    wheelType,
    category,
    purchasePrice,
    purchaseDate,
    storageLocation,
    notes,
    isFavorite,
    manualValuation,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.releaseYear == this.releaseYear &&
          other.series == this.series &&
          other.color == this.color &&
          other.itemFormat == this.itemFormat &&
          other.condition == this.condition &&
          other.quantityOwned == this.quantityOwned &&
          other.manufacturerRepresented == this.manufacturerRepresented &&
          other.scale == this.scale &&
          other.toyNumber == this.toyNumber &&
          other.collectorNumber == this.collectorNumber &&
          other.upcBarcode == this.upcBarcode &&
          other.baseCode == this.baseCode &&
          other.wheelType == this.wheelType &&
          other.category == this.category &&
          other.purchasePrice == this.purchasePrice &&
          other.purchaseDate == this.purchaseDate &&
          other.storageLocation == this.storageLocation &&
          other.notes == this.notes &&
          other.isFavorite == this.isFavorite &&
          other.manualValuation == this.manualValuation &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class VehiclesCompanion extends UpdateCompanion<VehicleRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> releaseYear;
  final Value<String> series;
  final Value<String> color;
  final Value<String> itemFormat;
  final Value<String> condition;
  final Value<int> quantityOwned;
  final Value<String?> manufacturerRepresented;
  final Value<String?> scale;
  final Value<String?> toyNumber;
  final Value<String?> collectorNumber;
  final Value<String?> upcBarcode;
  final Value<String?> baseCode;
  final Value<String?> wheelType;
  final Value<String> category;
  final Value<double?> purchasePrice;
  final Value<DateTime?> purchaseDate;
  final Value<String?> storageLocation;
  final Value<String?> notes;
  final Value<bool> isFavorite;
  final Value<double?> manualValuation;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const VehiclesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.releaseYear = const Value.absent(),
    this.series = const Value.absent(),
    this.color = const Value.absent(),
    this.itemFormat = const Value.absent(),
    this.condition = const Value.absent(),
    this.quantityOwned = const Value.absent(),
    this.manufacturerRepresented = const Value.absent(),
    this.scale = const Value.absent(),
    this.toyNumber = const Value.absent(),
    this.collectorNumber = const Value.absent(),
    this.upcBarcode = const Value.absent(),
    this.baseCode = const Value.absent(),
    this.wheelType = const Value.absent(),
    this.category = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.storageLocation = const Value.absent(),
    this.notes = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.manualValuation = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehiclesCompanion.insert({
    required String id,
    required String name,
    required int releaseYear,
    required String series,
    required String color,
    required String itemFormat,
    required String condition,
    this.quantityOwned = const Value.absent(),
    this.manufacturerRepresented = const Value.absent(),
    this.scale = const Value.absent(),
    this.toyNumber = const Value.absent(),
    this.collectorNumber = const Value.absent(),
    this.upcBarcode = const Value.absent(),
    this.baseCode = const Value.absent(),
    this.wheelType = const Value.absent(),
    this.category = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.storageLocation = const Value.absent(),
    this.notes = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.manualValuation = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       releaseYear = Value(releaseYear),
       series = Value(series),
       color = Value(color),
       itemFormat = Value(itemFormat),
       condition = Value(condition),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<VehicleRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? releaseYear,
    Expression<String>? series,
    Expression<String>? color,
    Expression<String>? itemFormat,
    Expression<String>? condition,
    Expression<int>? quantityOwned,
    Expression<String>? manufacturerRepresented,
    Expression<String>? scale,
    Expression<String>? toyNumber,
    Expression<String>? collectorNumber,
    Expression<String>? upcBarcode,
    Expression<String>? baseCode,
    Expression<String>? wheelType,
    Expression<String>? category,
    Expression<double>? purchasePrice,
    Expression<DateTime>? purchaseDate,
    Expression<String>? storageLocation,
    Expression<String>? notes,
    Expression<bool>? isFavorite,
    Expression<double>? manualValuation,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (releaseYear != null) 'release_year': releaseYear,
      if (series != null) 'series': series,
      if (color != null) 'color': color,
      if (itemFormat != null) 'item_format': itemFormat,
      if (condition != null) 'condition': condition,
      if (quantityOwned != null) 'quantity_owned': quantityOwned,
      if (manufacturerRepresented != null)
        'manufacturer_represented': manufacturerRepresented,
      if (scale != null) 'scale': scale,
      if (toyNumber != null) 'toy_number': toyNumber,
      if (collectorNumber != null) 'collector_number': collectorNumber,
      if (upcBarcode != null) 'upc_barcode': upcBarcode,
      if (baseCode != null) 'base_code': baseCode,
      if (wheelType != null) 'wheel_type': wheelType,
      if (category != null) 'category': category,
      if (purchasePrice != null) 'purchase_price': purchasePrice,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (storageLocation != null) 'storage_location': storageLocation,
      if (notes != null) 'notes': notes,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (manualValuation != null) 'manual_valuation': manualValuation,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehiclesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? releaseYear,
    Value<String>? series,
    Value<String>? color,
    Value<String>? itemFormat,
    Value<String>? condition,
    Value<int>? quantityOwned,
    Value<String?>? manufacturerRepresented,
    Value<String?>? scale,
    Value<String?>? toyNumber,
    Value<String?>? collectorNumber,
    Value<String?>? upcBarcode,
    Value<String?>? baseCode,
    Value<String?>? wheelType,
    Value<String>? category,
    Value<double?>? purchasePrice,
    Value<DateTime?>? purchaseDate,
    Value<String?>? storageLocation,
    Value<String?>? notes,
    Value<bool>? isFavorite,
    Value<double?>? manualValuation,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return VehiclesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      releaseYear: releaseYear ?? this.releaseYear,
      series: series ?? this.series,
      color: color ?? this.color,
      itemFormat: itemFormat ?? this.itemFormat,
      condition: condition ?? this.condition,
      quantityOwned: quantityOwned ?? this.quantityOwned,
      manufacturerRepresented:
          manufacturerRepresented ?? this.manufacturerRepresented,
      scale: scale ?? this.scale,
      toyNumber: toyNumber ?? this.toyNumber,
      collectorNumber: collectorNumber ?? this.collectorNumber,
      upcBarcode: upcBarcode ?? this.upcBarcode,
      baseCode: baseCode ?? this.baseCode,
      wheelType: wheelType ?? this.wheelType,
      category: category ?? this.category,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      storageLocation: storageLocation ?? this.storageLocation,
      notes: notes ?? this.notes,
      isFavorite: isFavorite ?? this.isFavorite,
      manualValuation: manualValuation ?? this.manualValuation,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (releaseYear.present) {
      map['release_year'] = Variable<int>(releaseYear.value);
    }
    if (series.present) {
      map['series'] = Variable<String>(series.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (itemFormat.present) {
      map['item_format'] = Variable<String>(itemFormat.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (quantityOwned.present) {
      map['quantity_owned'] = Variable<int>(quantityOwned.value);
    }
    if (manufacturerRepresented.present) {
      map['manufacturer_represented'] = Variable<String>(
        manufacturerRepresented.value,
      );
    }
    if (scale.present) {
      map['scale'] = Variable<String>(scale.value);
    }
    if (toyNumber.present) {
      map['toy_number'] = Variable<String>(toyNumber.value);
    }
    if (collectorNumber.present) {
      map['collector_number'] = Variable<String>(collectorNumber.value);
    }
    if (upcBarcode.present) {
      map['upc_barcode'] = Variable<String>(upcBarcode.value);
    }
    if (baseCode.present) {
      map['base_code'] = Variable<String>(baseCode.value);
    }
    if (wheelType.present) {
      map['wheel_type'] = Variable<String>(wheelType.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (purchasePrice.present) {
      map['purchase_price'] = Variable<double>(purchasePrice.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate.value);
    }
    if (storageLocation.present) {
      map['storage_location'] = Variable<String>(storageLocation.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (manualValuation.present) {
      map['manual_valuation'] = Variable<double>(manualValuation.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehiclesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('releaseYear: $releaseYear, ')
          ..write('series: $series, ')
          ..write('color: $color, ')
          ..write('itemFormat: $itemFormat, ')
          ..write('condition: $condition, ')
          ..write('quantityOwned: $quantityOwned, ')
          ..write('manufacturerRepresented: $manufacturerRepresented, ')
          ..write('scale: $scale, ')
          ..write('toyNumber: $toyNumber, ')
          ..write('collectorNumber: $collectorNumber, ')
          ..write('upcBarcode: $upcBarcode, ')
          ..write('baseCode: $baseCode, ')
          ..write('wheelType: $wheelType, ')
          ..write('category: $category, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('storageLocation: $storageLocation, ')
          ..write('notes: $notes, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('manualValuation: $manualValuation, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VehiclePhotosTable extends VehiclePhotos
    with TableInfo<$VehiclePhotosTable, VehiclePhotoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehiclePhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, vehicleId, filePath, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicle_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehiclePhotoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehiclePhotoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehiclePhotoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $VehiclePhotosTable createAlias(String alias) {
    return $VehiclePhotosTable(attachedDatabase, alias);
  }
}

class VehiclePhotoRow extends DataClass implements Insertable<VehiclePhotoRow> {
  final String id;
  final String vehicleId;
  final String filePath;
  final int sortOrder;
  const VehiclePhotoRow({
    required this.id,
    required this.vehicleId,
    required this.filePath,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['file_path'] = Variable<String>(filePath);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  VehiclePhotosCompanion toCompanion(bool nullToAbsent) {
    return VehiclePhotosCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      filePath: Value(filePath),
      sortOrder: Value(sortOrder),
    );
  }

  factory VehiclePhotoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehiclePhotoRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      filePath: serializer.fromJson<String>(json['filePath']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'filePath': serializer.toJson<String>(filePath),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  VehiclePhotoRow copyWith({
    String? id,
    String? vehicleId,
    String? filePath,
    int? sortOrder,
  }) => VehiclePhotoRow(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    filePath: filePath ?? this.filePath,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  VehiclePhotoRow copyWithCompanion(VehiclePhotosCompanion data) {
    return VehiclePhotoRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehiclePhotoRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('filePath: $filePath, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, vehicleId, filePath, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehiclePhotoRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.filePath == this.filePath &&
          other.sortOrder == this.sortOrder);
}

class VehiclePhotosCompanion extends UpdateCompanion<VehiclePhotoRow> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String> filePath;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const VehiclePhotosCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.filePath = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehiclePhotosCompanion.insert({
    required String id,
    required String vehicleId,
    required String filePath,
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       filePath = Value(filePath);
  static Insertable<VehiclePhotoRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? filePath,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (filePath != null) 'file_path': filePath,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehiclePhotosCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String>? filePath,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return VehiclePhotosCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      filePath: filePath ?? this.filePath,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehiclePhotosCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('filePath: $filePath, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PricingHistoryEntriesTable extends PricingHistoryEntries
    with TableInfo<$PricingHistoryEntriesTable, PricingHistoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PricingHistoryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _lowEstimateMeta = const VerificationMeta(
    'lowEstimate',
  );
  @override
  late final GeneratedColumn<double> lowEstimate = GeneratedColumn<double>(
    'low_estimate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _averageEstimateMeta = const VerificationMeta(
    'averageEstimate',
  );
  @override
  late final GeneratedColumn<double> averageEstimate = GeneratedColumn<double>(
    'average_estimate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medianEstimateMeta = const VerificationMeta(
    'medianEstimate',
  );
  @override
  late final GeneratedColumn<double> medianEstimate = GeneratedColumn<double>(
    'median_estimate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _highEstimateMeta = const VerificationMeta(
    'highEstimate',
  );
  @override
  late final GeneratedColumn<double> highEstimate = GeneratedColumn<double>(
    'high_estimate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<String> confidence = GeneratedColumn<String>(
    'confidence',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sampleSizeMeta = const VerificationMeta(
    'sampleSize',
  );
  @override
  late final GeneratedColumn<int> sampleSize = GeneratedColumn<int>(
    'sample_size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeListingCountMeta =
      const VerificationMeta('activeListingCount');
  @override
  late final GeneratedColumn<int> activeListingCount = GeneratedColumn<int>(
    'active_listing_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    lowEstimate,
    averageEstimate,
    medianEstimate,
    highEstimate,
    currency,
    source,
    confidence,
    sampleSize,
    activeListingCount,
    notes,
    recordedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pricing_history_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<PricingHistoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('low_estimate')) {
      context.handle(
        _lowEstimateMeta,
        lowEstimate.isAcceptableOrUnknown(
          data['low_estimate']!,
          _lowEstimateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lowEstimateMeta);
    }
    if (data.containsKey('average_estimate')) {
      context.handle(
        _averageEstimateMeta,
        averageEstimate.isAcceptableOrUnknown(
          data['average_estimate']!,
          _averageEstimateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_averageEstimateMeta);
    }
    if (data.containsKey('median_estimate')) {
      context.handle(
        _medianEstimateMeta,
        medianEstimate.isAcceptableOrUnknown(
          data['median_estimate']!,
          _medianEstimateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medianEstimateMeta);
    }
    if (data.containsKey('high_estimate')) {
      context.handle(
        _highEstimateMeta,
        highEstimate.isAcceptableOrUnknown(
          data['high_estimate']!,
          _highEstimateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_highEstimateMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    } else if (isInserting) {
      context.missing(_confidenceMeta);
    }
    if (data.containsKey('sample_size')) {
      context.handle(
        _sampleSizeMeta,
        sampleSize.isAcceptableOrUnknown(data['sample_size']!, _sampleSizeMeta),
      );
    } else if (isInserting) {
      context.missing(_sampleSizeMeta);
    }
    if (data.containsKey('active_listing_count')) {
      context.handle(
        _activeListingCountMeta,
        activeListingCount.isAcceptableOrUnknown(
          data['active_listing_count']!,
          _activeListingCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activeListingCountMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PricingHistoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PricingHistoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      lowEstimate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}low_estimate'],
      )!,
      averageEstimate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}average_estimate'],
      )!,
      medianEstimate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}median_estimate'],
      )!,
      highEstimate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}high_estimate'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confidence'],
      )!,
      sampleSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sample_size'],
      )!,
      activeListingCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}active_listing_count'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
    );
  }

  @override
  $PricingHistoryEntriesTable createAlias(String alias) {
    return $PricingHistoryEntriesTable(attachedDatabase, alias);
  }
}

class PricingHistoryRow extends DataClass
    implements Insertable<PricingHistoryRow> {
  final String id;
  final String vehicleId;
  final double lowEstimate;
  final double averageEstimate;
  final double medianEstimate;
  final double highEstimate;
  final String currency;
  final String source;
  final String confidence;
  final int sampleSize;
  final int activeListingCount;
  final String? notes;
  final DateTime recordedAt;
  const PricingHistoryRow({
    required this.id,
    required this.vehicleId,
    required this.lowEstimate,
    required this.averageEstimate,
    required this.medianEstimate,
    required this.highEstimate,
    required this.currency,
    required this.source,
    required this.confidence,
    required this.sampleSize,
    required this.activeListingCount,
    this.notes,
    required this.recordedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['low_estimate'] = Variable<double>(lowEstimate);
    map['average_estimate'] = Variable<double>(averageEstimate);
    map['median_estimate'] = Variable<double>(medianEstimate);
    map['high_estimate'] = Variable<double>(highEstimate);
    map['currency'] = Variable<String>(currency);
    map['source'] = Variable<String>(source);
    map['confidence'] = Variable<String>(confidence);
    map['sample_size'] = Variable<int>(sampleSize);
    map['active_listing_count'] = Variable<int>(activeListingCount);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    return map;
  }

  PricingHistoryEntriesCompanion toCompanion(bool nullToAbsent) {
    return PricingHistoryEntriesCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      lowEstimate: Value(lowEstimate),
      averageEstimate: Value(averageEstimate),
      medianEstimate: Value(medianEstimate),
      highEstimate: Value(highEstimate),
      currency: Value(currency),
      source: Value(source),
      confidence: Value(confidence),
      sampleSize: Value(sampleSize),
      activeListingCount: Value(activeListingCount),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      recordedAt: Value(recordedAt),
    );
  }

  factory PricingHistoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PricingHistoryRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      lowEstimate: serializer.fromJson<double>(json['lowEstimate']),
      averageEstimate: serializer.fromJson<double>(json['averageEstimate']),
      medianEstimate: serializer.fromJson<double>(json['medianEstimate']),
      highEstimate: serializer.fromJson<double>(json['highEstimate']),
      currency: serializer.fromJson<String>(json['currency']),
      source: serializer.fromJson<String>(json['source']),
      confidence: serializer.fromJson<String>(json['confidence']),
      sampleSize: serializer.fromJson<int>(json['sampleSize']),
      activeListingCount: serializer.fromJson<int>(json['activeListingCount']),
      notes: serializer.fromJson<String?>(json['notes']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'lowEstimate': serializer.toJson<double>(lowEstimate),
      'averageEstimate': serializer.toJson<double>(averageEstimate),
      'medianEstimate': serializer.toJson<double>(medianEstimate),
      'highEstimate': serializer.toJson<double>(highEstimate),
      'currency': serializer.toJson<String>(currency),
      'source': serializer.toJson<String>(source),
      'confidence': serializer.toJson<String>(confidence),
      'sampleSize': serializer.toJson<int>(sampleSize),
      'activeListingCount': serializer.toJson<int>(activeListingCount),
      'notes': serializer.toJson<String?>(notes),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
    };
  }

  PricingHistoryRow copyWith({
    String? id,
    String? vehicleId,
    double? lowEstimate,
    double? averageEstimate,
    double? medianEstimate,
    double? highEstimate,
    String? currency,
    String? source,
    String? confidence,
    int? sampleSize,
    int? activeListingCount,
    Value<String?> notes = const Value.absent(),
    DateTime? recordedAt,
  }) => PricingHistoryRow(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    lowEstimate: lowEstimate ?? this.lowEstimate,
    averageEstimate: averageEstimate ?? this.averageEstimate,
    medianEstimate: medianEstimate ?? this.medianEstimate,
    highEstimate: highEstimate ?? this.highEstimate,
    currency: currency ?? this.currency,
    source: source ?? this.source,
    confidence: confidence ?? this.confidence,
    sampleSize: sampleSize ?? this.sampleSize,
    activeListingCount: activeListingCount ?? this.activeListingCount,
    notes: notes.present ? notes.value : this.notes,
    recordedAt: recordedAt ?? this.recordedAt,
  );
  PricingHistoryRow copyWithCompanion(PricingHistoryEntriesCompanion data) {
    return PricingHistoryRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      lowEstimate: data.lowEstimate.present
          ? data.lowEstimate.value
          : this.lowEstimate,
      averageEstimate: data.averageEstimate.present
          ? data.averageEstimate.value
          : this.averageEstimate,
      medianEstimate: data.medianEstimate.present
          ? data.medianEstimate.value
          : this.medianEstimate,
      highEstimate: data.highEstimate.present
          ? data.highEstimate.value
          : this.highEstimate,
      currency: data.currency.present ? data.currency.value : this.currency,
      source: data.source.present ? data.source.value : this.source,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      sampleSize: data.sampleSize.present
          ? data.sampleSize.value
          : this.sampleSize,
      activeListingCount: data.activeListingCount.present
          ? data.activeListingCount.value
          : this.activeListingCount,
      notes: data.notes.present ? data.notes.value : this.notes,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PricingHistoryRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('lowEstimate: $lowEstimate, ')
          ..write('averageEstimate: $averageEstimate, ')
          ..write('medianEstimate: $medianEstimate, ')
          ..write('highEstimate: $highEstimate, ')
          ..write('currency: $currency, ')
          ..write('source: $source, ')
          ..write('confidence: $confidence, ')
          ..write('sampleSize: $sampleSize, ')
          ..write('activeListingCount: $activeListingCount, ')
          ..write('notes: $notes, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    lowEstimate,
    averageEstimate,
    medianEstimate,
    highEstimate,
    currency,
    source,
    confidence,
    sampleSize,
    activeListingCount,
    notes,
    recordedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PricingHistoryRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.lowEstimate == this.lowEstimate &&
          other.averageEstimate == this.averageEstimate &&
          other.medianEstimate == this.medianEstimate &&
          other.highEstimate == this.highEstimate &&
          other.currency == this.currency &&
          other.source == this.source &&
          other.confidence == this.confidence &&
          other.sampleSize == this.sampleSize &&
          other.activeListingCount == this.activeListingCount &&
          other.notes == this.notes &&
          other.recordedAt == this.recordedAt);
}

class PricingHistoryEntriesCompanion
    extends UpdateCompanion<PricingHistoryRow> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<double> lowEstimate;
  final Value<double> averageEstimate;
  final Value<double> medianEstimate;
  final Value<double> highEstimate;
  final Value<String> currency;
  final Value<String> source;
  final Value<String> confidence;
  final Value<int> sampleSize;
  final Value<int> activeListingCount;
  final Value<String?> notes;
  final Value<DateTime> recordedAt;
  final Value<int> rowid;
  const PricingHistoryEntriesCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.lowEstimate = const Value.absent(),
    this.averageEstimate = const Value.absent(),
    this.medianEstimate = const Value.absent(),
    this.highEstimate = const Value.absent(),
    this.currency = const Value.absent(),
    this.source = const Value.absent(),
    this.confidence = const Value.absent(),
    this.sampleSize = const Value.absent(),
    this.activeListingCount = const Value.absent(),
    this.notes = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PricingHistoryEntriesCompanion.insert({
    required String id,
    required String vehicleId,
    required double lowEstimate,
    required double averageEstimate,
    required double medianEstimate,
    required double highEstimate,
    required String currency,
    required String source,
    required String confidence,
    required int sampleSize,
    required int activeListingCount,
    this.notes = const Value.absent(),
    required DateTime recordedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       lowEstimate = Value(lowEstimate),
       averageEstimate = Value(averageEstimate),
       medianEstimate = Value(medianEstimate),
       highEstimate = Value(highEstimate),
       currency = Value(currency),
       source = Value(source),
       confidence = Value(confidence),
       sampleSize = Value(sampleSize),
       activeListingCount = Value(activeListingCount),
       recordedAt = Value(recordedAt);
  static Insertable<PricingHistoryRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<double>? lowEstimate,
    Expression<double>? averageEstimate,
    Expression<double>? medianEstimate,
    Expression<double>? highEstimate,
    Expression<String>? currency,
    Expression<String>? source,
    Expression<String>? confidence,
    Expression<int>? sampleSize,
    Expression<int>? activeListingCount,
    Expression<String>? notes,
    Expression<DateTime>? recordedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (lowEstimate != null) 'low_estimate': lowEstimate,
      if (averageEstimate != null) 'average_estimate': averageEstimate,
      if (medianEstimate != null) 'median_estimate': medianEstimate,
      if (highEstimate != null) 'high_estimate': highEstimate,
      if (currency != null) 'currency': currency,
      if (source != null) 'source': source,
      if (confidence != null) 'confidence': confidence,
      if (sampleSize != null) 'sample_size': sampleSize,
      if (activeListingCount != null)
        'active_listing_count': activeListingCount,
      if (notes != null) 'notes': notes,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PricingHistoryEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<double>? lowEstimate,
    Value<double>? averageEstimate,
    Value<double>? medianEstimate,
    Value<double>? highEstimate,
    Value<String>? currency,
    Value<String>? source,
    Value<String>? confidence,
    Value<int>? sampleSize,
    Value<int>? activeListingCount,
    Value<String?>? notes,
    Value<DateTime>? recordedAt,
    Value<int>? rowid,
  }) {
    return PricingHistoryEntriesCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      lowEstimate: lowEstimate ?? this.lowEstimate,
      averageEstimate: averageEstimate ?? this.averageEstimate,
      medianEstimate: medianEstimate ?? this.medianEstimate,
      highEstimate: highEstimate ?? this.highEstimate,
      currency: currency ?? this.currency,
      source: source ?? this.source,
      confidence: confidence ?? this.confidence,
      sampleSize: sampleSize ?? this.sampleSize,
      activeListingCount: activeListingCount ?? this.activeListingCount,
      notes: notes ?? this.notes,
      recordedAt: recordedAt ?? this.recordedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (lowEstimate.present) {
      map['low_estimate'] = Variable<double>(lowEstimate.value);
    }
    if (averageEstimate.present) {
      map['average_estimate'] = Variable<double>(averageEstimate.value);
    }
    if (medianEstimate.present) {
      map['median_estimate'] = Variable<double>(medianEstimate.value);
    }
    if (highEstimate.present) {
      map['high_estimate'] = Variable<double>(highEstimate.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<String>(confidence.value);
    }
    if (sampleSize.present) {
      map['sample_size'] = Variable<int>(sampleSize.value);
    }
    if (activeListingCount.present) {
      map['active_listing_count'] = Variable<int>(activeListingCount.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PricingHistoryEntriesCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('lowEstimate: $lowEstimate, ')
          ..write('averageEstimate: $averageEstimate, ')
          ..write('medianEstimate: $medianEstimate, ')
          ..write('highEstimate: $highEstimate, ')
          ..write('currency: $currency, ')
          ..write('source: $source, ')
          ..write('confidence: $confidence, ')
          ..write('sampleSize: $sampleSize, ')
          ..write('activeListingCount: $activeListingCount, ')
          ..write('notes: $notes, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $VehiclesTable vehicles = $VehiclesTable(this);
  late final $VehiclePhotosTable vehiclePhotos = $VehiclePhotosTable(this);
  late final $PricingHistoryEntriesTable pricingHistoryEntries =
      $PricingHistoryEntriesTable(this);
  late final VehicleDao vehicleDao = VehicleDao(this as AppDatabase);
  late final PhotoDao photoDao = PhotoDao(this as AppDatabase);
  late final PricingDao pricingDao = PricingDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    vehicles,
    vehiclePhotos,
    pricingHistoryEntries,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('vehicle_photos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('pricing_history_entries', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$VehiclesTableCreateCompanionBuilder =
    VehiclesCompanion Function({
      required String id,
      required String name,
      required int releaseYear,
      required String series,
      required String color,
      required String itemFormat,
      required String condition,
      Value<int> quantityOwned,
      Value<String?> manufacturerRepresented,
      Value<String?> scale,
      Value<String?> toyNumber,
      Value<String?> collectorNumber,
      Value<String?> upcBarcode,
      Value<String?> baseCode,
      Value<String?> wheelType,
      Value<String> category,
      Value<double?> purchasePrice,
      Value<DateTime?> purchaseDate,
      Value<String?> storageLocation,
      Value<String?> notes,
      Value<bool> isFavorite,
      Value<double?> manualValuation,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$VehiclesTableUpdateCompanionBuilder =
    VehiclesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> releaseYear,
      Value<String> series,
      Value<String> color,
      Value<String> itemFormat,
      Value<String> condition,
      Value<int> quantityOwned,
      Value<String?> manufacturerRepresented,
      Value<String?> scale,
      Value<String?> toyNumber,
      Value<String?> collectorNumber,
      Value<String?> upcBarcode,
      Value<String?> baseCode,
      Value<String?> wheelType,
      Value<String> category,
      Value<double?> purchasePrice,
      Value<DateTime?> purchaseDate,
      Value<String?> storageLocation,
      Value<String?> notes,
      Value<bool> isFavorite,
      Value<double?> manualValuation,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$VehiclesTableReferences
    extends BaseReferences<_$AppDatabase, $VehiclesTable, VehicleRow> {
  $$VehiclesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VehiclePhotosTable, List<VehiclePhotoRow>>
  _vehiclePhotosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.vehiclePhotos,
    aliasName: $_aliasNameGenerator(db.vehicles.id, db.vehiclePhotos.vehicleId),
  );

  $$VehiclePhotosTableProcessedTableManager get vehiclePhotosRefs {
    final manager = $$VehiclePhotosTableTableManager(
      $_db,
      $_db.vehiclePhotos,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_vehiclePhotosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $PricingHistoryEntriesTable,
    List<PricingHistoryRow>
  >
  _pricingHistoryEntriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.pricingHistoryEntries,
        aliasName: $_aliasNameGenerator(
          db.vehicles.id,
          db.pricingHistoryEntries.vehicleId,
        ),
      );

  $$PricingHistoryEntriesTableProcessedTableManager
  get pricingHistoryEntriesRefs {
    final manager = $$PricingHistoryEntriesTableTableManager(
      $_db,
      $_db.pricingHistoryEntries,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _pricingHistoryEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VehiclesTableFilterComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get releaseYear => $composableBuilder(
    column: $table.releaseYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get series => $composableBuilder(
    column: $table.series,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemFormat => $composableBuilder(
    column: $table.itemFormat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantityOwned => $composableBuilder(
    column: $table.quantityOwned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manufacturerRepresented => $composableBuilder(
    column: $table.manufacturerRepresented,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scale => $composableBuilder(
    column: $table.scale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toyNumber => $composableBuilder(
    column: $table.toyNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get collectorNumber => $composableBuilder(
    column: $table.collectorNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get upcBarcode => $composableBuilder(
    column: $table.upcBarcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get baseCode => $composableBuilder(
    column: $table.baseCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get wheelType => $composableBuilder(
    column: $table.wheelType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storageLocation => $composableBuilder(
    column: $table.storageLocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get manualValuation => $composableBuilder(
    column: $table.manualValuation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> vehiclePhotosRefs(
    Expression<bool> Function($$VehiclePhotosTableFilterComposer f) f,
  ) {
    final $$VehiclePhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehiclePhotos,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclePhotosTableFilterComposer(
            $db: $db,
            $table: $db.vehiclePhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pricingHistoryEntriesRefs(
    Expression<bool> Function($$PricingHistoryEntriesTableFilterComposer f) f,
  ) {
    final $$PricingHistoryEntriesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.pricingHistoryEntries,
          getReferencedColumn: (t) => t.vehicleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PricingHistoryEntriesTableFilterComposer(
                $db: $db,
                $table: $db.pricingHistoryEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$VehiclesTableOrderingComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get releaseYear => $composableBuilder(
    column: $table.releaseYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get series => $composableBuilder(
    column: $table.series,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemFormat => $composableBuilder(
    column: $table.itemFormat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantityOwned => $composableBuilder(
    column: $table.quantityOwned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manufacturerRepresented => $composableBuilder(
    column: $table.manufacturerRepresented,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scale => $composableBuilder(
    column: $table.scale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toyNumber => $composableBuilder(
    column: $table.toyNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get collectorNumber => $composableBuilder(
    column: $table.collectorNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get upcBarcode => $composableBuilder(
    column: $table.upcBarcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get baseCode => $composableBuilder(
    column: $table.baseCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get wheelType => $composableBuilder(
    column: $table.wheelType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storageLocation => $composableBuilder(
    column: $table.storageLocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get manualValuation => $composableBuilder(
    column: $table.manualValuation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VehiclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get releaseYear => $composableBuilder(
    column: $table.releaseYear,
    builder: (column) => column,
  );

  GeneratedColumn<String> get series =>
      $composableBuilder(column: $table.series, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get itemFormat => $composableBuilder(
    column: $table.itemFormat,
    builder: (column) => column,
  );

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<int> get quantityOwned => $composableBuilder(
    column: $table.quantityOwned,
    builder: (column) => column,
  );

  GeneratedColumn<String> get manufacturerRepresented => $composableBuilder(
    column: $table.manufacturerRepresented,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scale =>
      $composableBuilder(column: $table.scale, builder: (column) => column);

  GeneratedColumn<String> get toyNumber =>
      $composableBuilder(column: $table.toyNumber, builder: (column) => column);

  GeneratedColumn<String> get collectorNumber => $composableBuilder(
    column: $table.collectorNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get upcBarcode => $composableBuilder(
    column: $table.upcBarcode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get baseCode =>
      $composableBuilder(column: $table.baseCode, builder: (column) => column);

  GeneratedColumn<String> get wheelType =>
      $composableBuilder(column: $table.wheelType, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get storageLocation => $composableBuilder(
    column: $table.storageLocation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<double> get manualValuation => $composableBuilder(
    column: $table.manualValuation,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> vehiclePhotosRefs<T extends Object>(
    Expression<T> Function($$VehiclePhotosTableAnnotationComposer a) f,
  ) {
    final $$VehiclePhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vehiclePhotos,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclePhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.vehiclePhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pricingHistoryEntriesRefs<T extends Object>(
    Expression<T> Function($$PricingHistoryEntriesTableAnnotationComposer a) f,
  ) {
    final $$PricingHistoryEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.pricingHistoryEntries,
          getReferencedColumn: (t) => t.vehicleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PricingHistoryEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.pricingHistoryEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$VehiclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehiclesTable,
          VehicleRow,
          $$VehiclesTableFilterComposer,
          $$VehiclesTableOrderingComposer,
          $$VehiclesTableAnnotationComposer,
          $$VehiclesTableCreateCompanionBuilder,
          $$VehiclesTableUpdateCompanionBuilder,
          (VehicleRow, $$VehiclesTableReferences),
          VehicleRow,
          PrefetchHooks Function({
            bool vehiclePhotosRefs,
            bool pricingHistoryEntriesRefs,
          })
        > {
  $$VehiclesTableTableManager(_$AppDatabase db, $VehiclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehiclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehiclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehiclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> releaseYear = const Value.absent(),
                Value<String> series = const Value.absent(),
                Value<String> color = const Value.absent(),
                Value<String> itemFormat = const Value.absent(),
                Value<String> condition = const Value.absent(),
                Value<int> quantityOwned = const Value.absent(),
                Value<String?> manufacturerRepresented = const Value.absent(),
                Value<String?> scale = const Value.absent(),
                Value<String?> toyNumber = const Value.absent(),
                Value<String?> collectorNumber = const Value.absent(),
                Value<String?> upcBarcode = const Value.absent(),
                Value<String?> baseCode = const Value.absent(),
                Value<String?> wheelType = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<double?> purchasePrice = const Value.absent(),
                Value<DateTime?> purchaseDate = const Value.absent(),
                Value<String?> storageLocation = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<double?> manualValuation = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehiclesCompanion(
                id: id,
                name: name,
                releaseYear: releaseYear,
                series: series,
                color: color,
                itemFormat: itemFormat,
                condition: condition,
                quantityOwned: quantityOwned,
                manufacturerRepresented: manufacturerRepresented,
                scale: scale,
                toyNumber: toyNumber,
                collectorNumber: collectorNumber,
                upcBarcode: upcBarcode,
                baseCode: baseCode,
                wheelType: wheelType,
                category: category,
                purchasePrice: purchasePrice,
                purchaseDate: purchaseDate,
                storageLocation: storageLocation,
                notes: notes,
                isFavorite: isFavorite,
                manualValuation: manualValuation,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int releaseYear,
                required String series,
                required String color,
                required String itemFormat,
                required String condition,
                Value<int> quantityOwned = const Value.absent(),
                Value<String?> manufacturerRepresented = const Value.absent(),
                Value<String?> scale = const Value.absent(),
                Value<String?> toyNumber = const Value.absent(),
                Value<String?> collectorNumber = const Value.absent(),
                Value<String?> upcBarcode = const Value.absent(),
                Value<String?> baseCode = const Value.absent(),
                Value<String?> wheelType = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<double?> purchasePrice = const Value.absent(),
                Value<DateTime?> purchaseDate = const Value.absent(),
                Value<String?> storageLocation = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<double?> manualValuation = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => VehiclesCompanion.insert(
                id: id,
                name: name,
                releaseYear: releaseYear,
                series: series,
                color: color,
                itemFormat: itemFormat,
                condition: condition,
                quantityOwned: quantityOwned,
                manufacturerRepresented: manufacturerRepresented,
                scale: scale,
                toyNumber: toyNumber,
                collectorNumber: collectorNumber,
                upcBarcode: upcBarcode,
                baseCode: baseCode,
                wheelType: wheelType,
                category: category,
                purchasePrice: purchasePrice,
                purchaseDate: purchaseDate,
                storageLocation: storageLocation,
                notes: notes,
                isFavorite: isFavorite,
                manualValuation: manualValuation,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VehiclesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({vehiclePhotosRefs = false, pricingHistoryEntriesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (vehiclePhotosRefs) db.vehiclePhotos,
                    if (pricingHistoryEntriesRefs) db.pricingHistoryEntries,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (vehiclePhotosRefs)
                        await $_getPrefetchedData<
                          VehicleRow,
                          $VehiclesTable,
                          VehiclePhotoRow
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._vehiclePhotosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).vehiclePhotosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vehicleId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pricingHistoryEntriesRefs)
                        await $_getPrefetchedData<
                          VehicleRow,
                          $VehiclesTable,
                          PricingHistoryRow
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._pricingHistoryEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).pricingHistoryEntriesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vehicleId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VehiclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehiclesTable,
      VehicleRow,
      $$VehiclesTableFilterComposer,
      $$VehiclesTableOrderingComposer,
      $$VehiclesTableAnnotationComposer,
      $$VehiclesTableCreateCompanionBuilder,
      $$VehiclesTableUpdateCompanionBuilder,
      (VehicleRow, $$VehiclesTableReferences),
      VehicleRow,
      PrefetchHooks Function({
        bool vehiclePhotosRefs,
        bool pricingHistoryEntriesRefs,
      })
    >;
typedef $$VehiclePhotosTableCreateCompanionBuilder =
    VehiclePhotosCompanion Function({
      required String id,
      required String vehicleId,
      required String filePath,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$VehiclePhotosTableUpdateCompanionBuilder =
    VehiclePhotosCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String> filePath,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$VehiclePhotosTableReferences
    extends
        BaseReferences<_$AppDatabase, $VehiclePhotosTable, VehiclePhotoRow> {
  $$VehiclePhotosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias(
        $_aliasNameGenerator(db.vehiclePhotos.vehicleId, db.vehicles.id),
      );

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VehiclePhotosTableFilterComposer
    extends Composer<_$AppDatabase, $VehiclePhotosTable> {
  $$VehiclePhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehiclePhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $VehiclePhotosTable> {
  $$VehiclePhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehiclePhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehiclePhotosTable> {
  $$VehiclePhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VehiclePhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehiclePhotosTable,
          VehiclePhotoRow,
          $$VehiclePhotosTableFilterComposer,
          $$VehiclePhotosTableOrderingComposer,
          $$VehiclePhotosTableAnnotationComposer,
          $$VehiclePhotosTableCreateCompanionBuilder,
          $$VehiclePhotosTableUpdateCompanionBuilder,
          (VehiclePhotoRow, $$VehiclePhotosTableReferences),
          VehiclePhotoRow,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$VehiclePhotosTableTableManager(_$AppDatabase db, $VehiclePhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehiclePhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehiclePhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehiclePhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String> filePath = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehiclePhotosCompanion(
                id: id,
                vehicleId: vehicleId,
                filePath: filePath,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required String filePath,
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehiclePhotosCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                filePath: filePath,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VehiclePhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vehicleId,
                                referencedTable: $$VehiclePhotosTableReferences
                                    ._vehicleIdTable(db),
                                referencedColumn: $$VehiclePhotosTableReferences
                                    ._vehicleIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$VehiclePhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehiclePhotosTable,
      VehiclePhotoRow,
      $$VehiclePhotosTableFilterComposer,
      $$VehiclePhotosTableOrderingComposer,
      $$VehiclePhotosTableAnnotationComposer,
      $$VehiclePhotosTableCreateCompanionBuilder,
      $$VehiclePhotosTableUpdateCompanionBuilder,
      (VehiclePhotoRow, $$VehiclePhotosTableReferences),
      VehiclePhotoRow,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$PricingHistoryEntriesTableCreateCompanionBuilder =
    PricingHistoryEntriesCompanion Function({
      required String id,
      required String vehicleId,
      required double lowEstimate,
      required double averageEstimate,
      required double medianEstimate,
      required double highEstimate,
      required String currency,
      required String source,
      required String confidence,
      required int sampleSize,
      required int activeListingCount,
      Value<String?> notes,
      required DateTime recordedAt,
      Value<int> rowid,
    });
typedef $$PricingHistoryEntriesTableUpdateCompanionBuilder =
    PricingHistoryEntriesCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<double> lowEstimate,
      Value<double> averageEstimate,
      Value<double> medianEstimate,
      Value<double> highEstimate,
      Value<String> currency,
      Value<String> source,
      Value<String> confidence,
      Value<int> sampleSize,
      Value<int> activeListingCount,
      Value<String?> notes,
      Value<DateTime> recordedAt,
      Value<int> rowid,
    });

final class $$PricingHistoryEntriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PricingHistoryEntriesTable,
          PricingHistoryRow
        > {
  $$PricingHistoryEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias(
        $_aliasNameGenerator(
          db.pricingHistoryEntries.vehicleId,
          db.vehicles.id,
        ),
      );

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PricingHistoryEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $PricingHistoryEntriesTable> {
  $$PricingHistoryEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lowEstimate => $composableBuilder(
    column: $table.lowEstimate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get averageEstimate => $composableBuilder(
    column: $table.averageEstimate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get medianEstimate => $composableBuilder(
    column: $table.medianEstimate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get highEstimate => $composableBuilder(
    column: $table.highEstimate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sampleSize => $composableBuilder(
    column: $table.sampleSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get activeListingCount => $composableBuilder(
    column: $table.activeListingCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PricingHistoryEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $PricingHistoryEntriesTable> {
  $$PricingHistoryEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lowEstimate => $composableBuilder(
    column: $table.lowEstimate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get averageEstimate => $composableBuilder(
    column: $table.averageEstimate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get medianEstimate => $composableBuilder(
    column: $table.medianEstimate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get highEstimate => $composableBuilder(
    column: $table.highEstimate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sampleSize => $composableBuilder(
    column: $table.sampleSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get activeListingCount => $composableBuilder(
    column: $table.activeListingCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PricingHistoryEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PricingHistoryEntriesTable> {
  $$PricingHistoryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get lowEstimate => $composableBuilder(
    column: $table.lowEstimate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get averageEstimate => $composableBuilder(
    column: $table.averageEstimate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get medianEstimate => $composableBuilder(
    column: $table.medianEstimate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get highEstimate => $composableBuilder(
    column: $table.highEstimate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sampleSize => $composableBuilder(
    column: $table.sampleSize,
    builder: (column) => column,
  );

  GeneratedColumn<int> get activeListingCount => $composableBuilder(
    column: $table.activeListingCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PricingHistoryEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PricingHistoryEntriesTable,
          PricingHistoryRow,
          $$PricingHistoryEntriesTableFilterComposer,
          $$PricingHistoryEntriesTableOrderingComposer,
          $$PricingHistoryEntriesTableAnnotationComposer,
          $$PricingHistoryEntriesTableCreateCompanionBuilder,
          $$PricingHistoryEntriesTableUpdateCompanionBuilder,
          (PricingHistoryRow, $$PricingHistoryEntriesTableReferences),
          PricingHistoryRow,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$PricingHistoryEntriesTableTableManager(
    _$AppDatabase db,
    $PricingHistoryEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PricingHistoryEntriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PricingHistoryEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PricingHistoryEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<double> lowEstimate = const Value.absent(),
                Value<double> averageEstimate = const Value.absent(),
                Value<double> medianEstimate = const Value.absent(),
                Value<double> highEstimate = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> confidence = const Value.absent(),
                Value<int> sampleSize = const Value.absent(),
                Value<int> activeListingCount = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PricingHistoryEntriesCompanion(
                id: id,
                vehicleId: vehicleId,
                lowEstimate: lowEstimate,
                averageEstimate: averageEstimate,
                medianEstimate: medianEstimate,
                highEstimate: highEstimate,
                currency: currency,
                source: source,
                confidence: confidence,
                sampleSize: sampleSize,
                activeListingCount: activeListingCount,
                notes: notes,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required double lowEstimate,
                required double averageEstimate,
                required double medianEstimate,
                required double highEstimate,
                required String currency,
                required String source,
                required String confidence,
                required int sampleSize,
                required int activeListingCount,
                Value<String?> notes = const Value.absent(),
                required DateTime recordedAt,
                Value<int> rowid = const Value.absent(),
              }) => PricingHistoryEntriesCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                lowEstimate: lowEstimate,
                averageEstimate: averageEstimate,
                medianEstimate: medianEstimate,
                highEstimate: highEstimate,
                currency: currency,
                source: source,
                confidence: confidence,
                sampleSize: sampleSize,
                activeListingCount: activeListingCount,
                notes: notes,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PricingHistoryEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vehicleId,
                                referencedTable:
                                    $$PricingHistoryEntriesTableReferences
                                        ._vehicleIdTable(db),
                                referencedColumn:
                                    $$PricingHistoryEntriesTableReferences
                                        ._vehicleIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PricingHistoryEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PricingHistoryEntriesTable,
      PricingHistoryRow,
      $$PricingHistoryEntriesTableFilterComposer,
      $$PricingHistoryEntriesTableOrderingComposer,
      $$PricingHistoryEntriesTableAnnotationComposer,
      $$PricingHistoryEntriesTableCreateCompanionBuilder,
      $$PricingHistoryEntriesTableUpdateCompanionBuilder,
      (PricingHistoryRow, $$PricingHistoryEntriesTableReferences),
      PricingHistoryRow,
      PrefetchHooks Function({bool vehicleId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$VehiclesTableTableManager get vehicles =>
      $$VehiclesTableTableManager(_db, _db.vehicles);
  $$VehiclePhotosTableTableManager get vehiclePhotos =>
      $$VehiclePhotosTableTableManager(_db, _db.vehiclePhotos);
  $$PricingHistoryEntriesTableTableManager get pricingHistoryEntries =>
      $$PricingHistoryEntriesTableTableManager(_db, _db.pricingHistoryEntries);
}
