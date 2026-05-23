// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ClientsTable extends Clients with TableInfo<$ClientsTable, Client> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nomMeta = const VerificationMeta('nom');
  @override
  late final GeneratedColumn<String> nom = GeneratedColumn<String>(
      'nom', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _prenomMeta = const VerificationMeta('prenom');
  @override
  late final GeneratedColumn<String> prenom = GeneratedColumn<String>(
      'prenom', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _telephoneMeta =
      const VerificationMeta('telephone');
  @override
  late final GeneratedColumn<String> telephone = GeneratedColumn<String>(
      'telephone', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 8, maxTextLength: 20),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _adresseMeta =
      const VerificationMeta('adresse');
  @override
  late final GeneratedColumn<String> adresse = GeneratedColumn<String>(
      'adresse', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cniPathMeta =
      const VerificationMeta('cniPath');
  @override
  late final GeneratedColumn<String> cniPath = GeneratedColumn<String>(
      'cni_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _domicilePathMeta =
      const VerificationMeta('domicilePath');
  @override
  late final GeneratedColumn<String> domicilePath = GeneratedColumn<String>(
      'domicile_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        nom,
        prenom,
        telephone,
        adresse,
        cniPath,
        domicilePath,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clients';
  @override
  VerificationContext validateIntegrity(Insertable<Client> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nom')) {
      context.handle(
          _nomMeta, nom.isAcceptableOrUnknown(data['nom']!, _nomMeta));
    } else if (isInserting) {
      context.missing(_nomMeta);
    }
    if (data.containsKey('prenom')) {
      context.handle(_prenomMeta,
          prenom.isAcceptableOrUnknown(data['prenom']!, _prenomMeta));
    } else if (isInserting) {
      context.missing(_prenomMeta);
    }
    if (data.containsKey('telephone')) {
      context.handle(_telephoneMeta,
          telephone.isAcceptableOrUnknown(data['telephone']!, _telephoneMeta));
    } else if (isInserting) {
      context.missing(_telephoneMeta);
    }
    if (data.containsKey('adresse')) {
      context.handle(_adresseMeta,
          adresse.isAcceptableOrUnknown(data['adresse']!, _adresseMeta));
    }
    if (data.containsKey('cni_path')) {
      context.handle(_cniPathMeta,
          cniPath.isAcceptableOrUnknown(data['cni_path']!, _cniPathMeta));
    }
    if (data.containsKey('domicile_path')) {
      context.handle(
          _domicilePathMeta,
          domicilePath.isAcceptableOrUnknown(
              data['domicile_path']!, _domicilePathMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Client map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Client(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nom: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nom'])!,
      prenom: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}prenom'])!,
      telephone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}telephone'])!,
      adresse: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}adresse']),
      cniPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cni_path']),
      domicilePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}domicile_path']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at']),
    );
  }

  @override
  $ClientsTable createAlias(String alias) {
    return $ClientsTable(attachedDatabase, alias);
  }
}

class Client extends DataClass implements Insertable<Client> {
  final int id;
  final String nom;
  final String prenom;
  final String telephone;
  final String? adresse;
  final String? cniPath;
  final String? domicilePath;
  final DateTime createdAt;
  final DateTime? updatedAt;
  const Client(
      {required this.id,
      required this.nom,
      required this.prenom,
      required this.telephone,
      this.adresse,
      this.cniPath,
      this.domicilePath,
      required this.createdAt,
      this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nom'] = Variable<String>(nom);
    map['prenom'] = Variable<String>(prenom);
    map['telephone'] = Variable<String>(telephone);
    if (!nullToAbsent || adresse != null) {
      map['adresse'] = Variable<String>(adresse);
    }
    if (!nullToAbsent || cniPath != null) {
      map['cni_path'] = Variable<String>(cniPath);
    }
    if (!nullToAbsent || domicilePath != null) {
      map['domicile_path'] = Variable<String>(domicilePath);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  ClientsCompanion toCompanion(bool nullToAbsent) {
    return ClientsCompanion(
      id: Value(id),
      nom: Value(nom),
      prenom: Value(prenom),
      telephone: Value(telephone),
      adresse: adresse == null && nullToAbsent
          ? const Value.absent()
          : Value(adresse),
      cniPath: cniPath == null && nullToAbsent
          ? const Value.absent()
          : Value(cniPath),
      domicilePath: domicilePath == null && nullToAbsent
          ? const Value.absent()
          : Value(domicilePath),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory Client.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Client(
      id: serializer.fromJson<int>(json['id']),
      nom: serializer.fromJson<String>(json['nom']),
      prenom: serializer.fromJson<String>(json['prenom']),
      telephone: serializer.fromJson<String>(json['telephone']),
      adresse: serializer.fromJson<String?>(json['adresse']),
      cniPath: serializer.fromJson<String?>(json['cniPath']),
      domicilePath: serializer.fromJson<String?>(json['domicilePath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nom': serializer.toJson<String>(nom),
      'prenom': serializer.toJson<String>(prenom),
      'telephone': serializer.toJson<String>(telephone),
      'adresse': serializer.toJson<String?>(adresse),
      'cniPath': serializer.toJson<String?>(cniPath),
      'domicilePath': serializer.toJson<String?>(domicilePath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  Client copyWith(
          {int? id,
          String? nom,
          String? prenom,
          String? telephone,
          Value<String?> adresse = const Value.absent(),
          Value<String?> cniPath = const Value.absent(),
          Value<String?> domicilePath = const Value.absent(),
          DateTime? createdAt,
          Value<DateTime?> updatedAt = const Value.absent()}) =>
      Client(
        id: id ?? this.id,
        nom: nom ?? this.nom,
        prenom: prenom ?? this.prenom,
        telephone: telephone ?? this.telephone,
        adresse: adresse.present ? adresse.value : this.adresse,
        cniPath: cniPath.present ? cniPath.value : this.cniPath,
        domicilePath:
            domicilePath.present ? domicilePath.value : this.domicilePath,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
      );
  Client copyWithCompanion(ClientsCompanion data) {
    return Client(
      id: data.id.present ? data.id.value : this.id,
      nom: data.nom.present ? data.nom.value : this.nom,
      prenom: data.prenom.present ? data.prenom.value : this.prenom,
      telephone: data.telephone.present ? data.telephone.value : this.telephone,
      adresse: data.adresse.present ? data.adresse.value : this.adresse,
      cniPath: data.cniPath.present ? data.cniPath.value : this.cniPath,
      domicilePath: data.domicilePath.present
          ? data.domicilePath.value
          : this.domicilePath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Client(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('prenom: $prenom, ')
          ..write('telephone: $telephone, ')
          ..write('adresse: $adresse, ')
          ..write('cniPath: $cniPath, ')
          ..write('domicilePath: $domicilePath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nom, prenom, telephone, adresse, cniPath,
      domicilePath, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Client &&
          other.id == this.id &&
          other.nom == this.nom &&
          other.prenom == this.prenom &&
          other.telephone == this.telephone &&
          other.adresse == this.adresse &&
          other.cniPath == this.cniPath &&
          other.domicilePath == this.domicilePath &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ClientsCompanion extends UpdateCompanion<Client> {
  final Value<int> id;
  final Value<String> nom;
  final Value<String> prenom;
  final Value<String> telephone;
  final Value<String?> adresse;
  final Value<String?> cniPath;
  final Value<String?> domicilePath;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  const ClientsCompanion({
    this.id = const Value.absent(),
    this.nom = const Value.absent(),
    this.prenom = const Value.absent(),
    this.telephone = const Value.absent(),
    this.adresse = const Value.absent(),
    this.cniPath = const Value.absent(),
    this.domicilePath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ClientsCompanion.insert({
    this.id = const Value.absent(),
    required String nom,
    required String prenom,
    required String telephone,
    this.adresse = const Value.absent(),
    this.cniPath = const Value.absent(),
    this.domicilePath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : nom = Value(nom),
        prenom = Value(prenom),
        telephone = Value(telephone);
  static Insertable<Client> custom({
    Expression<int>? id,
    Expression<String>? nom,
    Expression<String>? prenom,
    Expression<String>? telephone,
    Expression<String>? adresse,
    Expression<String>? cniPath,
    Expression<String>? domicilePath,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nom != null) 'nom': nom,
      if (prenom != null) 'prenom': prenom,
      if (telephone != null) 'telephone': telephone,
      if (adresse != null) 'adresse': adresse,
      if (cniPath != null) 'cni_path': cniPath,
      if (domicilePath != null) 'domicile_path': domicilePath,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ClientsCompanion copyWith(
      {Value<int>? id,
      Value<String>? nom,
      Value<String>? prenom,
      Value<String>? telephone,
      Value<String?>? adresse,
      Value<String?>? cniPath,
      Value<String?>? domicilePath,
      Value<DateTime>? createdAt,
      Value<DateTime?>? updatedAt}) {
    return ClientsCompanion(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      prenom: prenom ?? this.prenom,
      telephone: telephone ?? this.telephone,
      adresse: adresse ?? this.adresse,
      cniPath: cniPath ?? this.cniPath,
      domicilePath: domicilePath ?? this.domicilePath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nom.present) {
      map['nom'] = Variable<String>(nom.value);
    }
    if (prenom.present) {
      map['prenom'] = Variable<String>(prenom.value);
    }
    if (telephone.present) {
      map['telephone'] = Variable<String>(telephone.value);
    }
    if (adresse.present) {
      map['adresse'] = Variable<String>(adresse.value);
    }
    if (cniPath.present) {
      map['cni_path'] = Variable<String>(cniPath.value);
    }
    if (domicilePath.present) {
      map['domicile_path'] = Variable<String>(domicilePath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientsCompanion(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('prenom: $prenom, ')
          ..write('telephone: $telephone, ')
          ..write('adresse: $adresse, ')
          ..write('cniPath: $cniPath, ')
          ..write('domicilePath: $domicilePath, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DecodeursTable extends Decodeurs
    with TableInfo<$DecodeursTable, Decodeur> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DecodeursTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _numeroSerieMeta =
      const VerificationMeta('numeroSerie');
  @override
  late final GeneratedColumn<String> numeroSerie = GeneratedColumn<String>(
      'numero_serie', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _modeleMeta = const VerificationMeta('modele');
  @override
  late final GeneratedColumn<String> modele = GeneratedColumn<String>(
      'modele', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statutMeta = const VerificationMeta('statut');
  @override
  late final GeneratedColumn<String> statut = GeneratedColumn<String>(
      'statut', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('stock'));
  static const VerificationMeta _clientIdMeta =
      const VerificationMeta('clientId');
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
      'client_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES clients (id)'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, numeroSerie, modele, statut, clientId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'decodeurs';
  @override
  VerificationContext validateIntegrity(Insertable<Decodeur> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('numero_serie')) {
      context.handle(
          _numeroSerieMeta,
          numeroSerie.isAcceptableOrUnknown(
              data['numero_serie']!, _numeroSerieMeta));
    } else if (isInserting) {
      context.missing(_numeroSerieMeta);
    }
    if (data.containsKey('modele')) {
      context.handle(_modeleMeta,
          modele.isAcceptableOrUnknown(data['modele']!, _modeleMeta));
    } else if (isInserting) {
      context.missing(_modeleMeta);
    }
    if (data.containsKey('statut')) {
      context.handle(_statutMeta,
          statut.isAcceptableOrUnknown(data['statut']!, _statutMeta));
    }
    if (data.containsKey('client_id')) {
      context.handle(_clientIdMeta,
          clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Decodeur map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Decodeur(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      numeroSerie: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}numero_serie'])!,
      modele: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}modele'])!,
      statut: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}statut'])!,
      clientId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}client_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $DecodeursTable createAlias(String alias) {
    return $DecodeursTable(attachedDatabase, alias);
  }
}

class Decodeur extends DataClass implements Insertable<Decodeur> {
  final int id;
  final String numeroSerie;
  final String modele;
  final String statut;
  final int? clientId;
  final DateTime createdAt;
  const Decodeur(
      {required this.id,
      required this.numeroSerie,
      required this.modele,
      required this.statut,
      this.clientId,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['numero_serie'] = Variable<String>(numeroSerie);
    map['modele'] = Variable<String>(modele);
    map['statut'] = Variable<String>(statut);
    if (!nullToAbsent || clientId != null) {
      map['client_id'] = Variable<int>(clientId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DecodeursCompanion toCompanion(bool nullToAbsent) {
    return DecodeursCompanion(
      id: Value(id),
      numeroSerie: Value(numeroSerie),
      modele: Value(modele),
      statut: Value(statut),
      clientId: clientId == null && nullToAbsent
          ? const Value.absent()
          : Value(clientId),
      createdAt: Value(createdAt),
    );
  }

  factory Decodeur.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Decodeur(
      id: serializer.fromJson<int>(json['id']),
      numeroSerie: serializer.fromJson<String>(json['numeroSerie']),
      modele: serializer.fromJson<String>(json['modele']),
      statut: serializer.fromJson<String>(json['statut']),
      clientId: serializer.fromJson<int?>(json['clientId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'numeroSerie': serializer.toJson<String>(numeroSerie),
      'modele': serializer.toJson<String>(modele),
      'statut': serializer.toJson<String>(statut),
      'clientId': serializer.toJson<int?>(clientId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Decodeur copyWith(
          {int? id,
          String? numeroSerie,
          String? modele,
          String? statut,
          Value<int?> clientId = const Value.absent(),
          DateTime? createdAt}) =>
      Decodeur(
        id: id ?? this.id,
        numeroSerie: numeroSerie ?? this.numeroSerie,
        modele: modele ?? this.modele,
        statut: statut ?? this.statut,
        clientId: clientId.present ? clientId.value : this.clientId,
        createdAt: createdAt ?? this.createdAt,
      );
  Decodeur copyWithCompanion(DecodeursCompanion data) {
    return Decodeur(
      id: data.id.present ? data.id.value : this.id,
      numeroSerie:
          data.numeroSerie.present ? data.numeroSerie.value : this.numeroSerie,
      modele: data.modele.present ? data.modele.value : this.modele,
      statut: data.statut.present ? data.statut.value : this.statut,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Decodeur(')
          ..write('id: $id, ')
          ..write('numeroSerie: $numeroSerie, ')
          ..write('modele: $modele, ')
          ..write('statut: $statut, ')
          ..write('clientId: $clientId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, numeroSerie, modele, statut, clientId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Decodeur &&
          other.id == this.id &&
          other.numeroSerie == this.numeroSerie &&
          other.modele == this.modele &&
          other.statut == this.statut &&
          other.clientId == this.clientId &&
          other.createdAt == this.createdAt);
}

class DecodeursCompanion extends UpdateCompanion<Decodeur> {
  final Value<int> id;
  final Value<String> numeroSerie;
  final Value<String> modele;
  final Value<String> statut;
  final Value<int?> clientId;
  final Value<DateTime> createdAt;
  const DecodeursCompanion({
    this.id = const Value.absent(),
    this.numeroSerie = const Value.absent(),
    this.modele = const Value.absent(),
    this.statut = const Value.absent(),
    this.clientId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DecodeursCompanion.insert({
    this.id = const Value.absent(),
    required String numeroSerie,
    required String modele,
    this.statut = const Value.absent(),
    this.clientId = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : numeroSerie = Value(numeroSerie),
        modele = Value(modele);
  static Insertable<Decodeur> custom({
    Expression<int>? id,
    Expression<String>? numeroSerie,
    Expression<String>? modele,
    Expression<String>? statut,
    Expression<int>? clientId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (numeroSerie != null) 'numero_serie': numeroSerie,
      if (modele != null) 'modele': modele,
      if (statut != null) 'statut': statut,
      if (clientId != null) 'client_id': clientId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DecodeursCompanion copyWith(
      {Value<int>? id,
      Value<String>? numeroSerie,
      Value<String>? modele,
      Value<String>? statut,
      Value<int?>? clientId,
      Value<DateTime>? createdAt}) {
    return DecodeursCompanion(
      id: id ?? this.id,
      numeroSerie: numeroSerie ?? this.numeroSerie,
      modele: modele ?? this.modele,
      statut: statut ?? this.statut,
      clientId: clientId ?? this.clientId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (numeroSerie.present) {
      map['numero_serie'] = Variable<String>(numeroSerie.value);
    }
    if (modele.present) {
      map['modele'] = Variable<String>(modele.value);
    }
    if (statut.present) {
      map['statut'] = Variable<String>(statut.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DecodeursCompanion(')
          ..write('id: $id, ')
          ..write('numeroSerie: $numeroSerie, ')
          ..write('modele: $modele, ')
          ..write('statut: $statut, ')
          ..write('clientId: $clientId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FormulesTable extends Formules with TableInfo<$FormulesTable, Formule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FormulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nomMeta = const VerificationMeta('nom');
  @override
  late final GeneratedColumn<String> nom = GeneratedColumn<String>(
      'nom', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _prixMensuelMeta =
      const VerificationMeta('prixMensuel');
  @override
  late final GeneratedColumn<double> prixMensuel = GeneratedColumn<double>(
      'prix_mensuel', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _actifMeta = const VerificationMeta('actif');
  @override
  late final GeneratedColumn<bool> actif = GeneratedColumn<bool>(
      'actif', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("actif" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _canauxMeta = const VerificationMeta('canaux');
  @override
  late final GeneratedColumn<String> canaux = GeneratedColumn<String>(
      'canaux', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, nom, prixMensuel, description, actif, canaux, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'formules';
  @override
  VerificationContext validateIntegrity(Insertable<Formule> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nom')) {
      context.handle(
          _nomMeta, nom.isAcceptableOrUnknown(data['nom']!, _nomMeta));
    } else if (isInserting) {
      context.missing(_nomMeta);
    }
    if (data.containsKey('prix_mensuel')) {
      context.handle(
          _prixMensuelMeta,
          prixMensuel.isAcceptableOrUnknown(
              data['prix_mensuel']!, _prixMensuelMeta));
    } else if (isInserting) {
      context.missing(_prixMensuelMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('actif')) {
      context.handle(
          _actifMeta, actif.isAcceptableOrUnknown(data['actif']!, _actifMeta));
    }
    if (data.containsKey('canaux')) {
      context.handle(_canauxMeta,
          canaux.isAcceptableOrUnknown(data['canaux']!, _canauxMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Formule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Formule(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nom: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nom'])!,
      prixMensuel: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}prix_mensuel'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      actif: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}actif'])!,
      canaux: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}canaux']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $FormulesTable createAlias(String alias) {
    return $FormulesTable(attachedDatabase, alias);
  }
}

class Formule extends DataClass implements Insertable<Formule> {
  final int id;
  final String nom;
  final double prixMensuel;
  final String? description;
  final bool actif;
  final String? canaux;
  final DateTime createdAt;
  const Formule(
      {required this.id,
      required this.nom,
      required this.prixMensuel,
      this.description,
      required this.actif,
      this.canaux,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nom'] = Variable<String>(nom);
    map['prix_mensuel'] = Variable<double>(prixMensuel);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['actif'] = Variable<bool>(actif);
    if (!nullToAbsent || canaux != null) {
      map['canaux'] = Variable<String>(canaux);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FormulesCompanion toCompanion(bool nullToAbsent) {
    return FormulesCompanion(
      id: Value(id),
      nom: Value(nom),
      prixMensuel: Value(prixMensuel),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      actif: Value(actif),
      canaux:
          canaux == null && nullToAbsent ? const Value.absent() : Value(canaux),
      createdAt: Value(createdAt),
    );
  }

  factory Formule.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Formule(
      id: serializer.fromJson<int>(json['id']),
      nom: serializer.fromJson<String>(json['nom']),
      prixMensuel: serializer.fromJson<double>(json['prixMensuel']),
      description: serializer.fromJson<String?>(json['description']),
      actif: serializer.fromJson<bool>(json['actif']),
      canaux: serializer.fromJson<String?>(json['canaux']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nom': serializer.toJson<String>(nom),
      'prixMensuel': serializer.toJson<double>(prixMensuel),
      'description': serializer.toJson<String?>(description),
      'actif': serializer.toJson<bool>(actif),
      'canaux': serializer.toJson<String?>(canaux),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Formule copyWith(
          {int? id,
          String? nom,
          double? prixMensuel,
          Value<String?> description = const Value.absent(),
          bool? actif,
          Value<String?> canaux = const Value.absent(),
          DateTime? createdAt}) =>
      Formule(
        id: id ?? this.id,
        nom: nom ?? this.nom,
        prixMensuel: prixMensuel ?? this.prixMensuel,
        description: description.present ? description.value : this.description,
        actif: actif ?? this.actif,
        canaux: canaux.present ? canaux.value : this.canaux,
        createdAt: createdAt ?? this.createdAt,
      );
  Formule copyWithCompanion(FormulesCompanion data) {
    return Formule(
      id: data.id.present ? data.id.value : this.id,
      nom: data.nom.present ? data.nom.value : this.nom,
      prixMensuel:
          data.prixMensuel.present ? data.prixMensuel.value : this.prixMensuel,
      description:
          data.description.present ? data.description.value : this.description,
      actif: data.actif.present ? data.actif.value : this.actif,
      canaux: data.canaux.present ? data.canaux.value : this.canaux,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Formule(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('prixMensuel: $prixMensuel, ')
          ..write('description: $description, ')
          ..write('actif: $actif, ')
          ..write('canaux: $canaux, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nom, prixMensuel, description, actif, canaux, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Formule &&
          other.id == this.id &&
          other.nom == this.nom &&
          other.prixMensuel == this.prixMensuel &&
          other.description == this.description &&
          other.actif == this.actif &&
          other.canaux == this.canaux &&
          other.createdAt == this.createdAt);
}

class FormulesCompanion extends UpdateCompanion<Formule> {
  final Value<int> id;
  final Value<String> nom;
  final Value<double> prixMensuel;
  final Value<String?> description;
  final Value<bool> actif;
  final Value<String?> canaux;
  final Value<DateTime> createdAt;
  const FormulesCompanion({
    this.id = const Value.absent(),
    this.nom = const Value.absent(),
    this.prixMensuel = const Value.absent(),
    this.description = const Value.absent(),
    this.actif = const Value.absent(),
    this.canaux = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FormulesCompanion.insert({
    this.id = const Value.absent(),
    required String nom,
    required double prixMensuel,
    this.description = const Value.absent(),
    this.actif = const Value.absent(),
    this.canaux = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : nom = Value(nom),
        prixMensuel = Value(prixMensuel);
  static Insertable<Formule> custom({
    Expression<int>? id,
    Expression<String>? nom,
    Expression<double>? prixMensuel,
    Expression<String>? description,
    Expression<bool>? actif,
    Expression<String>? canaux,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nom != null) 'nom': nom,
      if (prixMensuel != null) 'prix_mensuel': prixMensuel,
      if (description != null) 'description': description,
      if (actif != null) 'actif': actif,
      if (canaux != null) 'canaux': canaux,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FormulesCompanion copyWith(
      {Value<int>? id,
      Value<String>? nom,
      Value<double>? prixMensuel,
      Value<String?>? description,
      Value<bool>? actif,
      Value<String?>? canaux,
      Value<DateTime>? createdAt}) {
    return FormulesCompanion(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      prixMensuel: prixMensuel ?? this.prixMensuel,
      description: description ?? this.description,
      actif: actif ?? this.actif,
      canaux: canaux ?? this.canaux,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nom.present) {
      map['nom'] = Variable<String>(nom.value);
    }
    if (prixMensuel.present) {
      map['prix_mensuel'] = Variable<double>(prixMensuel.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (actif.present) {
      map['actif'] = Variable<bool>(actif.value);
    }
    if (canaux.present) {
      map['canaux'] = Variable<String>(canaux.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FormulesCompanion(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('prixMensuel: $prixMensuel, ')
          ..write('description: $description, ')
          ..write('actif: $actif, ')
          ..write('canaux: $canaux, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $UtilisateursTable extends Utilisateurs
    with TableInfo<$UtilisateursTable, Utilisateur> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UtilisateursTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nomMeta = const VerificationMeta('nom');
  @override
  late final GeneratedColumn<String> nom = GeneratedColumn<String>(
      'nom', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _prenomMeta = const VerificationMeta('prenom');
  @override
  late final GeneratedColumn<String> prenom = GeneratedColumn<String>(
      'prenom', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _usernameMeta =
      const VerificationMeta('username');
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
      'username', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 3, maxTextLength: 50),
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _passwordMeta =
      const VerificationMeta('password');
  @override
  late final GeneratedColumn<String> password = GeneratedColumn<String>(
      'password', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
      'role', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('agent'));
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, nom, prenom, username, password, role, isActive, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'utilisateurs';
  @override
  VerificationContext validateIntegrity(Insertable<Utilisateur> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nom')) {
      context.handle(
          _nomMeta, nom.isAcceptableOrUnknown(data['nom']!, _nomMeta));
    } else if (isInserting) {
      context.missing(_nomMeta);
    }
    if (data.containsKey('prenom')) {
      context.handle(_prenomMeta,
          prenom.isAcceptableOrUnknown(data['prenom']!, _prenomMeta));
    } else if (isInserting) {
      context.missing(_prenomMeta);
    }
    if (data.containsKey('username')) {
      context.handle(_usernameMeta,
          username.isAcceptableOrUnknown(data['username']!, _usernameMeta));
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('password')) {
      context.handle(_passwordMeta,
          password.isAcceptableOrUnknown(data['password']!, _passwordMeta));
    } else if (isInserting) {
      context.missing(_passwordMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
          _roleMeta, role.isAcceptableOrUnknown(data['role']!, _roleMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Utilisateur map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Utilisateur(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      nom: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nom'])!,
      prenom: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}prenom'])!,
      username: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}username'])!,
      password: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}password'])!,
      role: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}role'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $UtilisateursTable createAlias(String alias) {
    return $UtilisateursTable(attachedDatabase, alias);
  }
}

class Utilisateur extends DataClass implements Insertable<Utilisateur> {
  final int id;
  final String nom;
  final String prenom;
  final String username;
  final String password;
  final String role;
  final bool isActive;
  final DateTime createdAt;
  const Utilisateur(
      {required this.id,
      required this.nom,
      required this.prenom,
      required this.username,
      required this.password,
      required this.role,
      required this.isActive,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nom'] = Variable<String>(nom);
    map['prenom'] = Variable<String>(prenom);
    map['username'] = Variable<String>(username);
    map['password'] = Variable<String>(password);
    map['role'] = Variable<String>(role);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  UtilisateursCompanion toCompanion(bool nullToAbsent) {
    return UtilisateursCompanion(
      id: Value(id),
      nom: Value(nom),
      prenom: Value(prenom),
      username: Value(username),
      password: Value(password),
      role: Value(role),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
    );
  }

  factory Utilisateur.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Utilisateur(
      id: serializer.fromJson<int>(json['id']),
      nom: serializer.fromJson<String>(json['nom']),
      prenom: serializer.fromJson<String>(json['prenom']),
      username: serializer.fromJson<String>(json['username']),
      password: serializer.fromJson<String>(json['password']),
      role: serializer.fromJson<String>(json['role']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nom': serializer.toJson<String>(nom),
      'prenom': serializer.toJson<String>(prenom),
      'username': serializer.toJson<String>(username),
      'password': serializer.toJson<String>(password),
      'role': serializer.toJson<String>(role),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Utilisateur copyWith(
          {int? id,
          String? nom,
          String? prenom,
          String? username,
          String? password,
          String? role,
          bool? isActive,
          DateTime? createdAt}) =>
      Utilisateur(
        id: id ?? this.id,
        nom: nom ?? this.nom,
        prenom: prenom ?? this.prenom,
        username: username ?? this.username,
        password: password ?? this.password,
        role: role ?? this.role,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt,
      );
  Utilisateur copyWithCompanion(UtilisateursCompanion data) {
    return Utilisateur(
      id: data.id.present ? data.id.value : this.id,
      nom: data.nom.present ? data.nom.value : this.nom,
      prenom: data.prenom.present ? data.prenom.value : this.prenom,
      username: data.username.present ? data.username.value : this.username,
      password: data.password.present ? data.password.value : this.password,
      role: data.role.present ? data.role.value : this.role,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Utilisateur(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('prenom: $prenom, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('role: $role, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, nom, prenom, username, password, role, isActive, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Utilisateur &&
          other.id == this.id &&
          other.nom == this.nom &&
          other.prenom == this.prenom &&
          other.username == this.username &&
          other.password == this.password &&
          other.role == this.role &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt);
}

class UtilisateursCompanion extends UpdateCompanion<Utilisateur> {
  final Value<int> id;
  final Value<String> nom;
  final Value<String> prenom;
  final Value<String> username;
  final Value<String> password;
  final Value<String> role;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  const UtilisateursCompanion({
    this.id = const Value.absent(),
    this.nom = const Value.absent(),
    this.prenom = const Value.absent(),
    this.username = const Value.absent(),
    this.password = const Value.absent(),
    this.role = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  UtilisateursCompanion.insert({
    this.id = const Value.absent(),
    required String nom,
    required String prenom,
    required String username,
    required String password,
    this.role = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : nom = Value(nom),
        prenom = Value(prenom),
        username = Value(username),
        password = Value(password);
  static Insertable<Utilisateur> custom({
    Expression<int>? id,
    Expression<String>? nom,
    Expression<String>? prenom,
    Expression<String>? username,
    Expression<String>? password,
    Expression<String>? role,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nom != null) 'nom': nom,
      if (prenom != null) 'prenom': prenom,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (role != null) 'role': role,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  UtilisateursCompanion copyWith(
      {Value<int>? id,
      Value<String>? nom,
      Value<String>? prenom,
      Value<String>? username,
      Value<String>? password,
      Value<String>? role,
      Value<bool>? isActive,
      Value<DateTime>? createdAt}) {
    return UtilisateursCompanion(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      prenom: prenom ?? this.prenom,
      username: username ?? this.username,
      password: password ?? this.password,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nom.present) {
      map['nom'] = Variable<String>(nom.value);
    }
    if (prenom.present) {
      map['prenom'] = Variable<String>(prenom.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (password.present) {
      map['password'] = Variable<String>(password.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UtilisateursCompanion(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('prenom: $prenom, ')
          ..write('username: $username, ')
          ..write('password: $password, ')
          ..write('role: $role, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $VentesTable extends Ventes with TableInfo<$VentesTable, Vente> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VentesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _clientIdMeta =
      const VerificationMeta('clientId');
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
      'client_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES clients (id)'));
  static const VerificationMeta _formuleIdMeta =
      const VerificationMeta('formuleId');
  @override
  late final GeneratedColumn<int> formuleId = GeneratedColumn<int>(
      'formule_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES formules (id)'));
  static const VerificationMeta _decodeurIdMeta =
      const VerificationMeta('decodeurId');
  @override
  late final GeneratedColumn<int> decodeurId = GeneratedColumn<int>(
      'decodeur_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES decodeurs (id)'));
  static const VerificationMeta _agentIdMeta =
      const VerificationMeta('agentId');
  @override
  late final GeneratedColumn<int> agentId = GeneratedColumn<int>(
      'agent_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES utilisateurs (id)'));
  static const VerificationMeta _statutMeta = const VerificationMeta('statut');
  @override
  late final GeneratedColumn<String> statut = GeneratedColumn<String>(
      'statut', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('en_attente'));
  static const VerificationMeta _motifAnnulationMeta =
      const VerificationMeta('motifAnnulation');
  @override
  late final GeneratedColumn<String> motifAnnulation = GeneratedColumn<String>(
      'motif_annulation', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dateVenteMeta =
      const VerificationMeta('dateVente');
  @override
  late final GeneratedColumn<DateTime> dateVente = GeneratedColumn<DateTime>(
      'date_vente', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _dateValidationMeta =
      const VerificationMeta('dateValidation');
  @override
  late final GeneratedColumn<DateTime> dateValidation =
      GeneratedColumn<DateTime>('date_validation', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        clientId,
        formuleId,
        decodeurId,
        agentId,
        statut,
        motifAnnulation,
        dateVente,
        dateValidation
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ventes';
  @override
  VerificationContext validateIntegrity(Insertable<Vente> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('client_id')) {
      context.handle(_clientIdMeta,
          clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta));
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('formule_id')) {
      context.handle(_formuleIdMeta,
          formuleId.isAcceptableOrUnknown(data['formule_id']!, _formuleIdMeta));
    } else if (isInserting) {
      context.missing(_formuleIdMeta);
    }
    if (data.containsKey('decodeur_id')) {
      context.handle(
          _decodeurIdMeta,
          decodeurId.isAcceptableOrUnknown(
              data['decodeur_id']!, _decodeurIdMeta));
    }
    if (data.containsKey('agent_id')) {
      context.handle(_agentIdMeta,
          agentId.isAcceptableOrUnknown(data['agent_id']!, _agentIdMeta));
    } else if (isInserting) {
      context.missing(_agentIdMeta);
    }
    if (data.containsKey('statut')) {
      context.handle(_statutMeta,
          statut.isAcceptableOrUnknown(data['statut']!, _statutMeta));
    }
    if (data.containsKey('motif_annulation')) {
      context.handle(
          _motifAnnulationMeta,
          motifAnnulation.isAcceptableOrUnknown(
              data['motif_annulation']!, _motifAnnulationMeta));
    }
    if (data.containsKey('date_vente')) {
      context.handle(_dateVenteMeta,
          dateVente.isAcceptableOrUnknown(data['date_vente']!, _dateVenteMeta));
    }
    if (data.containsKey('date_validation')) {
      context.handle(
          _dateValidationMeta,
          dateValidation.isAcceptableOrUnknown(
              data['date_validation']!, _dateValidationMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Vente map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Vente(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      clientId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}client_id'])!,
      formuleId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}formule_id'])!,
      decodeurId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}decodeur_id']),
      agentId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}agent_id'])!,
      statut: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}statut'])!,
      motifAnnulation: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}motif_annulation']),
      dateVente: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date_vente'])!,
      dateValidation: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}date_validation']),
    );
  }

  @override
  $VentesTable createAlias(String alias) {
    return $VentesTable(attachedDatabase, alias);
  }
}

class Vente extends DataClass implements Insertable<Vente> {
  final int id;
  final int clientId;
  final int formuleId;
  final int? decodeurId;
  final int agentId;
  final String statut;
  final String? motifAnnulation;
  final DateTime dateVente;
  final DateTime? dateValidation;
  const Vente(
      {required this.id,
      required this.clientId,
      required this.formuleId,
      this.decodeurId,
      required this.agentId,
      required this.statut,
      this.motifAnnulation,
      required this.dateVente,
      this.dateValidation});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['client_id'] = Variable<int>(clientId);
    map['formule_id'] = Variable<int>(formuleId);
    if (!nullToAbsent || decodeurId != null) {
      map['decodeur_id'] = Variable<int>(decodeurId);
    }
    map['agent_id'] = Variable<int>(agentId);
    map['statut'] = Variable<String>(statut);
    if (!nullToAbsent || motifAnnulation != null) {
      map['motif_annulation'] = Variable<String>(motifAnnulation);
    }
    map['date_vente'] = Variable<DateTime>(dateVente);
    if (!nullToAbsent || dateValidation != null) {
      map['date_validation'] = Variable<DateTime>(dateValidation);
    }
    return map;
  }

  VentesCompanion toCompanion(bool nullToAbsent) {
    return VentesCompanion(
      id: Value(id),
      clientId: Value(clientId),
      formuleId: Value(formuleId),
      decodeurId: decodeurId == null && nullToAbsent
          ? const Value.absent()
          : Value(decodeurId),
      agentId: Value(agentId),
      statut: Value(statut),
      motifAnnulation: motifAnnulation == null && nullToAbsent
          ? const Value.absent()
          : Value(motifAnnulation),
      dateVente: Value(dateVente),
      dateValidation: dateValidation == null && nullToAbsent
          ? const Value.absent()
          : Value(dateValidation),
    );
  }

  factory Vente.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Vente(
      id: serializer.fromJson<int>(json['id']),
      clientId: serializer.fromJson<int>(json['clientId']),
      formuleId: serializer.fromJson<int>(json['formuleId']),
      decodeurId: serializer.fromJson<int?>(json['decodeurId']),
      agentId: serializer.fromJson<int>(json['agentId']),
      statut: serializer.fromJson<String>(json['statut']),
      motifAnnulation: serializer.fromJson<String?>(json['motifAnnulation']),
      dateVente: serializer.fromJson<DateTime>(json['dateVente']),
      dateValidation: serializer.fromJson<DateTime?>(json['dateValidation']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clientId': serializer.toJson<int>(clientId),
      'formuleId': serializer.toJson<int>(formuleId),
      'decodeurId': serializer.toJson<int?>(decodeurId),
      'agentId': serializer.toJson<int>(agentId),
      'statut': serializer.toJson<String>(statut),
      'motifAnnulation': serializer.toJson<String?>(motifAnnulation),
      'dateVente': serializer.toJson<DateTime>(dateVente),
      'dateValidation': serializer.toJson<DateTime?>(dateValidation),
    };
  }

  Vente copyWith(
          {int? id,
          int? clientId,
          int? formuleId,
          Value<int?> decodeurId = const Value.absent(),
          int? agentId,
          String? statut,
          Value<String?> motifAnnulation = const Value.absent(),
          DateTime? dateVente,
          Value<DateTime?> dateValidation = const Value.absent()}) =>
      Vente(
        id: id ?? this.id,
        clientId: clientId ?? this.clientId,
        formuleId: formuleId ?? this.formuleId,
        decodeurId: decodeurId.present ? decodeurId.value : this.decodeurId,
        agentId: agentId ?? this.agentId,
        statut: statut ?? this.statut,
        motifAnnulation: motifAnnulation.present
            ? motifAnnulation.value
            : this.motifAnnulation,
        dateVente: dateVente ?? this.dateVente,
        dateValidation:
            dateValidation.present ? dateValidation.value : this.dateValidation,
      );
  Vente copyWithCompanion(VentesCompanion data) {
    return Vente(
      id: data.id.present ? data.id.value : this.id,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      formuleId: data.formuleId.present ? data.formuleId.value : this.formuleId,
      decodeurId:
          data.decodeurId.present ? data.decodeurId.value : this.decodeurId,
      agentId: data.agentId.present ? data.agentId.value : this.agentId,
      statut: data.statut.present ? data.statut.value : this.statut,
      motifAnnulation: data.motifAnnulation.present
          ? data.motifAnnulation.value
          : this.motifAnnulation,
      dateVente: data.dateVente.present ? data.dateVente.value : this.dateVente,
      dateValidation: data.dateValidation.present
          ? data.dateValidation.value
          : this.dateValidation,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Vente(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('formuleId: $formuleId, ')
          ..write('decodeurId: $decodeurId, ')
          ..write('agentId: $agentId, ')
          ..write('statut: $statut, ')
          ..write('motifAnnulation: $motifAnnulation, ')
          ..write('dateVente: $dateVente, ')
          ..write('dateValidation: $dateValidation')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, clientId, formuleId, decodeurId, agentId,
      statut, motifAnnulation, dateVente, dateValidation);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Vente &&
          other.id == this.id &&
          other.clientId == this.clientId &&
          other.formuleId == this.formuleId &&
          other.decodeurId == this.decodeurId &&
          other.agentId == this.agentId &&
          other.statut == this.statut &&
          other.motifAnnulation == this.motifAnnulation &&
          other.dateVente == this.dateVente &&
          other.dateValidation == this.dateValidation);
}

class VentesCompanion extends UpdateCompanion<Vente> {
  final Value<int> id;
  final Value<int> clientId;
  final Value<int> formuleId;
  final Value<int?> decodeurId;
  final Value<int> agentId;
  final Value<String> statut;
  final Value<String?> motifAnnulation;
  final Value<DateTime> dateVente;
  final Value<DateTime?> dateValidation;
  const VentesCompanion({
    this.id = const Value.absent(),
    this.clientId = const Value.absent(),
    this.formuleId = const Value.absent(),
    this.decodeurId = const Value.absent(),
    this.agentId = const Value.absent(),
    this.statut = const Value.absent(),
    this.motifAnnulation = const Value.absent(),
    this.dateVente = const Value.absent(),
    this.dateValidation = const Value.absent(),
  });
  VentesCompanion.insert({
    this.id = const Value.absent(),
    required int clientId,
    required int formuleId,
    this.decodeurId = const Value.absent(),
    required int agentId,
    this.statut = const Value.absent(),
    this.motifAnnulation = const Value.absent(),
    this.dateVente = const Value.absent(),
    this.dateValidation = const Value.absent(),
  })  : clientId = Value(clientId),
        formuleId = Value(formuleId),
        agentId = Value(agentId);
  static Insertable<Vente> custom({
    Expression<int>? id,
    Expression<int>? clientId,
    Expression<int>? formuleId,
    Expression<int>? decodeurId,
    Expression<int>? agentId,
    Expression<String>? statut,
    Expression<String>? motifAnnulation,
    Expression<DateTime>? dateVente,
    Expression<DateTime>? dateValidation,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientId != null) 'client_id': clientId,
      if (formuleId != null) 'formule_id': formuleId,
      if (decodeurId != null) 'decodeur_id': decodeurId,
      if (agentId != null) 'agent_id': agentId,
      if (statut != null) 'statut': statut,
      if (motifAnnulation != null) 'motif_annulation': motifAnnulation,
      if (dateVente != null) 'date_vente': dateVente,
      if (dateValidation != null) 'date_validation': dateValidation,
    });
  }

  VentesCompanion copyWith(
      {Value<int>? id,
      Value<int>? clientId,
      Value<int>? formuleId,
      Value<int?>? decodeurId,
      Value<int>? agentId,
      Value<String>? statut,
      Value<String?>? motifAnnulation,
      Value<DateTime>? dateVente,
      Value<DateTime?>? dateValidation}) {
    return VentesCompanion(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      formuleId: formuleId ?? this.formuleId,
      decodeurId: decodeurId ?? this.decodeurId,
      agentId: agentId ?? this.agentId,
      statut: statut ?? this.statut,
      motifAnnulation: motifAnnulation ?? this.motifAnnulation,
      dateVente: dateVente ?? this.dateVente,
      dateValidation: dateValidation ?? this.dateValidation,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (formuleId.present) {
      map['formule_id'] = Variable<int>(formuleId.value);
    }
    if (decodeurId.present) {
      map['decodeur_id'] = Variable<int>(decodeurId.value);
    }
    if (agentId.present) {
      map['agent_id'] = Variable<int>(agentId.value);
    }
    if (statut.present) {
      map['statut'] = Variable<String>(statut.value);
    }
    if (motifAnnulation.present) {
      map['motif_annulation'] = Variable<String>(motifAnnulation.value);
    }
    if (dateVente.present) {
      map['date_vente'] = Variable<DateTime>(dateVente.value);
    }
    if (dateValidation.present) {
      map['date_validation'] = Variable<DateTime>(dateValidation.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VentesCompanion(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('formuleId: $formuleId, ')
          ..write('decodeurId: $decodeurId, ')
          ..write('agentId: $agentId, ')
          ..write('statut: $statut, ')
          ..write('motifAnnulation: $motifAnnulation, ')
          ..write('dateVente: $dateVente, ')
          ..write('dateValidation: $dateValidation')
          ..write(')'))
        .toString();
  }
}

class $AbonnementsTable extends Abonnements
    with TableInfo<$AbonnementsTable, Abonnement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AbonnementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _venteIdMeta =
      const VerificationMeta('venteId');
  @override
  late final GeneratedColumn<int> venteId = GeneratedColumn<int>(
      'vente_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES ventes (id)'));
  static const VerificationMeta _dateDebutMeta =
      const VerificationMeta('dateDebut');
  @override
  late final GeneratedColumn<DateTime> dateDebut = GeneratedColumn<DateTime>(
      'date_debut', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _dateFinMeta =
      const VerificationMeta('dateFin');
  @override
  late final GeneratedColumn<DateTime> dateFin = GeneratedColumn<DateTime>(
      'date_fin', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _montantMensuelMeta =
      const VerificationMeta('montantMensuel');
  @override
  late final GeneratedColumn<double> montantMensuel = GeneratedColumn<double>(
      'montant_mensuel', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _statutMeta = const VerificationMeta('statut');
  @override
  late final GeneratedColumn<String> statut = GeneratedColumn<String>(
      'statut', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('en_attente'));
  static const VerificationMeta _modeReglementMeta =
      const VerificationMeta('modeReglement');
  @override
  late final GeneratedColumn<String> modeReglement = GeneratedColumn<String>(
      'mode_reglement', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        venteId,
        dateDebut,
        dateFin,
        montantMensuel,
        statut,
        modeReglement,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'abonnements';
  @override
  VerificationContext validateIntegrity(Insertable<Abonnement> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vente_id')) {
      context.handle(_venteIdMeta,
          venteId.isAcceptableOrUnknown(data['vente_id']!, _venteIdMeta));
    } else if (isInserting) {
      context.missing(_venteIdMeta);
    }
    if (data.containsKey('date_debut')) {
      context.handle(_dateDebutMeta,
          dateDebut.isAcceptableOrUnknown(data['date_debut']!, _dateDebutMeta));
    } else if (isInserting) {
      context.missing(_dateDebutMeta);
    }
    if (data.containsKey('date_fin')) {
      context.handle(_dateFinMeta,
          dateFin.isAcceptableOrUnknown(data['date_fin']!, _dateFinMeta));
    }
    if (data.containsKey('montant_mensuel')) {
      context.handle(
          _montantMensuelMeta,
          montantMensuel.isAcceptableOrUnknown(
              data['montant_mensuel']!, _montantMensuelMeta));
    } else if (isInserting) {
      context.missing(_montantMensuelMeta);
    }
    if (data.containsKey('statut')) {
      context.handle(_statutMeta,
          statut.isAcceptableOrUnknown(data['statut']!, _statutMeta));
    }
    if (data.containsKey('mode_reglement')) {
      context.handle(
          _modeReglementMeta,
          modeReglement.isAcceptableOrUnknown(
              data['mode_reglement']!, _modeReglementMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Abonnement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Abonnement(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      venteId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}vente_id'])!,
      dateDebut: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date_debut'])!,
      dateFin: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date_fin']),
      montantMensuel: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}montant_mensuel'])!,
      statut: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}statut'])!,
      modeReglement: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mode_reglement']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $AbonnementsTable createAlias(String alias) {
    return $AbonnementsTable(attachedDatabase, alias);
  }
}

class Abonnement extends DataClass implements Insertable<Abonnement> {
  final int id;
  final int venteId;
  final DateTime dateDebut;
  final DateTime? dateFin;
  final double montantMensuel;
  final String statut;
  final String? modeReglement;
  final DateTime createdAt;
  const Abonnement(
      {required this.id,
      required this.venteId,
      required this.dateDebut,
      this.dateFin,
      required this.montantMensuel,
      required this.statut,
      this.modeReglement,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vente_id'] = Variable<int>(venteId);
    map['date_debut'] = Variable<DateTime>(dateDebut);
    if (!nullToAbsent || dateFin != null) {
      map['date_fin'] = Variable<DateTime>(dateFin);
    }
    map['montant_mensuel'] = Variable<double>(montantMensuel);
    map['statut'] = Variable<String>(statut);
    if (!nullToAbsent || modeReglement != null) {
      map['mode_reglement'] = Variable<String>(modeReglement);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AbonnementsCompanion toCompanion(bool nullToAbsent) {
    return AbonnementsCompanion(
      id: Value(id),
      venteId: Value(venteId),
      dateDebut: Value(dateDebut),
      dateFin: dateFin == null && nullToAbsent
          ? const Value.absent()
          : Value(dateFin),
      montantMensuel: Value(montantMensuel),
      statut: Value(statut),
      modeReglement: modeReglement == null && nullToAbsent
          ? const Value.absent()
          : Value(modeReglement),
      createdAt: Value(createdAt),
    );
  }

  factory Abonnement.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Abonnement(
      id: serializer.fromJson<int>(json['id']),
      venteId: serializer.fromJson<int>(json['venteId']),
      dateDebut: serializer.fromJson<DateTime>(json['dateDebut']),
      dateFin: serializer.fromJson<DateTime?>(json['dateFin']),
      montantMensuel: serializer.fromJson<double>(json['montantMensuel']),
      statut: serializer.fromJson<String>(json['statut']),
      modeReglement: serializer.fromJson<String?>(json['modeReglement']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'venteId': serializer.toJson<int>(venteId),
      'dateDebut': serializer.toJson<DateTime>(dateDebut),
      'dateFin': serializer.toJson<DateTime?>(dateFin),
      'montantMensuel': serializer.toJson<double>(montantMensuel),
      'statut': serializer.toJson<String>(statut),
      'modeReglement': serializer.toJson<String?>(modeReglement),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Abonnement copyWith(
          {int? id,
          int? venteId,
          DateTime? dateDebut,
          Value<DateTime?> dateFin = const Value.absent(),
          double? montantMensuel,
          String? statut,
          Value<String?> modeReglement = const Value.absent(),
          DateTime? createdAt}) =>
      Abonnement(
        id: id ?? this.id,
        venteId: venteId ?? this.venteId,
        dateDebut: dateDebut ?? this.dateDebut,
        dateFin: dateFin.present ? dateFin.value : this.dateFin,
        montantMensuel: montantMensuel ?? this.montantMensuel,
        statut: statut ?? this.statut,
        modeReglement:
            modeReglement.present ? modeReglement.value : this.modeReglement,
        createdAt: createdAt ?? this.createdAt,
      );
  Abonnement copyWithCompanion(AbonnementsCompanion data) {
    return Abonnement(
      id: data.id.present ? data.id.value : this.id,
      venteId: data.venteId.present ? data.venteId.value : this.venteId,
      dateDebut: data.dateDebut.present ? data.dateDebut.value : this.dateDebut,
      dateFin: data.dateFin.present ? data.dateFin.value : this.dateFin,
      montantMensuel: data.montantMensuel.present
          ? data.montantMensuel.value
          : this.montantMensuel,
      statut: data.statut.present ? data.statut.value : this.statut,
      modeReglement: data.modeReglement.present
          ? data.modeReglement.value
          : this.modeReglement,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Abonnement(')
          ..write('id: $id, ')
          ..write('venteId: $venteId, ')
          ..write('dateDebut: $dateDebut, ')
          ..write('dateFin: $dateFin, ')
          ..write('montantMensuel: $montantMensuel, ')
          ..write('statut: $statut, ')
          ..write('modeReglement: $modeReglement, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, venteId, dateDebut, dateFin,
      montantMensuel, statut, modeReglement, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Abonnement &&
          other.id == this.id &&
          other.venteId == this.venteId &&
          other.dateDebut == this.dateDebut &&
          other.dateFin == this.dateFin &&
          other.montantMensuel == this.montantMensuel &&
          other.statut == this.statut &&
          other.modeReglement == this.modeReglement &&
          other.createdAt == this.createdAt);
}

class AbonnementsCompanion extends UpdateCompanion<Abonnement> {
  final Value<int> id;
  final Value<int> venteId;
  final Value<DateTime> dateDebut;
  final Value<DateTime?> dateFin;
  final Value<double> montantMensuel;
  final Value<String> statut;
  final Value<String?> modeReglement;
  final Value<DateTime> createdAt;
  const AbonnementsCompanion({
    this.id = const Value.absent(),
    this.venteId = const Value.absent(),
    this.dateDebut = const Value.absent(),
    this.dateFin = const Value.absent(),
    this.montantMensuel = const Value.absent(),
    this.statut = const Value.absent(),
    this.modeReglement = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AbonnementsCompanion.insert({
    this.id = const Value.absent(),
    required int venteId,
    required DateTime dateDebut,
    this.dateFin = const Value.absent(),
    required double montantMensuel,
    this.statut = const Value.absent(),
    this.modeReglement = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : venteId = Value(venteId),
        dateDebut = Value(dateDebut),
        montantMensuel = Value(montantMensuel);
  static Insertable<Abonnement> custom({
    Expression<int>? id,
    Expression<int>? venteId,
    Expression<DateTime>? dateDebut,
    Expression<DateTime>? dateFin,
    Expression<double>? montantMensuel,
    Expression<String>? statut,
    Expression<String>? modeReglement,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (venteId != null) 'vente_id': venteId,
      if (dateDebut != null) 'date_debut': dateDebut,
      if (dateFin != null) 'date_fin': dateFin,
      if (montantMensuel != null) 'montant_mensuel': montantMensuel,
      if (statut != null) 'statut': statut,
      if (modeReglement != null) 'mode_reglement': modeReglement,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AbonnementsCompanion copyWith(
      {Value<int>? id,
      Value<int>? venteId,
      Value<DateTime>? dateDebut,
      Value<DateTime?>? dateFin,
      Value<double>? montantMensuel,
      Value<String>? statut,
      Value<String?>? modeReglement,
      Value<DateTime>? createdAt}) {
    return AbonnementsCompanion(
      id: id ?? this.id,
      venteId: venteId ?? this.venteId,
      dateDebut: dateDebut ?? this.dateDebut,
      dateFin: dateFin ?? this.dateFin,
      montantMensuel: montantMensuel ?? this.montantMensuel,
      statut: statut ?? this.statut,
      modeReglement: modeReglement ?? this.modeReglement,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (venteId.present) {
      map['vente_id'] = Variable<int>(venteId.value);
    }
    if (dateDebut.present) {
      map['date_debut'] = Variable<DateTime>(dateDebut.value);
    }
    if (dateFin.present) {
      map['date_fin'] = Variable<DateTime>(dateFin.value);
    }
    if (montantMensuel.present) {
      map['montant_mensuel'] = Variable<double>(montantMensuel.value);
    }
    if (statut.present) {
      map['statut'] = Variable<String>(statut.value);
    }
    if (modeReglement.present) {
      map['mode_reglement'] = Variable<String>(modeReglement.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AbonnementsCompanion(')
          ..write('id: $id, ')
          ..write('venteId: $venteId, ')
          ..write('dateDebut: $dateDebut, ')
          ..write('dateFin: $dateFin, ')
          ..write('montantMensuel: $montantMensuel, ')
          ..write('statut: $statut, ')
          ..write('modeReglement: $modeReglement, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PaiementsTable extends Paiements
    with TableInfo<$PaiementsTable, Paiement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaiementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _abonnementIdMeta =
      const VerificationMeta('abonnementId');
  @override
  late final GeneratedColumn<int> abonnementId = GeneratedColumn<int>(
      'abonnement_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES abonnements (id)'));
  static const VerificationMeta _montantMeta =
      const VerificationMeta('montant');
  @override
  late final GeneratedColumn<double> montant = GeneratedColumn<double>(
      'montant', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _datePaiementMeta =
      const VerificationMeta('datePaiement');
  @override
  late final GeneratedColumn<DateTime> datePaiement = GeneratedColumn<DateTime>(
      'date_paiement', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
      'mode', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _referenceMeta =
      const VerificationMeta('reference');
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
      'reference', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _agentIdMeta =
      const VerificationMeta('agentId');
  @override
  late final GeneratedColumn<int> agentId = GeneratedColumn<int>(
      'agent_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES utilisateurs (id)'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        abonnementId,
        montant,
        datePaiement,
        mode,
        reference,
        agentId,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'paiements';
  @override
  VerificationContext validateIntegrity(Insertable<Paiement> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('abonnement_id')) {
      context.handle(
          _abonnementIdMeta,
          abonnementId.isAcceptableOrUnknown(
              data['abonnement_id']!, _abonnementIdMeta));
    } else if (isInserting) {
      context.missing(_abonnementIdMeta);
    }
    if (data.containsKey('montant')) {
      context.handle(_montantMeta,
          montant.isAcceptableOrUnknown(data['montant']!, _montantMeta));
    } else if (isInserting) {
      context.missing(_montantMeta);
    }
    if (data.containsKey('date_paiement')) {
      context.handle(
          _datePaiementMeta,
          datePaiement.isAcceptableOrUnknown(
              data['date_paiement']!, _datePaiementMeta));
    } else if (isInserting) {
      context.missing(_datePaiementMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
          _modeMeta, mode.isAcceptableOrUnknown(data['mode']!, _modeMeta));
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('reference')) {
      context.handle(_referenceMeta,
          reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta));
    }
    if (data.containsKey('agent_id')) {
      context.handle(_agentIdMeta,
          agentId.isAcceptableOrUnknown(data['agent_id']!, _agentIdMeta));
    } else if (isInserting) {
      context.missing(_agentIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Paiement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Paiement(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      abonnementId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}abonnement_id'])!,
      montant: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}montant'])!,
      datePaiement: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}date_paiement'])!,
      mode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mode'])!,
      reference: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reference']),
      agentId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}agent_id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $PaiementsTable createAlias(String alias) {
    return $PaiementsTable(attachedDatabase, alias);
  }
}

class Paiement extends DataClass implements Insertable<Paiement> {
  final int id;
  final int abonnementId;
  final double montant;
  final DateTime datePaiement;
  final String mode;
  final String? reference;
  final int agentId;
  final DateTime createdAt;
  const Paiement(
      {required this.id,
      required this.abonnementId,
      required this.montant,
      required this.datePaiement,
      required this.mode,
      this.reference,
      required this.agentId,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['abonnement_id'] = Variable<int>(abonnementId);
    map['montant'] = Variable<double>(montant);
    map['date_paiement'] = Variable<DateTime>(datePaiement);
    map['mode'] = Variable<String>(mode);
    if (!nullToAbsent || reference != null) {
      map['reference'] = Variable<String>(reference);
    }
    map['agent_id'] = Variable<int>(agentId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PaiementsCompanion toCompanion(bool nullToAbsent) {
    return PaiementsCompanion(
      id: Value(id),
      abonnementId: Value(abonnementId),
      montant: Value(montant),
      datePaiement: Value(datePaiement),
      mode: Value(mode),
      reference: reference == null && nullToAbsent
          ? const Value.absent()
          : Value(reference),
      agentId: Value(agentId),
      createdAt: Value(createdAt),
    );
  }

  factory Paiement.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Paiement(
      id: serializer.fromJson<int>(json['id']),
      abonnementId: serializer.fromJson<int>(json['abonnementId']),
      montant: serializer.fromJson<double>(json['montant']),
      datePaiement: serializer.fromJson<DateTime>(json['datePaiement']),
      mode: serializer.fromJson<String>(json['mode']),
      reference: serializer.fromJson<String?>(json['reference']),
      agentId: serializer.fromJson<int>(json['agentId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'abonnementId': serializer.toJson<int>(abonnementId),
      'montant': serializer.toJson<double>(montant),
      'datePaiement': serializer.toJson<DateTime>(datePaiement),
      'mode': serializer.toJson<String>(mode),
      'reference': serializer.toJson<String?>(reference),
      'agentId': serializer.toJson<int>(agentId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Paiement copyWith(
          {int? id,
          int? abonnementId,
          double? montant,
          DateTime? datePaiement,
          String? mode,
          Value<String?> reference = const Value.absent(),
          int? agentId,
          DateTime? createdAt}) =>
      Paiement(
        id: id ?? this.id,
        abonnementId: abonnementId ?? this.abonnementId,
        montant: montant ?? this.montant,
        datePaiement: datePaiement ?? this.datePaiement,
        mode: mode ?? this.mode,
        reference: reference.present ? reference.value : this.reference,
        agentId: agentId ?? this.agentId,
        createdAt: createdAt ?? this.createdAt,
      );
  Paiement copyWithCompanion(PaiementsCompanion data) {
    return Paiement(
      id: data.id.present ? data.id.value : this.id,
      abonnementId: data.abonnementId.present
          ? data.abonnementId.value
          : this.abonnementId,
      montant: data.montant.present ? data.montant.value : this.montant,
      datePaiement: data.datePaiement.present
          ? data.datePaiement.value
          : this.datePaiement,
      mode: data.mode.present ? data.mode.value : this.mode,
      reference: data.reference.present ? data.reference.value : this.reference,
      agentId: data.agentId.present ? data.agentId.value : this.agentId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Paiement(')
          ..write('id: $id, ')
          ..write('abonnementId: $abonnementId, ')
          ..write('montant: $montant, ')
          ..write('datePaiement: $datePaiement, ')
          ..write('mode: $mode, ')
          ..write('reference: $reference, ')
          ..write('agentId: $agentId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, abonnementId, montant, datePaiement, mode,
      reference, agentId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Paiement &&
          other.id == this.id &&
          other.abonnementId == this.abonnementId &&
          other.montant == this.montant &&
          other.datePaiement == this.datePaiement &&
          other.mode == this.mode &&
          other.reference == this.reference &&
          other.agentId == this.agentId &&
          other.createdAt == this.createdAt);
}

class PaiementsCompanion extends UpdateCompanion<Paiement> {
  final Value<int> id;
  final Value<int> abonnementId;
  final Value<double> montant;
  final Value<DateTime> datePaiement;
  final Value<String> mode;
  final Value<String?> reference;
  final Value<int> agentId;
  final Value<DateTime> createdAt;
  const PaiementsCompanion({
    this.id = const Value.absent(),
    this.abonnementId = const Value.absent(),
    this.montant = const Value.absent(),
    this.datePaiement = const Value.absent(),
    this.mode = const Value.absent(),
    this.reference = const Value.absent(),
    this.agentId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PaiementsCompanion.insert({
    this.id = const Value.absent(),
    required int abonnementId,
    required double montant,
    required DateTime datePaiement,
    required String mode,
    this.reference = const Value.absent(),
    required int agentId,
    this.createdAt = const Value.absent(),
  })  : abonnementId = Value(abonnementId),
        montant = Value(montant),
        datePaiement = Value(datePaiement),
        mode = Value(mode),
        agentId = Value(agentId);
  static Insertable<Paiement> custom({
    Expression<int>? id,
    Expression<int>? abonnementId,
    Expression<double>? montant,
    Expression<DateTime>? datePaiement,
    Expression<String>? mode,
    Expression<String>? reference,
    Expression<int>? agentId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (abonnementId != null) 'abonnement_id': abonnementId,
      if (montant != null) 'montant': montant,
      if (datePaiement != null) 'date_paiement': datePaiement,
      if (mode != null) 'mode': mode,
      if (reference != null) 'reference': reference,
      if (agentId != null) 'agent_id': agentId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PaiementsCompanion copyWith(
      {Value<int>? id,
      Value<int>? abonnementId,
      Value<double>? montant,
      Value<DateTime>? datePaiement,
      Value<String>? mode,
      Value<String?>? reference,
      Value<int>? agentId,
      Value<DateTime>? createdAt}) {
    return PaiementsCompanion(
      id: id ?? this.id,
      abonnementId: abonnementId ?? this.abonnementId,
      montant: montant ?? this.montant,
      datePaiement: datePaiement ?? this.datePaiement,
      mode: mode ?? this.mode,
      reference: reference ?? this.reference,
      agentId: agentId ?? this.agentId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (abonnementId.present) {
      map['abonnement_id'] = Variable<int>(abonnementId.value);
    }
    if (montant.present) {
      map['montant'] = Variable<double>(montant.value);
    }
    if (datePaiement.present) {
      map['date_paiement'] = Variable<DateTime>(datePaiement.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
    }
    if (agentId.present) {
      map['agent_id'] = Variable<int>(agentId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaiementsCompanion(')
          ..write('id: $id, ')
          ..write('abonnementId: $abonnementId, ')
          ..write('montant: $montant, ')
          ..write('datePaiement: $datePaiement, ')
          ..write('mode: $mode, ')
          ..write('reference: $reference, ')
          ..write('agentId: $agentId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $InstallationsTable extends Installations
    with TableInfo<$InstallationsTable, Installation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstallationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _venteIdMeta =
      const VerificationMeta('venteId');
  @override
  late final GeneratedColumn<int> venteId = GeneratedColumn<int>(
      'vente_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES ventes (id)'));
  static const VerificationMeta _technicienIdMeta =
      const VerificationMeta('technicienId');
  @override
  late final GeneratedColumn<int> technicienId = GeneratedColumn<int>(
      'technicien_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES utilisateurs (id)'));
  static const VerificationMeta _datePrevueMeta =
      const VerificationMeta('datePrevue');
  @override
  late final GeneratedColumn<DateTime> datePrevue = GeneratedColumn<DateTime>(
      'date_prevue', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _dateReelleMeta =
      const VerificationMeta('dateReelle');
  @override
  late final GeneratedColumn<DateTime> dateReelle = GeneratedColumn<DateTime>(
      'date_reelle', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _signalPctMeta =
      const VerificationMeta('signalPct');
  @override
  late final GeneratedColumn<double> signalPct = GeneratedColumn<double>(
      'signal_pct', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _azimutMeta = const VerificationMeta('azimut');
  @override
  late final GeneratedColumn<double> azimut = GeneratedColumn<double>(
      'azimut', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _elevationMeta =
      const VerificationMeta('elevation');
  @override
  late final GeneratedColumn<double> elevation = GeneratedColumn<double>(
      'elevation', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _longueurCableMeta =
      const VerificationMeta('longueurCable');
  @override
  late final GeneratedColumn<double> longueurCable = GeneratedColumn<double>(
      'longueur_cable', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _photosPathsMeta =
      const VerificationMeta('photosPaths');
  @override
  late final GeneratedColumn<String> photosPaths = GeneratedColumn<String>(
      'photos_paths', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _rapportPathMeta =
      const VerificationMeta('rapportPath');
  @override
  late final GeneratedColumn<String> rapportPath = GeneratedColumn<String>(
      'rapport_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _checklistCompleteMeta =
      const VerificationMeta('checklistComplete');
  @override
  late final GeneratedColumn<bool> checklistComplete = GeneratedColumn<bool>(
      'checklist_complete', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("checklist_complete" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _statutMeta = const VerificationMeta('statut');
  @override
  late final GeneratedColumn<String> statut = GeneratedColumn<String>(
      'statut', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('planifie'));
  static const VerificationMeta _signatureClientPathMeta =
      const VerificationMeta('signatureClientPath');
  @override
  late final GeneratedColumn<String> signatureClientPath =
      GeneratedColumn<String>('signature_client_path', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        venteId,
        technicienId,
        datePrevue,
        dateReelle,
        signalPct,
        azimut,
        elevation,
        longueurCable,
        photosPaths,
        rapportPath,
        checklistComplete,
        statut,
        signatureClientPath,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'installations';
  @override
  VerificationContext validateIntegrity(Insertable<Installation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vente_id')) {
      context.handle(_venteIdMeta,
          venteId.isAcceptableOrUnknown(data['vente_id']!, _venteIdMeta));
    } else if (isInserting) {
      context.missing(_venteIdMeta);
    }
    if (data.containsKey('technicien_id')) {
      context.handle(
          _technicienIdMeta,
          technicienId.isAcceptableOrUnknown(
              data['technicien_id']!, _technicienIdMeta));
    } else if (isInserting) {
      context.missing(_technicienIdMeta);
    }
    if (data.containsKey('date_prevue')) {
      context.handle(
          _datePrevueMeta,
          datePrevue.isAcceptableOrUnknown(
              data['date_prevue']!, _datePrevueMeta));
    } else if (isInserting) {
      context.missing(_datePrevueMeta);
    }
    if (data.containsKey('date_reelle')) {
      context.handle(
          _dateReelleMeta,
          dateReelle.isAcceptableOrUnknown(
              data['date_reelle']!, _dateReelleMeta));
    }
    if (data.containsKey('signal_pct')) {
      context.handle(_signalPctMeta,
          signalPct.isAcceptableOrUnknown(data['signal_pct']!, _signalPctMeta));
    }
    if (data.containsKey('azimut')) {
      context.handle(_azimutMeta,
          azimut.isAcceptableOrUnknown(data['azimut']!, _azimutMeta));
    }
    if (data.containsKey('elevation')) {
      context.handle(_elevationMeta,
          elevation.isAcceptableOrUnknown(data['elevation']!, _elevationMeta));
    }
    if (data.containsKey('longueur_cable')) {
      context.handle(
          _longueurCableMeta,
          longueurCable.isAcceptableOrUnknown(
              data['longueur_cable']!, _longueurCableMeta));
    }
    if (data.containsKey('photos_paths')) {
      context.handle(
          _photosPathsMeta,
          photosPaths.isAcceptableOrUnknown(
              data['photos_paths']!, _photosPathsMeta));
    }
    if (data.containsKey('rapport_path')) {
      context.handle(
          _rapportPathMeta,
          rapportPath.isAcceptableOrUnknown(
              data['rapport_path']!, _rapportPathMeta));
    }
    if (data.containsKey('checklist_complete')) {
      context.handle(
          _checklistCompleteMeta,
          checklistComplete.isAcceptableOrUnknown(
              data['checklist_complete']!, _checklistCompleteMeta));
    }
    if (data.containsKey('statut')) {
      context.handle(_statutMeta,
          statut.isAcceptableOrUnknown(data['statut']!, _statutMeta));
    }
    if (data.containsKey('signature_client_path')) {
      context.handle(
          _signatureClientPathMeta,
          signatureClientPath.isAcceptableOrUnknown(
              data['signature_client_path']!, _signatureClientPathMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Installation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Installation(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      venteId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}vente_id'])!,
      technicienId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}technicien_id'])!,
      datePrevue: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date_prevue'])!,
      dateReelle: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date_reelle']),
      signalPct: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}signal_pct']),
      azimut: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}azimut']),
      elevation: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}elevation']),
      longueurCable: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longueur_cable']),
      photosPaths: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}photos_paths']),
      rapportPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}rapport_path']),
      checklistComplete: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}checklist_complete'])!,
      statut: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}statut'])!,
      signatureClientPath: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}signature_client_path']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $InstallationsTable createAlias(String alias) {
    return $InstallationsTable(attachedDatabase, alias);
  }
}

class Installation extends DataClass implements Insertable<Installation> {
  final int id;
  final int venteId;
  final int technicienId;
  final DateTime datePrevue;
  final DateTime? dateReelle;
  final double? signalPct;
  final double? azimut;
  final double? elevation;
  final double? longueurCable;
  final String? photosPaths;
  final String? rapportPath;
  final bool checklistComplete;
  final String statut;
  final String? signatureClientPath;
  final DateTime createdAt;
  const Installation(
      {required this.id,
      required this.venteId,
      required this.technicienId,
      required this.datePrevue,
      this.dateReelle,
      this.signalPct,
      this.azimut,
      this.elevation,
      this.longueurCable,
      this.photosPaths,
      this.rapportPath,
      required this.checklistComplete,
      required this.statut,
      this.signatureClientPath,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vente_id'] = Variable<int>(venteId);
    map['technicien_id'] = Variable<int>(technicienId);
    map['date_prevue'] = Variable<DateTime>(datePrevue);
    if (!nullToAbsent || dateReelle != null) {
      map['date_reelle'] = Variable<DateTime>(dateReelle);
    }
    if (!nullToAbsent || signalPct != null) {
      map['signal_pct'] = Variable<double>(signalPct);
    }
    if (!nullToAbsent || azimut != null) {
      map['azimut'] = Variable<double>(azimut);
    }
    if (!nullToAbsent || elevation != null) {
      map['elevation'] = Variable<double>(elevation);
    }
    if (!nullToAbsent || longueurCable != null) {
      map['longueur_cable'] = Variable<double>(longueurCable);
    }
    if (!nullToAbsent || photosPaths != null) {
      map['photos_paths'] = Variable<String>(photosPaths);
    }
    if (!nullToAbsent || rapportPath != null) {
      map['rapport_path'] = Variable<String>(rapportPath);
    }
    map['checklist_complete'] = Variable<bool>(checklistComplete);
    map['statut'] = Variable<String>(statut);
    if (!nullToAbsent || signatureClientPath != null) {
      map['signature_client_path'] = Variable<String>(signatureClientPath);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  InstallationsCompanion toCompanion(bool nullToAbsent) {
    return InstallationsCompanion(
      id: Value(id),
      venteId: Value(venteId),
      technicienId: Value(technicienId),
      datePrevue: Value(datePrevue),
      dateReelle: dateReelle == null && nullToAbsent
          ? const Value.absent()
          : Value(dateReelle),
      signalPct: signalPct == null && nullToAbsent
          ? const Value.absent()
          : Value(signalPct),
      azimut:
          azimut == null && nullToAbsent ? const Value.absent() : Value(azimut),
      elevation: elevation == null && nullToAbsent
          ? const Value.absent()
          : Value(elevation),
      longueurCable: longueurCable == null && nullToAbsent
          ? const Value.absent()
          : Value(longueurCable),
      photosPaths: photosPaths == null && nullToAbsent
          ? const Value.absent()
          : Value(photosPaths),
      rapportPath: rapportPath == null && nullToAbsent
          ? const Value.absent()
          : Value(rapportPath),
      checklistComplete: Value(checklistComplete),
      statut: Value(statut),
      signatureClientPath: signatureClientPath == null && nullToAbsent
          ? const Value.absent()
          : Value(signatureClientPath),
      createdAt: Value(createdAt),
    );
  }

  factory Installation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Installation(
      id: serializer.fromJson<int>(json['id']),
      venteId: serializer.fromJson<int>(json['venteId']),
      technicienId: serializer.fromJson<int>(json['technicienId']),
      datePrevue: serializer.fromJson<DateTime>(json['datePrevue']),
      dateReelle: serializer.fromJson<DateTime?>(json['dateReelle']),
      signalPct: serializer.fromJson<double?>(json['signalPct']),
      azimut: serializer.fromJson<double?>(json['azimut']),
      elevation: serializer.fromJson<double?>(json['elevation']),
      longueurCable: serializer.fromJson<double?>(json['longueurCable']),
      photosPaths: serializer.fromJson<String?>(json['photosPaths']),
      rapportPath: serializer.fromJson<String?>(json['rapportPath']),
      checklistComplete: serializer.fromJson<bool>(json['checklistComplete']),
      statut: serializer.fromJson<String>(json['statut']),
      signatureClientPath:
          serializer.fromJson<String?>(json['signatureClientPath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'venteId': serializer.toJson<int>(venteId),
      'technicienId': serializer.toJson<int>(technicienId),
      'datePrevue': serializer.toJson<DateTime>(datePrevue),
      'dateReelle': serializer.toJson<DateTime?>(dateReelle),
      'signalPct': serializer.toJson<double?>(signalPct),
      'azimut': serializer.toJson<double?>(azimut),
      'elevation': serializer.toJson<double?>(elevation),
      'longueurCable': serializer.toJson<double?>(longueurCable),
      'photosPaths': serializer.toJson<String?>(photosPaths),
      'rapportPath': serializer.toJson<String?>(rapportPath),
      'checklistComplete': serializer.toJson<bool>(checklistComplete),
      'statut': serializer.toJson<String>(statut),
      'signatureClientPath': serializer.toJson<String?>(signatureClientPath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Installation copyWith(
          {int? id,
          int? venteId,
          int? technicienId,
          DateTime? datePrevue,
          Value<DateTime?> dateReelle = const Value.absent(),
          Value<double?> signalPct = const Value.absent(),
          Value<double?> azimut = const Value.absent(),
          Value<double?> elevation = const Value.absent(),
          Value<double?> longueurCable = const Value.absent(),
          Value<String?> photosPaths = const Value.absent(),
          Value<String?> rapportPath = const Value.absent(),
          bool? checklistComplete,
          String? statut,
          Value<String?> signatureClientPath = const Value.absent(),
          DateTime? createdAt}) =>
      Installation(
        id: id ?? this.id,
        venteId: venteId ?? this.venteId,
        technicienId: technicienId ?? this.technicienId,
        datePrevue: datePrevue ?? this.datePrevue,
        dateReelle: dateReelle.present ? dateReelle.value : this.dateReelle,
        signalPct: signalPct.present ? signalPct.value : this.signalPct,
        azimut: azimut.present ? azimut.value : this.azimut,
        elevation: elevation.present ? elevation.value : this.elevation,
        longueurCable:
            longueurCable.present ? longueurCable.value : this.longueurCable,
        photosPaths: photosPaths.present ? photosPaths.value : this.photosPaths,
        rapportPath: rapportPath.present ? rapportPath.value : this.rapportPath,
        checklistComplete: checklistComplete ?? this.checklistComplete,
        statut: statut ?? this.statut,
        signatureClientPath: signatureClientPath.present
            ? signatureClientPath.value
            : this.signatureClientPath,
        createdAt: createdAt ?? this.createdAt,
      );
  Installation copyWithCompanion(InstallationsCompanion data) {
    return Installation(
      id: data.id.present ? data.id.value : this.id,
      venteId: data.venteId.present ? data.venteId.value : this.venteId,
      technicienId: data.technicienId.present
          ? data.technicienId.value
          : this.technicienId,
      datePrevue:
          data.datePrevue.present ? data.datePrevue.value : this.datePrevue,
      dateReelle:
          data.dateReelle.present ? data.dateReelle.value : this.dateReelle,
      signalPct: data.signalPct.present ? data.signalPct.value : this.signalPct,
      azimut: data.azimut.present ? data.azimut.value : this.azimut,
      elevation: data.elevation.present ? data.elevation.value : this.elevation,
      longueurCable: data.longueurCable.present
          ? data.longueurCable.value
          : this.longueurCable,
      photosPaths:
          data.photosPaths.present ? data.photosPaths.value : this.photosPaths,
      rapportPath:
          data.rapportPath.present ? data.rapportPath.value : this.rapportPath,
      checklistComplete: data.checklistComplete.present
          ? data.checklistComplete.value
          : this.checklistComplete,
      statut: data.statut.present ? data.statut.value : this.statut,
      signatureClientPath: data.signatureClientPath.present
          ? data.signatureClientPath.value
          : this.signatureClientPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Installation(')
          ..write('id: $id, ')
          ..write('venteId: $venteId, ')
          ..write('technicienId: $technicienId, ')
          ..write('datePrevue: $datePrevue, ')
          ..write('dateReelle: $dateReelle, ')
          ..write('signalPct: $signalPct, ')
          ..write('azimut: $azimut, ')
          ..write('elevation: $elevation, ')
          ..write('longueurCable: $longueurCable, ')
          ..write('photosPaths: $photosPaths, ')
          ..write('rapportPath: $rapportPath, ')
          ..write('checklistComplete: $checklistComplete, ')
          ..write('statut: $statut, ')
          ..write('signatureClientPath: $signatureClientPath, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      venteId,
      technicienId,
      datePrevue,
      dateReelle,
      signalPct,
      azimut,
      elevation,
      longueurCable,
      photosPaths,
      rapportPath,
      checklistComplete,
      statut,
      signatureClientPath,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Installation &&
          other.id == this.id &&
          other.venteId == this.venteId &&
          other.technicienId == this.technicienId &&
          other.datePrevue == this.datePrevue &&
          other.dateReelle == this.dateReelle &&
          other.signalPct == this.signalPct &&
          other.azimut == this.azimut &&
          other.elevation == this.elevation &&
          other.longueurCable == this.longueurCable &&
          other.photosPaths == this.photosPaths &&
          other.rapportPath == this.rapportPath &&
          other.checklistComplete == this.checklistComplete &&
          other.statut == this.statut &&
          other.signatureClientPath == this.signatureClientPath &&
          other.createdAt == this.createdAt);
}

class InstallationsCompanion extends UpdateCompanion<Installation> {
  final Value<int> id;
  final Value<int> venteId;
  final Value<int> technicienId;
  final Value<DateTime> datePrevue;
  final Value<DateTime?> dateReelle;
  final Value<double?> signalPct;
  final Value<double?> azimut;
  final Value<double?> elevation;
  final Value<double?> longueurCable;
  final Value<String?> photosPaths;
  final Value<String?> rapportPath;
  final Value<bool> checklistComplete;
  final Value<String> statut;
  final Value<String?> signatureClientPath;
  final Value<DateTime> createdAt;
  const InstallationsCompanion({
    this.id = const Value.absent(),
    this.venteId = const Value.absent(),
    this.technicienId = const Value.absent(),
    this.datePrevue = const Value.absent(),
    this.dateReelle = const Value.absent(),
    this.signalPct = const Value.absent(),
    this.azimut = const Value.absent(),
    this.elevation = const Value.absent(),
    this.longueurCable = const Value.absent(),
    this.photosPaths = const Value.absent(),
    this.rapportPath = const Value.absent(),
    this.checklistComplete = const Value.absent(),
    this.statut = const Value.absent(),
    this.signatureClientPath = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  InstallationsCompanion.insert({
    this.id = const Value.absent(),
    required int venteId,
    required int technicienId,
    required DateTime datePrevue,
    this.dateReelle = const Value.absent(),
    this.signalPct = const Value.absent(),
    this.azimut = const Value.absent(),
    this.elevation = const Value.absent(),
    this.longueurCable = const Value.absent(),
    this.photosPaths = const Value.absent(),
    this.rapportPath = const Value.absent(),
    this.checklistComplete = const Value.absent(),
    this.statut = const Value.absent(),
    this.signatureClientPath = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : venteId = Value(venteId),
        technicienId = Value(technicienId),
        datePrevue = Value(datePrevue);
  static Insertable<Installation> custom({
    Expression<int>? id,
    Expression<int>? venteId,
    Expression<int>? technicienId,
    Expression<DateTime>? datePrevue,
    Expression<DateTime>? dateReelle,
    Expression<double>? signalPct,
    Expression<double>? azimut,
    Expression<double>? elevation,
    Expression<double>? longueurCable,
    Expression<String>? photosPaths,
    Expression<String>? rapportPath,
    Expression<bool>? checklistComplete,
    Expression<String>? statut,
    Expression<String>? signatureClientPath,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (venteId != null) 'vente_id': venteId,
      if (technicienId != null) 'technicien_id': technicienId,
      if (datePrevue != null) 'date_prevue': datePrevue,
      if (dateReelle != null) 'date_reelle': dateReelle,
      if (signalPct != null) 'signal_pct': signalPct,
      if (azimut != null) 'azimut': azimut,
      if (elevation != null) 'elevation': elevation,
      if (longueurCable != null) 'longueur_cable': longueurCable,
      if (photosPaths != null) 'photos_paths': photosPaths,
      if (rapportPath != null) 'rapport_path': rapportPath,
      if (checklistComplete != null) 'checklist_complete': checklistComplete,
      if (statut != null) 'statut': statut,
      if (signatureClientPath != null)
        'signature_client_path': signatureClientPath,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  InstallationsCompanion copyWith(
      {Value<int>? id,
      Value<int>? venteId,
      Value<int>? technicienId,
      Value<DateTime>? datePrevue,
      Value<DateTime?>? dateReelle,
      Value<double?>? signalPct,
      Value<double?>? azimut,
      Value<double?>? elevation,
      Value<double?>? longueurCable,
      Value<String?>? photosPaths,
      Value<String?>? rapportPath,
      Value<bool>? checklistComplete,
      Value<String>? statut,
      Value<String?>? signatureClientPath,
      Value<DateTime>? createdAt}) {
    return InstallationsCompanion(
      id: id ?? this.id,
      venteId: venteId ?? this.venteId,
      technicienId: technicienId ?? this.technicienId,
      datePrevue: datePrevue ?? this.datePrevue,
      dateReelle: dateReelle ?? this.dateReelle,
      signalPct: signalPct ?? this.signalPct,
      azimut: azimut ?? this.azimut,
      elevation: elevation ?? this.elevation,
      longueurCable: longueurCable ?? this.longueurCable,
      photosPaths: photosPaths ?? this.photosPaths,
      rapportPath: rapportPath ?? this.rapportPath,
      checklistComplete: checklistComplete ?? this.checklistComplete,
      statut: statut ?? this.statut,
      signatureClientPath: signatureClientPath ?? this.signatureClientPath,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (venteId.present) {
      map['vente_id'] = Variable<int>(venteId.value);
    }
    if (technicienId.present) {
      map['technicien_id'] = Variable<int>(technicienId.value);
    }
    if (datePrevue.present) {
      map['date_prevue'] = Variable<DateTime>(datePrevue.value);
    }
    if (dateReelle.present) {
      map['date_reelle'] = Variable<DateTime>(dateReelle.value);
    }
    if (signalPct.present) {
      map['signal_pct'] = Variable<double>(signalPct.value);
    }
    if (azimut.present) {
      map['azimut'] = Variable<double>(azimut.value);
    }
    if (elevation.present) {
      map['elevation'] = Variable<double>(elevation.value);
    }
    if (longueurCable.present) {
      map['longueur_cable'] = Variable<double>(longueurCable.value);
    }
    if (photosPaths.present) {
      map['photos_paths'] = Variable<String>(photosPaths.value);
    }
    if (rapportPath.present) {
      map['rapport_path'] = Variable<String>(rapportPath.value);
    }
    if (checklistComplete.present) {
      map['checklist_complete'] = Variable<bool>(checklistComplete.value);
    }
    if (statut.present) {
      map['statut'] = Variable<String>(statut.value);
    }
    if (signatureClientPath.present) {
      map['signature_client_path'] =
          Variable<String>(signatureClientPath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstallationsCompanion(')
          ..write('id: $id, ')
          ..write('venteId: $venteId, ')
          ..write('technicienId: $technicienId, ')
          ..write('datePrevue: $datePrevue, ')
          ..write('dateReelle: $dateReelle, ')
          ..write('signalPct: $signalPct, ')
          ..write('azimut: $azimut, ')
          ..write('elevation: $elevation, ')
          ..write('longueurCable: $longueurCable, ')
          ..write('photosPaths: $photosPaths, ')
          ..write('rapportPath: $rapportPath, ')
          ..write('checklistComplete: $checklistComplete, ')
          ..write('statut: $statut, ')
          ..write('signatureClientPath: $signatureClientPath, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $TicketsDepannageTable extends TicketsDepannage
    with TableInfo<$TicketsDepannageTable, TicketsDepannageData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TicketsDepannageTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _clientIdMeta =
      const VerificationMeta('clientId');
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
      'client_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES clients (id)'));
  static const VerificationMeta _assigneAMeta =
      const VerificationMeta('assigneA');
  @override
  late final GeneratedColumn<int> assigneA = GeneratedColumn<int>(
      'assigne_a', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES utilisateurs (id)'));
  static const VerificationMeta _categorieMeta =
      const VerificationMeta('categorie');
  @override
  late final GeneratedColumn<String> categorie = GeneratedColumn<String>(
      'categorie', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _codeErreurMeta =
      const VerificationMeta('codeErreur');
  @override
  late final GeneratedColumn<String> codeErreur = GeneratedColumn<String>(
      'code_erreur', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _statutMeta = const VerificationMeta('statut');
  @override
  late final GeneratedColumn<String> statut = GeneratedColumn<String>(
      'statut', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('ouvert'));
  static const VerificationMeta _etapesResolutionMeta =
      const VerificationMeta('etapesResolution');
  @override
  late final GeneratedColumn<String> etapesResolution = GeneratedColumn<String>(
      'etapes_resolution', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dateEscaladeMeta =
      const VerificationMeta('dateEscalade');
  @override
  late final GeneratedColumn<DateTime> dateEscalade = GeneratedColumn<DateTime>(
      'date_escalade', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _dateResolutionMeta =
      const VerificationMeta('dateResolution');
  @override
  late final GeneratedColumn<DateTime> dateResolution =
      GeneratedColumn<DateTime>('date_resolution', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        clientId,
        assigneA,
        categorie,
        description,
        codeErreur,
        statut,
        etapesResolution,
        dateEscalade,
        dateResolution,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tickets_depannage';
  @override
  VerificationContext validateIntegrity(
      Insertable<TicketsDepannageData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('client_id')) {
      context.handle(_clientIdMeta,
          clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta));
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('assigne_a')) {
      context.handle(_assigneAMeta,
          assigneA.isAcceptableOrUnknown(data['assigne_a']!, _assigneAMeta));
    }
    if (data.containsKey('categorie')) {
      context.handle(_categorieMeta,
          categorie.isAcceptableOrUnknown(data['categorie']!, _categorieMeta));
    } else if (isInserting) {
      context.missing(_categorieMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('code_erreur')) {
      context.handle(
          _codeErreurMeta,
          codeErreur.isAcceptableOrUnknown(
              data['code_erreur']!, _codeErreurMeta));
    }
    if (data.containsKey('statut')) {
      context.handle(_statutMeta,
          statut.isAcceptableOrUnknown(data['statut']!, _statutMeta));
    }
    if (data.containsKey('etapes_resolution')) {
      context.handle(
          _etapesResolutionMeta,
          etapesResolution.isAcceptableOrUnknown(
              data['etapes_resolution']!, _etapesResolutionMeta));
    }
    if (data.containsKey('date_escalade')) {
      context.handle(
          _dateEscaladeMeta,
          dateEscalade.isAcceptableOrUnknown(
              data['date_escalade']!, _dateEscaladeMeta));
    }
    if (data.containsKey('date_resolution')) {
      context.handle(
          _dateResolutionMeta,
          dateResolution.isAcceptableOrUnknown(
              data['date_resolution']!, _dateResolutionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TicketsDepannageData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TicketsDepannageData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      clientId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}client_id'])!,
      assigneA: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}assigne_a']),
      categorie: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}categorie'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      codeErreur: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}code_erreur']),
      statut: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}statut'])!,
      etapesResolution: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}etapes_resolution']),
      dateEscalade: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date_escalade']),
      dateResolution: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}date_resolution']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $TicketsDepannageTable createAlias(String alias) {
    return $TicketsDepannageTable(attachedDatabase, alias);
  }
}

class TicketsDepannageData extends DataClass
    implements Insertable<TicketsDepannageData> {
  final int id;
  final int clientId;
  final int? assigneA;
  final String categorie;
  final String description;
  final String? codeErreur;
  final String statut;
  final String? etapesResolution;
  final DateTime? dateEscalade;
  final DateTime? dateResolution;
  final DateTime createdAt;
  const TicketsDepannageData(
      {required this.id,
      required this.clientId,
      this.assigneA,
      required this.categorie,
      required this.description,
      this.codeErreur,
      required this.statut,
      this.etapesResolution,
      this.dateEscalade,
      this.dateResolution,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['client_id'] = Variable<int>(clientId);
    if (!nullToAbsent || assigneA != null) {
      map['assigne_a'] = Variable<int>(assigneA);
    }
    map['categorie'] = Variable<String>(categorie);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || codeErreur != null) {
      map['code_erreur'] = Variable<String>(codeErreur);
    }
    map['statut'] = Variable<String>(statut);
    if (!nullToAbsent || etapesResolution != null) {
      map['etapes_resolution'] = Variable<String>(etapesResolution);
    }
    if (!nullToAbsent || dateEscalade != null) {
      map['date_escalade'] = Variable<DateTime>(dateEscalade);
    }
    if (!nullToAbsent || dateResolution != null) {
      map['date_resolution'] = Variable<DateTime>(dateResolution);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TicketsDepannageCompanion toCompanion(bool nullToAbsent) {
    return TicketsDepannageCompanion(
      id: Value(id),
      clientId: Value(clientId),
      assigneA: assigneA == null && nullToAbsent
          ? const Value.absent()
          : Value(assigneA),
      categorie: Value(categorie),
      description: Value(description),
      codeErreur: codeErreur == null && nullToAbsent
          ? const Value.absent()
          : Value(codeErreur),
      statut: Value(statut),
      etapesResolution: etapesResolution == null && nullToAbsent
          ? const Value.absent()
          : Value(etapesResolution),
      dateEscalade: dateEscalade == null && nullToAbsent
          ? const Value.absent()
          : Value(dateEscalade),
      dateResolution: dateResolution == null && nullToAbsent
          ? const Value.absent()
          : Value(dateResolution),
      createdAt: Value(createdAt),
    );
  }

  factory TicketsDepannageData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TicketsDepannageData(
      id: serializer.fromJson<int>(json['id']),
      clientId: serializer.fromJson<int>(json['clientId']),
      assigneA: serializer.fromJson<int?>(json['assigneA']),
      categorie: serializer.fromJson<String>(json['categorie']),
      description: serializer.fromJson<String>(json['description']),
      codeErreur: serializer.fromJson<String?>(json['codeErreur']),
      statut: serializer.fromJson<String>(json['statut']),
      etapesResolution: serializer.fromJson<String?>(json['etapesResolution']),
      dateEscalade: serializer.fromJson<DateTime?>(json['dateEscalade']),
      dateResolution: serializer.fromJson<DateTime?>(json['dateResolution']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clientId': serializer.toJson<int>(clientId),
      'assigneA': serializer.toJson<int?>(assigneA),
      'categorie': serializer.toJson<String>(categorie),
      'description': serializer.toJson<String>(description),
      'codeErreur': serializer.toJson<String?>(codeErreur),
      'statut': serializer.toJson<String>(statut),
      'etapesResolution': serializer.toJson<String?>(etapesResolution),
      'dateEscalade': serializer.toJson<DateTime?>(dateEscalade),
      'dateResolution': serializer.toJson<DateTime?>(dateResolution),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  TicketsDepannageData copyWith(
          {int? id,
          int? clientId,
          Value<int?> assigneA = const Value.absent(),
          String? categorie,
          String? description,
          Value<String?> codeErreur = const Value.absent(),
          String? statut,
          Value<String?> etapesResolution = const Value.absent(),
          Value<DateTime?> dateEscalade = const Value.absent(),
          Value<DateTime?> dateResolution = const Value.absent(),
          DateTime? createdAt}) =>
      TicketsDepannageData(
        id: id ?? this.id,
        clientId: clientId ?? this.clientId,
        assigneA: assigneA.present ? assigneA.value : this.assigneA,
        categorie: categorie ?? this.categorie,
        description: description ?? this.description,
        codeErreur: codeErreur.present ? codeErreur.value : this.codeErreur,
        statut: statut ?? this.statut,
        etapesResolution: etapesResolution.present
            ? etapesResolution.value
            : this.etapesResolution,
        dateEscalade:
            dateEscalade.present ? dateEscalade.value : this.dateEscalade,
        dateResolution:
            dateResolution.present ? dateResolution.value : this.dateResolution,
        createdAt: createdAt ?? this.createdAt,
      );
  TicketsDepannageData copyWithCompanion(TicketsDepannageCompanion data) {
    return TicketsDepannageData(
      id: data.id.present ? data.id.value : this.id,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      assigneA: data.assigneA.present ? data.assigneA.value : this.assigneA,
      categorie: data.categorie.present ? data.categorie.value : this.categorie,
      description:
          data.description.present ? data.description.value : this.description,
      codeErreur:
          data.codeErreur.present ? data.codeErreur.value : this.codeErreur,
      statut: data.statut.present ? data.statut.value : this.statut,
      etapesResolution: data.etapesResolution.present
          ? data.etapesResolution.value
          : this.etapesResolution,
      dateEscalade: data.dateEscalade.present
          ? data.dateEscalade.value
          : this.dateEscalade,
      dateResolution: data.dateResolution.present
          ? data.dateResolution.value
          : this.dateResolution,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TicketsDepannageData(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('assigneA: $assigneA, ')
          ..write('categorie: $categorie, ')
          ..write('description: $description, ')
          ..write('codeErreur: $codeErreur, ')
          ..write('statut: $statut, ')
          ..write('etapesResolution: $etapesResolution, ')
          ..write('dateEscalade: $dateEscalade, ')
          ..write('dateResolution: $dateResolution, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      clientId,
      assigneA,
      categorie,
      description,
      codeErreur,
      statut,
      etapesResolution,
      dateEscalade,
      dateResolution,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TicketsDepannageData &&
          other.id == this.id &&
          other.clientId == this.clientId &&
          other.assigneA == this.assigneA &&
          other.categorie == this.categorie &&
          other.description == this.description &&
          other.codeErreur == this.codeErreur &&
          other.statut == this.statut &&
          other.etapesResolution == this.etapesResolution &&
          other.dateEscalade == this.dateEscalade &&
          other.dateResolution == this.dateResolution &&
          other.createdAt == this.createdAt);
}

class TicketsDepannageCompanion extends UpdateCompanion<TicketsDepannageData> {
  final Value<int> id;
  final Value<int> clientId;
  final Value<int?> assigneA;
  final Value<String> categorie;
  final Value<String> description;
  final Value<String?> codeErreur;
  final Value<String> statut;
  final Value<String?> etapesResolution;
  final Value<DateTime?> dateEscalade;
  final Value<DateTime?> dateResolution;
  final Value<DateTime> createdAt;
  const TicketsDepannageCompanion({
    this.id = const Value.absent(),
    this.clientId = const Value.absent(),
    this.assigneA = const Value.absent(),
    this.categorie = const Value.absent(),
    this.description = const Value.absent(),
    this.codeErreur = const Value.absent(),
    this.statut = const Value.absent(),
    this.etapesResolution = const Value.absent(),
    this.dateEscalade = const Value.absent(),
    this.dateResolution = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TicketsDepannageCompanion.insert({
    this.id = const Value.absent(),
    required int clientId,
    this.assigneA = const Value.absent(),
    required String categorie,
    required String description,
    this.codeErreur = const Value.absent(),
    this.statut = const Value.absent(),
    this.etapesResolution = const Value.absent(),
    this.dateEscalade = const Value.absent(),
    this.dateResolution = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : clientId = Value(clientId),
        categorie = Value(categorie),
        description = Value(description);
  static Insertable<TicketsDepannageData> custom({
    Expression<int>? id,
    Expression<int>? clientId,
    Expression<int>? assigneA,
    Expression<String>? categorie,
    Expression<String>? description,
    Expression<String>? codeErreur,
    Expression<String>? statut,
    Expression<String>? etapesResolution,
    Expression<DateTime>? dateEscalade,
    Expression<DateTime>? dateResolution,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientId != null) 'client_id': clientId,
      if (assigneA != null) 'assigne_a': assigneA,
      if (categorie != null) 'categorie': categorie,
      if (description != null) 'description': description,
      if (codeErreur != null) 'code_erreur': codeErreur,
      if (statut != null) 'statut': statut,
      if (etapesResolution != null) 'etapes_resolution': etapesResolution,
      if (dateEscalade != null) 'date_escalade': dateEscalade,
      if (dateResolution != null) 'date_resolution': dateResolution,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TicketsDepannageCompanion copyWith(
      {Value<int>? id,
      Value<int>? clientId,
      Value<int?>? assigneA,
      Value<String>? categorie,
      Value<String>? description,
      Value<String?>? codeErreur,
      Value<String>? statut,
      Value<String?>? etapesResolution,
      Value<DateTime?>? dateEscalade,
      Value<DateTime?>? dateResolution,
      Value<DateTime>? createdAt}) {
    return TicketsDepannageCompanion(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      assigneA: assigneA ?? this.assigneA,
      categorie: categorie ?? this.categorie,
      description: description ?? this.description,
      codeErreur: codeErreur ?? this.codeErreur,
      statut: statut ?? this.statut,
      etapesResolution: etapesResolution ?? this.etapesResolution,
      dateEscalade: dateEscalade ?? this.dateEscalade,
      dateResolution: dateResolution ?? this.dateResolution,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (assigneA.present) {
      map['assigne_a'] = Variable<int>(assigneA.value);
    }
    if (categorie.present) {
      map['categorie'] = Variable<String>(categorie.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (codeErreur.present) {
      map['code_erreur'] = Variable<String>(codeErreur.value);
    }
    if (statut.present) {
      map['statut'] = Variable<String>(statut.value);
    }
    if (etapesResolution.present) {
      map['etapes_resolution'] = Variable<String>(etapesResolution.value);
    }
    if (dateEscalade.present) {
      map['date_escalade'] = Variable<DateTime>(dateEscalade.value);
    }
    if (dateResolution.present) {
      map['date_resolution'] = Variable<DateTime>(dateResolution.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TicketsDepannageCompanion(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('assigneA: $assigneA, ')
          ..write('categorie: $categorie, ')
          ..write('description: $description, ')
          ..write('codeErreur: $codeErreur, ')
          ..write('statut: $statut, ')
          ..write('etapesResolution: $etapesResolution, ')
          ..write('dateEscalade: $dateEscalade, ')
          ..write('dateResolution: $dateResolution, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ReparationsTable extends Reparations
    with TableInfo<$ReparationsTable, Reparation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReparationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _decodeurIdMeta =
      const VerificationMeta('decodeurId');
  @override
  late final GeneratedColumn<int> decodeurId = GeneratedColumn<int>(
      'decodeur_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES decodeurs (id)'));
  static const VerificationMeta _clientIdMeta =
      const VerificationMeta('clientId');
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
      'client_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES clients (id)'));
  static const VerificationMeta _defautConstateMeta =
      const VerificationMeta('defautConstate');
  @override
  late final GeneratedColumn<String> defautConstate = GeneratedColumn<String>(
      'defaut_constate', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sousGarantieMeta =
      const VerificationMeta('sousGarantie');
  @override
  late final GeneratedColumn<bool> sousGarantie = GeneratedColumn<bool>(
      'sous_garantie', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("sous_garantie" IN (0, 1))'));
  static const VerificationMeta _statutMeta = const VerificationMeta('statut');
  @override
  late final GeneratedColumn<String> statut = GeneratedColumn<String>(
      'statut', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('recu'));
  static const VerificationMeta _notesInterneMeta =
      const VerificationMeta('notesInterne');
  @override
  late final GeneratedColumn<String> notesInterne = GeneratedColumn<String>(
      'notes_interne', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _bordereauPathMeta =
      const VerificationMeta('bordereauPath');
  @override
  late final GeneratedColumn<String> bordereauPath = GeneratedColumn<String>(
      'bordereau_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dateReceptionMeta =
      const VerificationMeta('dateReception');
  @override
  late final GeneratedColumn<DateTime> dateReception =
      GeneratedColumn<DateTime>('date_reception', aliasedName, false,
          type: DriftSqlType.dateTime,
          requiredDuringInsert: false,
          defaultValue: currentDateAndTime);
  static const VerificationMeta _dateRestitutionMeta =
      const VerificationMeta('dateRestitution');
  @override
  late final GeneratedColumn<DateTime> dateRestitution =
      GeneratedColumn<DateTime>('date_restitution', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        decodeurId,
        clientId,
        defautConstate,
        sousGarantie,
        statut,
        notesInterne,
        bordereauPath,
        dateReception,
        dateRestitution
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reparations';
  @override
  VerificationContext validateIntegrity(Insertable<Reparation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('decodeur_id')) {
      context.handle(
          _decodeurIdMeta,
          decodeurId.isAcceptableOrUnknown(
              data['decodeur_id']!, _decodeurIdMeta));
    } else if (isInserting) {
      context.missing(_decodeurIdMeta);
    }
    if (data.containsKey('client_id')) {
      context.handle(_clientIdMeta,
          clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta));
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('defaut_constate')) {
      context.handle(
          _defautConstateMeta,
          defautConstate.isAcceptableOrUnknown(
              data['defaut_constate']!, _defautConstateMeta));
    } else if (isInserting) {
      context.missing(_defautConstateMeta);
    }
    if (data.containsKey('sous_garantie')) {
      context.handle(
          _sousGarantieMeta,
          sousGarantie.isAcceptableOrUnknown(
              data['sous_garantie']!, _sousGarantieMeta));
    } else if (isInserting) {
      context.missing(_sousGarantieMeta);
    }
    if (data.containsKey('statut')) {
      context.handle(_statutMeta,
          statut.isAcceptableOrUnknown(data['statut']!, _statutMeta));
    }
    if (data.containsKey('notes_interne')) {
      context.handle(
          _notesInterneMeta,
          notesInterne.isAcceptableOrUnknown(
              data['notes_interne']!, _notesInterneMeta));
    }
    if (data.containsKey('bordereau_path')) {
      context.handle(
          _bordereauPathMeta,
          bordereauPath.isAcceptableOrUnknown(
              data['bordereau_path']!, _bordereauPathMeta));
    }
    if (data.containsKey('date_reception')) {
      context.handle(
          _dateReceptionMeta,
          dateReception.isAcceptableOrUnknown(
              data['date_reception']!, _dateReceptionMeta));
    }
    if (data.containsKey('date_restitution')) {
      context.handle(
          _dateRestitutionMeta,
          dateRestitution.isAcceptableOrUnknown(
              data['date_restitution']!, _dateRestitutionMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Reparation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Reparation(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      decodeurId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}decodeur_id'])!,
      clientId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}client_id'])!,
      defautConstate: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}defaut_constate'])!,
      sousGarantie: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}sous_garantie'])!,
      statut: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}statut'])!,
      notesInterne: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes_interne']),
      bordereauPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bordereau_path']),
      dateReception: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}date_reception'])!,
      dateRestitution: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}date_restitution']),
    );
  }

  @override
  $ReparationsTable createAlias(String alias) {
    return $ReparationsTable(attachedDatabase, alias);
  }
}

class Reparation extends DataClass implements Insertable<Reparation> {
  final int id;
  final int decodeurId;
  final int clientId;
  final String defautConstate;
  final bool sousGarantie;
  final String statut;
  final String? notesInterne;
  final String? bordereauPath;
  final DateTime dateReception;
  final DateTime? dateRestitution;
  const Reparation(
      {required this.id,
      required this.decodeurId,
      required this.clientId,
      required this.defautConstate,
      required this.sousGarantie,
      required this.statut,
      this.notesInterne,
      this.bordereauPath,
      required this.dateReception,
      this.dateRestitution});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['decodeur_id'] = Variable<int>(decodeurId);
    map['client_id'] = Variable<int>(clientId);
    map['defaut_constate'] = Variable<String>(defautConstate);
    map['sous_garantie'] = Variable<bool>(sousGarantie);
    map['statut'] = Variable<String>(statut);
    if (!nullToAbsent || notesInterne != null) {
      map['notes_interne'] = Variable<String>(notesInterne);
    }
    if (!nullToAbsent || bordereauPath != null) {
      map['bordereau_path'] = Variable<String>(bordereauPath);
    }
    map['date_reception'] = Variable<DateTime>(dateReception);
    if (!nullToAbsent || dateRestitution != null) {
      map['date_restitution'] = Variable<DateTime>(dateRestitution);
    }
    return map;
  }

  ReparationsCompanion toCompanion(bool nullToAbsent) {
    return ReparationsCompanion(
      id: Value(id),
      decodeurId: Value(decodeurId),
      clientId: Value(clientId),
      defautConstate: Value(defautConstate),
      sousGarantie: Value(sousGarantie),
      statut: Value(statut),
      notesInterne: notesInterne == null && nullToAbsent
          ? const Value.absent()
          : Value(notesInterne),
      bordereauPath: bordereauPath == null && nullToAbsent
          ? const Value.absent()
          : Value(bordereauPath),
      dateReception: Value(dateReception),
      dateRestitution: dateRestitution == null && nullToAbsent
          ? const Value.absent()
          : Value(dateRestitution),
    );
  }

  factory Reparation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Reparation(
      id: serializer.fromJson<int>(json['id']),
      decodeurId: serializer.fromJson<int>(json['decodeurId']),
      clientId: serializer.fromJson<int>(json['clientId']),
      defautConstate: serializer.fromJson<String>(json['defautConstate']),
      sousGarantie: serializer.fromJson<bool>(json['sousGarantie']),
      statut: serializer.fromJson<String>(json['statut']),
      notesInterne: serializer.fromJson<String?>(json['notesInterne']),
      bordereauPath: serializer.fromJson<String?>(json['bordereauPath']),
      dateReception: serializer.fromJson<DateTime>(json['dateReception']),
      dateRestitution: serializer.fromJson<DateTime?>(json['dateRestitution']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'decodeurId': serializer.toJson<int>(decodeurId),
      'clientId': serializer.toJson<int>(clientId),
      'defautConstate': serializer.toJson<String>(defautConstate),
      'sousGarantie': serializer.toJson<bool>(sousGarantie),
      'statut': serializer.toJson<String>(statut),
      'notesInterne': serializer.toJson<String?>(notesInterne),
      'bordereauPath': serializer.toJson<String?>(bordereauPath),
      'dateReception': serializer.toJson<DateTime>(dateReception),
      'dateRestitution': serializer.toJson<DateTime?>(dateRestitution),
    };
  }

  Reparation copyWith(
          {int? id,
          int? decodeurId,
          int? clientId,
          String? defautConstate,
          bool? sousGarantie,
          String? statut,
          Value<String?> notesInterne = const Value.absent(),
          Value<String?> bordereauPath = const Value.absent(),
          DateTime? dateReception,
          Value<DateTime?> dateRestitution = const Value.absent()}) =>
      Reparation(
        id: id ?? this.id,
        decodeurId: decodeurId ?? this.decodeurId,
        clientId: clientId ?? this.clientId,
        defautConstate: defautConstate ?? this.defautConstate,
        sousGarantie: sousGarantie ?? this.sousGarantie,
        statut: statut ?? this.statut,
        notesInterne:
            notesInterne.present ? notesInterne.value : this.notesInterne,
        bordereauPath:
            bordereauPath.present ? bordereauPath.value : this.bordereauPath,
        dateReception: dateReception ?? this.dateReception,
        dateRestitution: dateRestitution.present
            ? dateRestitution.value
            : this.dateRestitution,
      );
  Reparation copyWithCompanion(ReparationsCompanion data) {
    return Reparation(
      id: data.id.present ? data.id.value : this.id,
      decodeurId:
          data.decodeurId.present ? data.decodeurId.value : this.decodeurId,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      defautConstate: data.defautConstate.present
          ? data.defautConstate.value
          : this.defautConstate,
      sousGarantie: data.sousGarantie.present
          ? data.sousGarantie.value
          : this.sousGarantie,
      statut: data.statut.present ? data.statut.value : this.statut,
      notesInterne: data.notesInterne.present
          ? data.notesInterne.value
          : this.notesInterne,
      bordereauPath: data.bordereauPath.present
          ? data.bordereauPath.value
          : this.bordereauPath,
      dateReception: data.dateReception.present
          ? data.dateReception.value
          : this.dateReception,
      dateRestitution: data.dateRestitution.present
          ? data.dateRestitution.value
          : this.dateRestitution,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Reparation(')
          ..write('id: $id, ')
          ..write('decodeurId: $decodeurId, ')
          ..write('clientId: $clientId, ')
          ..write('defautConstate: $defautConstate, ')
          ..write('sousGarantie: $sousGarantie, ')
          ..write('statut: $statut, ')
          ..write('notesInterne: $notesInterne, ')
          ..write('bordereauPath: $bordereauPath, ')
          ..write('dateReception: $dateReception, ')
          ..write('dateRestitution: $dateRestitution')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      decodeurId,
      clientId,
      defautConstate,
      sousGarantie,
      statut,
      notesInterne,
      bordereauPath,
      dateReception,
      dateRestitution);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Reparation &&
          other.id == this.id &&
          other.decodeurId == this.decodeurId &&
          other.clientId == this.clientId &&
          other.defautConstate == this.defautConstate &&
          other.sousGarantie == this.sousGarantie &&
          other.statut == this.statut &&
          other.notesInterne == this.notesInterne &&
          other.bordereauPath == this.bordereauPath &&
          other.dateReception == this.dateReception &&
          other.dateRestitution == this.dateRestitution);
}

class ReparationsCompanion extends UpdateCompanion<Reparation> {
  final Value<int> id;
  final Value<int> decodeurId;
  final Value<int> clientId;
  final Value<String> defautConstate;
  final Value<bool> sousGarantie;
  final Value<String> statut;
  final Value<String?> notesInterne;
  final Value<String?> bordereauPath;
  final Value<DateTime> dateReception;
  final Value<DateTime?> dateRestitution;
  const ReparationsCompanion({
    this.id = const Value.absent(),
    this.decodeurId = const Value.absent(),
    this.clientId = const Value.absent(),
    this.defautConstate = const Value.absent(),
    this.sousGarantie = const Value.absent(),
    this.statut = const Value.absent(),
    this.notesInterne = const Value.absent(),
    this.bordereauPath = const Value.absent(),
    this.dateReception = const Value.absent(),
    this.dateRestitution = const Value.absent(),
  });
  ReparationsCompanion.insert({
    this.id = const Value.absent(),
    required int decodeurId,
    required int clientId,
    required String defautConstate,
    required bool sousGarantie,
    this.statut = const Value.absent(),
    this.notesInterne = const Value.absent(),
    this.bordereauPath = const Value.absent(),
    this.dateReception = const Value.absent(),
    this.dateRestitution = const Value.absent(),
  })  : decodeurId = Value(decodeurId),
        clientId = Value(clientId),
        defautConstate = Value(defautConstate),
        sousGarantie = Value(sousGarantie);
  static Insertable<Reparation> custom({
    Expression<int>? id,
    Expression<int>? decodeurId,
    Expression<int>? clientId,
    Expression<String>? defautConstate,
    Expression<bool>? sousGarantie,
    Expression<String>? statut,
    Expression<String>? notesInterne,
    Expression<String>? bordereauPath,
    Expression<DateTime>? dateReception,
    Expression<DateTime>? dateRestitution,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (decodeurId != null) 'decodeur_id': decodeurId,
      if (clientId != null) 'client_id': clientId,
      if (defautConstate != null) 'defaut_constate': defautConstate,
      if (sousGarantie != null) 'sous_garantie': sousGarantie,
      if (statut != null) 'statut': statut,
      if (notesInterne != null) 'notes_interne': notesInterne,
      if (bordereauPath != null) 'bordereau_path': bordereauPath,
      if (dateReception != null) 'date_reception': dateReception,
      if (dateRestitution != null) 'date_restitution': dateRestitution,
    });
  }

  ReparationsCompanion copyWith(
      {Value<int>? id,
      Value<int>? decodeurId,
      Value<int>? clientId,
      Value<String>? defautConstate,
      Value<bool>? sousGarantie,
      Value<String>? statut,
      Value<String?>? notesInterne,
      Value<String?>? bordereauPath,
      Value<DateTime>? dateReception,
      Value<DateTime?>? dateRestitution}) {
    return ReparationsCompanion(
      id: id ?? this.id,
      decodeurId: decodeurId ?? this.decodeurId,
      clientId: clientId ?? this.clientId,
      defautConstate: defautConstate ?? this.defautConstate,
      sousGarantie: sousGarantie ?? this.sousGarantie,
      statut: statut ?? this.statut,
      notesInterne: notesInterne ?? this.notesInterne,
      bordereauPath: bordereauPath ?? this.bordereauPath,
      dateReception: dateReception ?? this.dateReception,
      dateRestitution: dateRestitution ?? this.dateRestitution,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (decodeurId.present) {
      map['decodeur_id'] = Variable<int>(decodeurId.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (defautConstate.present) {
      map['defaut_constate'] = Variable<String>(defautConstate.value);
    }
    if (sousGarantie.present) {
      map['sous_garantie'] = Variable<bool>(sousGarantie.value);
    }
    if (statut.present) {
      map['statut'] = Variable<String>(statut.value);
    }
    if (notesInterne.present) {
      map['notes_interne'] = Variable<String>(notesInterne.value);
    }
    if (bordereauPath.present) {
      map['bordereau_path'] = Variable<String>(bordereauPath.value);
    }
    if (dateReception.present) {
      map['date_reception'] = Variable<DateTime>(dateReception.value);
    }
    if (dateRestitution.present) {
      map['date_restitution'] = Variable<DateTime>(dateRestitution.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReparationsCompanion(')
          ..write('id: $id, ')
          ..write('decodeurId: $decodeurId, ')
          ..write('clientId: $clientId, ')
          ..write('defautConstate: $defautConstate, ')
          ..write('sousGarantie: $sousGarantie, ')
          ..write('statut: $statut, ')
          ..write('notesInterne: $notesInterne, ')
          ..write('bordereauPath: $bordereauPath, ')
          ..write('dateReception: $dateReception, ')
          ..write('dateRestitution: $dateRestitution')
          ..write(')'))
        .toString();
  }
}

class $DevisTable extends Devis with TableInfo<$DevisTable, Devi> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DevisTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _reparationIdMeta =
      const VerificationMeta('reparationId');
  @override
  late final GeneratedColumn<int> reparationId = GeneratedColumn<int>(
      'reparation_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES reparations (id)'));
  static const VerificationMeta _montantHtMeta =
      const VerificationMeta('montantHt');
  @override
  late final GeneratedColumn<double> montantHt = GeneratedColumn<double>(
      'montant_ht', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _montantTtcMeta =
      const VerificationMeta('montantTtc');
  @override
  late final GeneratedColumn<double> montantTtc = GeneratedColumn<double>(
      'montant_ttc', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _lignesMeta = const VerificationMeta('lignes');
  @override
  late final GeneratedColumn<String> lignes = GeneratedColumn<String>(
      'lignes', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statutValidationMeta =
      const VerificationMeta('statutValidation');
  @override
  late final GeneratedColumn<String> statutValidation = GeneratedColumn<String>(
      'statut_validation', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('en_attente'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        reparationId,
        montantHt,
        montantTtc,
        lignes,
        statutValidation,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'devis';
  @override
  VerificationContext validateIntegrity(Insertable<Devi> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('reparation_id')) {
      context.handle(
          _reparationIdMeta,
          reparationId.isAcceptableOrUnknown(
              data['reparation_id']!, _reparationIdMeta));
    } else if (isInserting) {
      context.missing(_reparationIdMeta);
    }
    if (data.containsKey('montant_ht')) {
      context.handle(_montantHtMeta,
          montantHt.isAcceptableOrUnknown(data['montant_ht']!, _montantHtMeta));
    } else if (isInserting) {
      context.missing(_montantHtMeta);
    }
    if (data.containsKey('montant_ttc')) {
      context.handle(
          _montantTtcMeta,
          montantTtc.isAcceptableOrUnknown(
              data['montant_ttc']!, _montantTtcMeta));
    } else if (isInserting) {
      context.missing(_montantTtcMeta);
    }
    if (data.containsKey('lignes')) {
      context.handle(_lignesMeta,
          lignes.isAcceptableOrUnknown(data['lignes']!, _lignesMeta));
    } else if (isInserting) {
      context.missing(_lignesMeta);
    }
    if (data.containsKey('statut_validation')) {
      context.handle(
          _statutValidationMeta,
          statutValidation.isAcceptableOrUnknown(
              data['statut_validation']!, _statutValidationMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Devi map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Devi(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      reparationId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reparation_id'])!,
      montantHt: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}montant_ht'])!,
      montantTtc: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}montant_ttc'])!,
      lignes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lignes'])!,
      statutValidation: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}statut_validation'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $DevisTable createAlias(String alias) {
    return $DevisTable(attachedDatabase, alias);
  }
}

class Devi extends DataClass implements Insertable<Devi> {
  final int id;
  final int reparationId;
  final double montantHt;
  final double montantTtc;
  final String lignes;
  final String statutValidation;
  final DateTime createdAt;
  const Devi(
      {required this.id,
      required this.reparationId,
      required this.montantHt,
      required this.montantTtc,
      required this.lignes,
      required this.statutValidation,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['reparation_id'] = Variable<int>(reparationId);
    map['montant_ht'] = Variable<double>(montantHt);
    map['montant_ttc'] = Variable<double>(montantTtc);
    map['lignes'] = Variable<String>(lignes);
    map['statut_validation'] = Variable<String>(statutValidation);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DevisCompanion toCompanion(bool nullToAbsent) {
    return DevisCompanion(
      id: Value(id),
      reparationId: Value(reparationId),
      montantHt: Value(montantHt),
      montantTtc: Value(montantTtc),
      lignes: Value(lignes),
      statutValidation: Value(statutValidation),
      createdAt: Value(createdAt),
    );
  }

  factory Devi.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Devi(
      id: serializer.fromJson<int>(json['id']),
      reparationId: serializer.fromJson<int>(json['reparationId']),
      montantHt: serializer.fromJson<double>(json['montantHt']),
      montantTtc: serializer.fromJson<double>(json['montantTtc']),
      lignes: serializer.fromJson<String>(json['lignes']),
      statutValidation: serializer.fromJson<String>(json['statutValidation']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'reparationId': serializer.toJson<int>(reparationId),
      'montantHt': serializer.toJson<double>(montantHt),
      'montantTtc': serializer.toJson<double>(montantTtc),
      'lignes': serializer.toJson<String>(lignes),
      'statutValidation': serializer.toJson<String>(statutValidation),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Devi copyWith(
          {int? id,
          int? reparationId,
          double? montantHt,
          double? montantTtc,
          String? lignes,
          String? statutValidation,
          DateTime? createdAt}) =>
      Devi(
        id: id ?? this.id,
        reparationId: reparationId ?? this.reparationId,
        montantHt: montantHt ?? this.montantHt,
        montantTtc: montantTtc ?? this.montantTtc,
        lignes: lignes ?? this.lignes,
        statutValidation: statutValidation ?? this.statutValidation,
        createdAt: createdAt ?? this.createdAt,
      );
  Devi copyWithCompanion(DevisCompanion data) {
    return Devi(
      id: data.id.present ? data.id.value : this.id,
      reparationId: data.reparationId.present
          ? data.reparationId.value
          : this.reparationId,
      montantHt: data.montantHt.present ? data.montantHt.value : this.montantHt,
      montantTtc:
          data.montantTtc.present ? data.montantTtc.value : this.montantTtc,
      lignes: data.lignes.present ? data.lignes.value : this.lignes,
      statutValidation: data.statutValidation.present
          ? data.statutValidation.value
          : this.statutValidation,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Devi(')
          ..write('id: $id, ')
          ..write('reparationId: $reparationId, ')
          ..write('montantHt: $montantHt, ')
          ..write('montantTtc: $montantTtc, ')
          ..write('lignes: $lignes, ')
          ..write('statutValidation: $statutValidation, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, reparationId, montantHt, montantTtc,
      lignes, statutValidation, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Devi &&
          other.id == this.id &&
          other.reparationId == this.reparationId &&
          other.montantHt == this.montantHt &&
          other.montantTtc == this.montantTtc &&
          other.lignes == this.lignes &&
          other.statutValidation == this.statutValidation &&
          other.createdAt == this.createdAt);
}

class DevisCompanion extends UpdateCompanion<Devi> {
  final Value<int> id;
  final Value<int> reparationId;
  final Value<double> montantHt;
  final Value<double> montantTtc;
  final Value<String> lignes;
  final Value<String> statutValidation;
  final Value<DateTime> createdAt;
  const DevisCompanion({
    this.id = const Value.absent(),
    this.reparationId = const Value.absent(),
    this.montantHt = const Value.absent(),
    this.montantTtc = const Value.absent(),
    this.lignes = const Value.absent(),
    this.statutValidation = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DevisCompanion.insert({
    this.id = const Value.absent(),
    required int reparationId,
    required double montantHt,
    required double montantTtc,
    required String lignes,
    this.statutValidation = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : reparationId = Value(reparationId),
        montantHt = Value(montantHt),
        montantTtc = Value(montantTtc),
        lignes = Value(lignes);
  static Insertable<Devi> custom({
    Expression<int>? id,
    Expression<int>? reparationId,
    Expression<double>? montantHt,
    Expression<double>? montantTtc,
    Expression<String>? lignes,
    Expression<String>? statutValidation,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reparationId != null) 'reparation_id': reparationId,
      if (montantHt != null) 'montant_ht': montantHt,
      if (montantTtc != null) 'montant_ttc': montantTtc,
      if (lignes != null) 'lignes': lignes,
      if (statutValidation != null) 'statut_validation': statutValidation,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DevisCompanion copyWith(
      {Value<int>? id,
      Value<int>? reparationId,
      Value<double>? montantHt,
      Value<double>? montantTtc,
      Value<String>? lignes,
      Value<String>? statutValidation,
      Value<DateTime>? createdAt}) {
    return DevisCompanion(
      id: id ?? this.id,
      reparationId: reparationId ?? this.reparationId,
      montantHt: montantHt ?? this.montantHt,
      montantTtc: montantTtc ?? this.montantTtc,
      lignes: lignes ?? this.lignes,
      statutValidation: statutValidation ?? this.statutValidation,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (reparationId.present) {
      map['reparation_id'] = Variable<int>(reparationId.value);
    }
    if (montantHt.present) {
      map['montant_ht'] = Variable<double>(montantHt.value);
    }
    if (montantTtc.present) {
      map['montant_ttc'] = Variable<double>(montantTtc.value);
    }
    if (lignes.present) {
      map['lignes'] = Variable<String>(lignes.value);
    }
    if (statutValidation.present) {
      map['statut_validation'] = Variable<String>(statutValidation.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DevisCompanion(')
          ..write('id: $id, ')
          ..write('reparationId: $reparationId, ')
          ..write('montantHt: $montantHt, ')
          ..write('montantTtc: $montantTtc, ')
          ..write('lignes: $lignes, ')
          ..write('statutValidation: $statutValidation, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _utilisateurIdMeta =
      const VerificationMeta('utilisateurId');
  @override
  late final GeneratedColumn<int> utilisateurId = GeneratedColumn<int>(
      'utilisateur_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES utilisateurs (id)'));
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
      'action', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entiteMeta = const VerificationMeta('entite');
  @override
  late final GeneratedColumn<String> entite = GeneratedColumn<String>(
      'entite', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entiteIdMeta =
      const VerificationMeta('entiteId');
  @override
  late final GeneratedColumn<int> entiteId = GeneratedColumn<int>(
      'entite_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _detailsMeta =
      const VerificationMeta('details');
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
      'details', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, utilisateurId, action, entite, entiteId, details, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(Insertable<AuditLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('utilisateur_id')) {
      context.handle(
          _utilisateurIdMeta,
          utilisateurId.isAcceptableOrUnknown(
              data['utilisateur_id']!, _utilisateurIdMeta));
    }
    if (data.containsKey('action')) {
      context.handle(_actionMeta,
          action.isAcceptableOrUnknown(data['action']!, _actionMeta));
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('entite')) {
      context.handle(_entiteMeta,
          entite.isAcceptableOrUnknown(data['entite']!, _entiteMeta));
    } else if (isInserting) {
      context.missing(_entiteMeta);
    }
    if (data.containsKey('entite_id')) {
      context.handle(_entiteIdMeta,
          entiteId.isAcceptableOrUnknown(data['entite_id']!, _entiteIdMeta));
    }
    if (data.containsKey('details')) {
      context.handle(_detailsMeta,
          details.isAcceptableOrUnknown(data['details']!, _detailsMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      utilisateurId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}utilisateur_id']),
      action: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}action'])!,
      entite: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entite'])!,
      entiteId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}entite_id']),
      details: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}details']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final int id;
  final int? utilisateurId;
  final String action;
  final String entite;
  final int? entiteId;
  final String? details;
  final DateTime createdAt;
  const AuditLog(
      {required this.id,
      this.utilisateurId,
      required this.action,
      required this.entite,
      this.entiteId,
      this.details,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || utilisateurId != null) {
      map['utilisateur_id'] = Variable<int>(utilisateurId);
    }
    map['action'] = Variable<String>(action);
    map['entite'] = Variable<String>(entite);
    if (!nullToAbsent || entiteId != null) {
      map['entite_id'] = Variable<int>(entiteId);
    }
    if (!nullToAbsent || details != null) {
      map['details'] = Variable<String>(details);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      utilisateurId: utilisateurId == null && nullToAbsent
          ? const Value.absent()
          : Value(utilisateurId),
      action: Value(action),
      entite: Value(entite),
      entiteId: entiteId == null && nullToAbsent
          ? const Value.absent()
          : Value(entiteId),
      details: details == null && nullToAbsent
          ? const Value.absent()
          : Value(details),
      createdAt: Value(createdAt),
    );
  }

  factory AuditLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      id: serializer.fromJson<int>(json['id']),
      utilisateurId: serializer.fromJson<int?>(json['utilisateurId']),
      action: serializer.fromJson<String>(json['action']),
      entite: serializer.fromJson<String>(json['entite']),
      entiteId: serializer.fromJson<int?>(json['entiteId']),
      details: serializer.fromJson<String?>(json['details']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'utilisateurId': serializer.toJson<int?>(utilisateurId),
      'action': serializer.toJson<String>(action),
      'entite': serializer.toJson<String>(entite),
      'entiteId': serializer.toJson<int?>(entiteId),
      'details': serializer.toJson<String?>(details),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AuditLog copyWith(
          {int? id,
          Value<int?> utilisateurId = const Value.absent(),
          String? action,
          String? entite,
          Value<int?> entiteId = const Value.absent(),
          Value<String?> details = const Value.absent(),
          DateTime? createdAt}) =>
      AuditLog(
        id: id ?? this.id,
        utilisateurId:
            utilisateurId.present ? utilisateurId.value : this.utilisateurId,
        action: action ?? this.action,
        entite: entite ?? this.entite,
        entiteId: entiteId.present ? entiteId.value : this.entiteId,
        details: details.present ? details.value : this.details,
        createdAt: createdAt ?? this.createdAt,
      );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      id: data.id.present ? data.id.value : this.id,
      utilisateurId: data.utilisateurId.present
          ? data.utilisateurId.value
          : this.utilisateurId,
      action: data.action.present ? data.action.value : this.action,
      entite: data.entite.present ? data.entite.value : this.entite,
      entiteId: data.entiteId.present ? data.entiteId.value : this.entiteId,
      details: data.details.present ? data.details.value : this.details,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('id: $id, ')
          ..write('utilisateurId: $utilisateurId, ')
          ..write('action: $action, ')
          ..write('entite: $entite, ')
          ..write('entiteId: $entiteId, ')
          ..write('details: $details, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, utilisateurId, action, entite, entiteId, details, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.id == this.id &&
          other.utilisateurId == this.utilisateurId &&
          other.action == this.action &&
          other.entite == this.entite &&
          other.entiteId == this.entiteId &&
          other.details == this.details &&
          other.createdAt == this.createdAt);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<int> id;
  final Value<int?> utilisateurId;
  final Value<String> action;
  final Value<String> entite;
  final Value<int?> entiteId;
  final Value<String?> details;
  final Value<DateTime> createdAt;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.utilisateurId = const Value.absent(),
    this.action = const Value.absent(),
    this.entite = const Value.absent(),
    this.entiteId = const Value.absent(),
    this.details = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    this.id = const Value.absent(),
    this.utilisateurId = const Value.absent(),
    required String action,
    required String entite,
    this.entiteId = const Value.absent(),
    this.details = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : action = Value(action),
        entite = Value(entite);
  static Insertable<AuditLog> custom({
    Expression<int>? id,
    Expression<int>? utilisateurId,
    Expression<String>? action,
    Expression<String>? entite,
    Expression<int>? entiteId,
    Expression<String>? details,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (utilisateurId != null) 'utilisateur_id': utilisateurId,
      if (action != null) 'action': action,
      if (entite != null) 'entite': entite,
      if (entiteId != null) 'entite_id': entiteId,
      if (details != null) 'details': details,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AuditLogsCompanion copyWith(
      {Value<int>? id,
      Value<int?>? utilisateurId,
      Value<String>? action,
      Value<String>? entite,
      Value<int?>? entiteId,
      Value<String?>? details,
      Value<DateTime>? createdAt}) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      utilisateurId: utilisateurId ?? this.utilisateurId,
      action: action ?? this.action,
      entite: entite ?? this.entite,
      entiteId: entiteId ?? this.entiteId,
      details: details ?? this.details,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (utilisateurId.present) {
      map['utilisateur_id'] = Variable<int>(utilisateurId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (entite.present) {
      map['entite'] = Variable<String>(entite.value);
    }
    if (entiteId.present) {
      map['entite_id'] = Variable<int>(entiteId.value);
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('utilisateurId: $utilisateurId, ')
          ..write('action: $action, ')
          ..write('entite: $entite, ')
          ..write('entiteId: $entiteId, ')
          ..write('details: $details, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ClientsTable clients = $ClientsTable(this);
  late final $DecodeursTable decodeurs = $DecodeursTable(this);
  late final $FormulesTable formules = $FormulesTable(this);
  late final $UtilisateursTable utilisateurs = $UtilisateursTable(this);
  late final $VentesTable ventes = $VentesTable(this);
  late final $AbonnementsTable abonnements = $AbonnementsTable(this);
  late final $PaiementsTable paiements = $PaiementsTable(this);
  late final $InstallationsTable installations = $InstallationsTable(this);
  late final $TicketsDepannageTable ticketsDepannage =
      $TicketsDepannageTable(this);
  late final $ReparationsTable reparations = $ReparationsTable(this);
  late final $DevisTable devis = $DevisTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        clients,
        decodeurs,
        formules,
        utilisateurs,
        ventes,
        abonnements,
        paiements,
        installations,
        ticketsDepannage,
        reparations,
        devis,
        auditLogs
      ];
}

typedef $$ClientsTableCreateCompanionBuilder = ClientsCompanion Function({
  Value<int> id,
  required String nom,
  required String prenom,
  required String telephone,
  Value<String?> adresse,
  Value<String?> cniPath,
  Value<String?> domicilePath,
  Value<DateTime> createdAt,
  Value<DateTime?> updatedAt,
});
typedef $$ClientsTableUpdateCompanionBuilder = ClientsCompanion Function({
  Value<int> id,
  Value<String> nom,
  Value<String> prenom,
  Value<String> telephone,
  Value<String?> adresse,
  Value<String?> cniPath,
  Value<String?> domicilePath,
  Value<DateTime> createdAt,
  Value<DateTime?> updatedAt,
});

final class $$ClientsTableReferences
    extends BaseReferences<_$AppDatabase, $ClientsTable, Client> {
  $$ClientsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$DecodeursTable, List<Decodeur>>
      _decodeursRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.decodeurs,
              aliasName:
                  $_aliasNameGenerator(db.clients.id, db.decodeurs.clientId));

  $$DecodeursTableProcessedTableManager get decodeursRefs {
    final manager = $$DecodeursTableTableManager($_db, $_db.decodeurs)
        .filter((f) => f.clientId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_decodeursRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$VentesTable, List<Vente>> _ventesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.ventes,
          aliasName: $_aliasNameGenerator(db.clients.id, db.ventes.clientId));

  $$VentesTableProcessedTableManager get ventesRefs {
    final manager = $$VentesTableTableManager($_db, $_db.ventes)
        .filter((f) => f.clientId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_ventesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TicketsDepannageTable, List<TicketsDepannageData>>
      _ticketsDepannageRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.ticketsDepannage,
              aliasName: $_aliasNameGenerator(
                  db.clients.id, db.ticketsDepannage.clientId));

  $$TicketsDepannageTableProcessedTableManager get ticketsDepannageRefs {
    final manager =
        $$TicketsDepannageTableTableManager($_db, $_db.ticketsDepannage)
            .filter((f) => f.clientId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_ticketsDepannageRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ReparationsTable, List<Reparation>>
      _reparationsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.reparations,
              aliasName:
                  $_aliasNameGenerator(db.clients.id, db.reparations.clientId));

  $$ReparationsTableProcessedTableManager get reparationsRefs {
    final manager = $$ReparationsTableTableManager($_db, $_db.reparations)
        .filter((f) => f.clientId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_reparationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ClientsTableFilterComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nom => $composableBuilder(
      column: $table.nom, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get prenom => $composableBuilder(
      column: $table.prenom, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get telephone => $composableBuilder(
      column: $table.telephone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get adresse => $composableBuilder(
      column: $table.adresse, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cniPath => $composableBuilder(
      column: $table.cniPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get domicilePath => $composableBuilder(
      column: $table.domicilePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> decodeursRefs(
      Expression<bool> Function($$DecodeursTableFilterComposer f) f) {
    final $$DecodeursTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.decodeurs,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DecodeursTableFilterComposer(
              $db: $db,
              $table: $db.decodeurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> ventesRefs(
      Expression<bool> Function($$VentesTableFilterComposer f) f) {
    final $$VentesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ventes,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VentesTableFilterComposer(
              $db: $db,
              $table: $db.ventes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> ticketsDepannageRefs(
      Expression<bool> Function($$TicketsDepannageTableFilterComposer f) f) {
    final $$TicketsDepannageTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ticketsDepannage,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TicketsDepannageTableFilterComposer(
              $db: $db,
              $table: $db.ticketsDepannage,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> reparationsRefs(
      Expression<bool> Function($$ReparationsTableFilterComposer f) f) {
    final $$ReparationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.reparations,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReparationsTableFilterComposer(
              $db: $db,
              $table: $db.reparations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ClientsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nom => $composableBuilder(
      column: $table.nom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get prenom => $composableBuilder(
      column: $table.prenom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get telephone => $composableBuilder(
      column: $table.telephone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get adresse => $composableBuilder(
      column: $table.adresse, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cniPath => $composableBuilder(
      column: $table.cniPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get domicilePath => $composableBuilder(
      column: $table.domicilePath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$ClientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nom =>
      $composableBuilder(column: $table.nom, builder: (column) => column);

  GeneratedColumn<String> get prenom =>
      $composableBuilder(column: $table.prenom, builder: (column) => column);

  GeneratedColumn<String> get telephone =>
      $composableBuilder(column: $table.telephone, builder: (column) => column);

  GeneratedColumn<String> get adresse =>
      $composableBuilder(column: $table.adresse, builder: (column) => column);

  GeneratedColumn<String> get cniPath =>
      $composableBuilder(column: $table.cniPath, builder: (column) => column);

  GeneratedColumn<String> get domicilePath => $composableBuilder(
      column: $table.domicilePath, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> decodeursRefs<T extends Object>(
      Expression<T> Function($$DecodeursTableAnnotationComposer a) f) {
    final $$DecodeursTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.decodeurs,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DecodeursTableAnnotationComposer(
              $db: $db,
              $table: $db.decodeurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> ventesRefs<T extends Object>(
      Expression<T> Function($$VentesTableAnnotationComposer a) f) {
    final $$VentesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ventes,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VentesTableAnnotationComposer(
              $db: $db,
              $table: $db.ventes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> ticketsDepannageRefs<T extends Object>(
      Expression<T> Function($$TicketsDepannageTableAnnotationComposer a) f) {
    final $$TicketsDepannageTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ticketsDepannage,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TicketsDepannageTableAnnotationComposer(
              $db: $db,
              $table: $db.ticketsDepannage,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> reparationsRefs<T extends Object>(
      Expression<T> Function($$ReparationsTableAnnotationComposer a) f) {
    final $$ReparationsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.reparations,
        getReferencedColumn: (t) => t.clientId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReparationsTableAnnotationComposer(
              $db: $db,
              $table: $db.reparations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ClientsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ClientsTable,
    Client,
    $$ClientsTableFilterComposer,
    $$ClientsTableOrderingComposer,
    $$ClientsTableAnnotationComposer,
    $$ClientsTableCreateCompanionBuilder,
    $$ClientsTableUpdateCompanionBuilder,
    (Client, $$ClientsTableReferences),
    Client,
    PrefetchHooks Function(
        {bool decodeursRefs,
        bool ventesRefs,
        bool ticketsDepannageRefs,
        bool reparationsRefs})> {
  $$ClientsTableTableManager(_$AppDatabase db, $ClientsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nom = const Value.absent(),
            Value<String> prenom = const Value.absent(),
            Value<String> telephone = const Value.absent(),
            Value<String?> adresse = const Value.absent(),
            Value<String?> cniPath = const Value.absent(),
            Value<String?> domicilePath = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> updatedAt = const Value.absent(),
          }) =>
              ClientsCompanion(
            id: id,
            nom: nom,
            prenom: prenom,
            telephone: telephone,
            adresse: adresse,
            cniPath: cniPath,
            domicilePath: domicilePath,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String nom,
            required String prenom,
            required String telephone,
            Value<String?> adresse = const Value.absent(),
            Value<String?> cniPath = const Value.absent(),
            Value<String?> domicilePath = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> updatedAt = const Value.absent(),
          }) =>
              ClientsCompanion.insert(
            id: id,
            nom: nom,
            prenom: prenom,
            telephone: telephone,
            adresse: adresse,
            cniPath: cniPath,
            domicilePath: domicilePath,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$ClientsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {decodeursRefs = false,
              ventesRefs = false,
              ticketsDepannageRefs = false,
              reparationsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (decodeursRefs) db.decodeurs,
                if (ventesRefs) db.ventes,
                if (ticketsDepannageRefs) db.ticketsDepannage,
                if (reparationsRefs) db.reparations
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (decodeursRefs)
                    await $_getPrefetchedData<Client, $ClientsTable, Decodeur>(
                        currentTable: table,
                        referencedTable:
                            $$ClientsTableReferences._decodeursRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClientsTableReferences(db, table, p0)
                                .decodeursRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.clientId == item.id),
                        typedResults: items),
                  if (ventesRefs)
                    await $_getPrefetchedData<Client, $ClientsTable, Vente>(
                        currentTable: table,
                        referencedTable:
                            $$ClientsTableReferences._ventesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClientsTableReferences(db, table, p0).ventesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.clientId == item.id),
                        typedResults: items),
                  if (ticketsDepannageRefs)
                    await $_getPrefetchedData<Client, $ClientsTable,
                            TicketsDepannageData>(
                        currentTable: table,
                        referencedTable: $$ClientsTableReferences
                            ._ticketsDepannageRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClientsTableReferences(db, table, p0)
                                .ticketsDepannageRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.clientId == item.id),
                        typedResults: items),
                  if (reparationsRefs)
                    await $_getPrefetchedData<Client, $ClientsTable,
                            Reparation>(
                        currentTable: table,
                        referencedTable:
                            $$ClientsTableReferences._reparationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ClientsTableReferences(db, table, p0)
                                .reparationsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.clientId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ClientsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ClientsTable,
    Client,
    $$ClientsTableFilterComposer,
    $$ClientsTableOrderingComposer,
    $$ClientsTableAnnotationComposer,
    $$ClientsTableCreateCompanionBuilder,
    $$ClientsTableUpdateCompanionBuilder,
    (Client, $$ClientsTableReferences),
    Client,
    PrefetchHooks Function(
        {bool decodeursRefs,
        bool ventesRefs,
        bool ticketsDepannageRefs,
        bool reparationsRefs})>;
typedef $$DecodeursTableCreateCompanionBuilder = DecodeursCompanion Function({
  Value<int> id,
  required String numeroSerie,
  required String modele,
  Value<String> statut,
  Value<int?> clientId,
  Value<DateTime> createdAt,
});
typedef $$DecodeursTableUpdateCompanionBuilder = DecodeursCompanion Function({
  Value<int> id,
  Value<String> numeroSerie,
  Value<String> modele,
  Value<String> statut,
  Value<int?> clientId,
  Value<DateTime> createdAt,
});

final class $$DecodeursTableReferences
    extends BaseReferences<_$AppDatabase, $DecodeursTable, Decodeur> {
  $$DecodeursTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ClientsTable _clientIdTable(_$AppDatabase db) => db.clients
      .createAlias($_aliasNameGenerator(db.decodeurs.clientId, db.clients.id));

  $$ClientsTableProcessedTableManager? get clientId {
    final $_column = $_itemColumn<int>('client_id');
    if ($_column == null) return null;
    final manager = $$ClientsTableTableManager($_db, $_db.clients)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$VentesTable, List<Vente>> _ventesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.ventes,
          aliasName:
              $_aliasNameGenerator(db.decodeurs.id, db.ventes.decodeurId));

  $$VentesTableProcessedTableManager get ventesRefs {
    final manager = $$VentesTableTableManager($_db, $_db.ventes)
        .filter((f) => f.decodeurId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_ventesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ReparationsTable, List<Reparation>>
      _reparationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.reparations,
          aliasName:
              $_aliasNameGenerator(db.decodeurs.id, db.reparations.decodeurId));

  $$ReparationsTableProcessedTableManager get reparationsRefs {
    final manager = $$ReparationsTableTableManager($_db, $_db.reparations)
        .filter((f) => f.decodeurId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_reparationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$DecodeursTableFilterComposer
    extends Composer<_$AppDatabase, $DecodeursTable> {
  $$DecodeursTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get numeroSerie => $composableBuilder(
      column: $table.numeroSerie, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get modele => $composableBuilder(
      column: $table.modele, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get statut => $composableBuilder(
      column: $table.statut, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$ClientsTableFilterComposer get clientId {
    final $$ClientsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableFilterComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> ventesRefs(
      Expression<bool> Function($$VentesTableFilterComposer f) f) {
    final $$VentesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ventes,
        getReferencedColumn: (t) => t.decodeurId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VentesTableFilterComposer(
              $db: $db,
              $table: $db.ventes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> reparationsRefs(
      Expression<bool> Function($$ReparationsTableFilterComposer f) f) {
    final $$ReparationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.reparations,
        getReferencedColumn: (t) => t.decodeurId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReparationsTableFilterComposer(
              $db: $db,
              $table: $db.reparations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DecodeursTableOrderingComposer
    extends Composer<_$AppDatabase, $DecodeursTable> {
  $$DecodeursTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get numeroSerie => $composableBuilder(
      column: $table.numeroSerie, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get modele => $composableBuilder(
      column: $table.modele, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get statut => $composableBuilder(
      column: $table.statut, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$ClientsTableOrderingComposer get clientId {
    final $$ClientsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableOrderingComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DecodeursTableAnnotationComposer
    extends Composer<_$AppDatabase, $DecodeursTable> {
  $$DecodeursTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get numeroSerie => $composableBuilder(
      column: $table.numeroSerie, builder: (column) => column);

  GeneratedColumn<String> get modele =>
      $composableBuilder(column: $table.modele, builder: (column) => column);

  GeneratedColumn<String> get statut =>
      $composableBuilder(column: $table.statut, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ClientsTableAnnotationComposer get clientId {
    final $$ClientsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableAnnotationComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> ventesRefs<T extends Object>(
      Expression<T> Function($$VentesTableAnnotationComposer a) f) {
    final $$VentesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ventes,
        getReferencedColumn: (t) => t.decodeurId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VentesTableAnnotationComposer(
              $db: $db,
              $table: $db.ventes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> reparationsRefs<T extends Object>(
      Expression<T> Function($$ReparationsTableAnnotationComposer a) f) {
    final $$ReparationsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.reparations,
        getReferencedColumn: (t) => t.decodeurId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReparationsTableAnnotationComposer(
              $db: $db,
              $table: $db.reparations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DecodeursTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DecodeursTable,
    Decodeur,
    $$DecodeursTableFilterComposer,
    $$DecodeursTableOrderingComposer,
    $$DecodeursTableAnnotationComposer,
    $$DecodeursTableCreateCompanionBuilder,
    $$DecodeursTableUpdateCompanionBuilder,
    (Decodeur, $$DecodeursTableReferences),
    Decodeur,
    PrefetchHooks Function(
        {bool clientId, bool ventesRefs, bool reparationsRefs})> {
  $$DecodeursTableTableManager(_$AppDatabase db, $DecodeursTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DecodeursTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DecodeursTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DecodeursTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> numeroSerie = const Value.absent(),
            Value<String> modele = const Value.absent(),
            Value<String> statut = const Value.absent(),
            Value<int?> clientId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              DecodeursCompanion(
            id: id,
            numeroSerie: numeroSerie,
            modele: modele,
            statut: statut,
            clientId: clientId,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String numeroSerie,
            required String modele,
            Value<String> statut = const Value.absent(),
            Value<int?> clientId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              DecodeursCompanion.insert(
            id: id,
            numeroSerie: numeroSerie,
            modele: modele,
            statut: statut,
            clientId: clientId,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DecodeursTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {clientId = false, ventesRefs = false, reparationsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (ventesRefs) db.ventes,
                if (reparationsRefs) db.reparations
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (clientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clientId,
                    referencedTable:
                        $$DecodeursTableReferences._clientIdTable(db),
                    referencedColumn:
                        $$DecodeursTableReferences._clientIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (ventesRefs)
                    await $_getPrefetchedData<Decodeur, $DecodeursTable, Vente>(
                        currentTable: table,
                        referencedTable:
                            $$DecodeursTableReferences._ventesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DecodeursTableReferences(db, table, p0)
                                .ventesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.decodeurId == item.id),
                        typedResults: items),
                  if (reparationsRefs)
                    await $_getPrefetchedData<Decodeur, $DecodeursTable,
                            Reparation>(
                        currentTable: table,
                        referencedTable: $$DecodeursTableReferences
                            ._reparationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DecodeursTableReferences(db, table, p0)
                                .reparationsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.decodeurId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$DecodeursTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DecodeursTable,
    Decodeur,
    $$DecodeursTableFilterComposer,
    $$DecodeursTableOrderingComposer,
    $$DecodeursTableAnnotationComposer,
    $$DecodeursTableCreateCompanionBuilder,
    $$DecodeursTableUpdateCompanionBuilder,
    (Decodeur, $$DecodeursTableReferences),
    Decodeur,
    PrefetchHooks Function(
        {bool clientId, bool ventesRefs, bool reparationsRefs})>;
typedef $$FormulesTableCreateCompanionBuilder = FormulesCompanion Function({
  Value<int> id,
  required String nom,
  required double prixMensuel,
  Value<String?> description,
  Value<bool> actif,
  Value<String?> canaux,
  Value<DateTime> createdAt,
});
typedef $$FormulesTableUpdateCompanionBuilder = FormulesCompanion Function({
  Value<int> id,
  Value<String> nom,
  Value<double> prixMensuel,
  Value<String?> description,
  Value<bool> actif,
  Value<String?> canaux,
  Value<DateTime> createdAt,
});

final class $$FormulesTableReferences
    extends BaseReferences<_$AppDatabase, $FormulesTable, Formule> {
  $$FormulesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VentesTable, List<Vente>> _ventesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.ventes,
          aliasName: $_aliasNameGenerator(db.formules.id, db.ventes.formuleId));

  $$VentesTableProcessedTableManager get ventesRefs {
    final manager = $$VentesTableTableManager($_db, $_db.ventes)
        .filter((f) => f.formuleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_ventesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$FormulesTableFilterComposer
    extends Composer<_$AppDatabase, $FormulesTable> {
  $$FormulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nom => $composableBuilder(
      column: $table.nom, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get prixMensuel => $composableBuilder(
      column: $table.prixMensuel, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get actif => $composableBuilder(
      column: $table.actif, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get canaux => $composableBuilder(
      column: $table.canaux, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> ventesRefs(
      Expression<bool> Function($$VentesTableFilterComposer f) f) {
    final $$VentesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ventes,
        getReferencedColumn: (t) => t.formuleId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VentesTableFilterComposer(
              $db: $db,
              $table: $db.ventes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FormulesTableOrderingComposer
    extends Composer<_$AppDatabase, $FormulesTable> {
  $$FormulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nom => $composableBuilder(
      column: $table.nom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get prixMensuel => $composableBuilder(
      column: $table.prixMensuel, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get actif => $composableBuilder(
      column: $table.actif, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get canaux => $composableBuilder(
      column: $table.canaux, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$FormulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FormulesTable> {
  $$FormulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nom =>
      $composableBuilder(column: $table.nom, builder: (column) => column);

  GeneratedColumn<double> get prixMensuel => $composableBuilder(
      column: $table.prixMensuel, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<bool> get actif =>
      $composableBuilder(column: $table.actif, builder: (column) => column);

  GeneratedColumn<String> get canaux =>
      $composableBuilder(column: $table.canaux, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> ventesRefs<T extends Object>(
      Expression<T> Function($$VentesTableAnnotationComposer a) f) {
    final $$VentesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ventes,
        getReferencedColumn: (t) => t.formuleId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VentesTableAnnotationComposer(
              $db: $db,
              $table: $db.ventes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FormulesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FormulesTable,
    Formule,
    $$FormulesTableFilterComposer,
    $$FormulesTableOrderingComposer,
    $$FormulesTableAnnotationComposer,
    $$FormulesTableCreateCompanionBuilder,
    $$FormulesTableUpdateCompanionBuilder,
    (Formule, $$FormulesTableReferences),
    Formule,
    PrefetchHooks Function({bool ventesRefs})> {
  $$FormulesTableTableManager(_$AppDatabase db, $FormulesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FormulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FormulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FormulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nom = const Value.absent(),
            Value<double> prixMensuel = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<bool> actif = const Value.absent(),
            Value<String?> canaux = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              FormulesCompanion(
            id: id,
            nom: nom,
            prixMensuel: prixMensuel,
            description: description,
            actif: actif,
            canaux: canaux,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String nom,
            required double prixMensuel,
            Value<String?> description = const Value.absent(),
            Value<bool> actif = const Value.absent(),
            Value<String?> canaux = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              FormulesCompanion.insert(
            id: id,
            nom: nom,
            prixMensuel: prixMensuel,
            description: description,
            actif: actif,
            canaux: canaux,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$FormulesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({ventesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (ventesRefs) db.ventes],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (ventesRefs)
                    await $_getPrefetchedData<Formule, $FormulesTable, Vente>(
                        currentTable: table,
                        referencedTable:
                            $$FormulesTableReferences._ventesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FormulesTableReferences(db, table, p0).ventesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.formuleId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$FormulesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FormulesTable,
    Formule,
    $$FormulesTableFilterComposer,
    $$FormulesTableOrderingComposer,
    $$FormulesTableAnnotationComposer,
    $$FormulesTableCreateCompanionBuilder,
    $$FormulesTableUpdateCompanionBuilder,
    (Formule, $$FormulesTableReferences),
    Formule,
    PrefetchHooks Function({bool ventesRefs})>;
typedef $$UtilisateursTableCreateCompanionBuilder = UtilisateursCompanion
    Function({
  Value<int> id,
  required String nom,
  required String prenom,
  required String username,
  required String password,
  Value<String> role,
  Value<bool> isActive,
  Value<DateTime> createdAt,
});
typedef $$UtilisateursTableUpdateCompanionBuilder = UtilisateursCompanion
    Function({
  Value<int> id,
  Value<String> nom,
  Value<String> prenom,
  Value<String> username,
  Value<String> password,
  Value<String> role,
  Value<bool> isActive,
  Value<DateTime> createdAt,
});

final class $$UtilisateursTableReferences
    extends BaseReferences<_$AppDatabase, $UtilisateursTable, Utilisateur> {
  $$UtilisateursTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VentesTable, List<Vente>> _ventesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.ventes,
          aliasName:
              $_aliasNameGenerator(db.utilisateurs.id, db.ventes.agentId));

  $$VentesTableProcessedTableManager get ventesRefs {
    final manager = $$VentesTableTableManager($_db, $_db.ventes)
        .filter((f) => f.agentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_ventesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PaiementsTable, List<Paiement>>
      _paiementsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.paiements,
          aliasName:
              $_aliasNameGenerator(db.utilisateurs.id, db.paiements.agentId));

  $$PaiementsTableProcessedTableManager get paiementsRefs {
    final manager = $$PaiementsTableTableManager($_db, $_db.paiements)
        .filter((f) => f.agentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_paiementsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$InstallationsTable, List<Installation>>
      _installationsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.installations,
              aliasName: $_aliasNameGenerator(
                  db.utilisateurs.id, db.installations.technicienId));

  $$InstallationsTableProcessedTableManager get installationsRefs {
    final manager = $$InstallationsTableTableManager($_db, $_db.installations)
        .filter((f) => f.technicienId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_installationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TicketsDepannageTable, List<TicketsDepannageData>>
      _ticketsDepannageRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.ticketsDepannage,
              aliasName: $_aliasNameGenerator(
                  db.utilisateurs.id, db.ticketsDepannage.assigneA));

  $$TicketsDepannageTableProcessedTableManager get ticketsDepannageRefs {
    final manager =
        $$TicketsDepannageTableTableManager($_db, $_db.ticketsDepannage)
            .filter((f) => f.assigneA.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_ticketsDepannageRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AuditLogsTable, List<AuditLog>>
      _auditLogsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.auditLogs,
              aliasName: $_aliasNameGenerator(
                  db.utilisateurs.id, db.auditLogs.utilisateurId));

  $$AuditLogsTableProcessedTableManager get auditLogsRefs {
    final manager = $$AuditLogsTableTableManager($_db, $_db.auditLogs)
        .filter((f) => f.utilisateurId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_auditLogsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$UtilisateursTableFilterComposer
    extends Composer<_$AppDatabase, $UtilisateursTable> {
  $$UtilisateursTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nom => $composableBuilder(
      column: $table.nom, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get prenom => $composableBuilder(
      column: $table.prenom, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get username => $composableBuilder(
      column: $table.username, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get password => $composableBuilder(
      column: $table.password, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get role => $composableBuilder(
      column: $table.role, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> ventesRefs(
      Expression<bool> Function($$VentesTableFilterComposer f) f) {
    final $$VentesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ventes,
        getReferencedColumn: (t) => t.agentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VentesTableFilterComposer(
              $db: $db,
              $table: $db.ventes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> paiementsRefs(
      Expression<bool> Function($$PaiementsTableFilterComposer f) f) {
    final $$PaiementsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.paiements,
        getReferencedColumn: (t) => t.agentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PaiementsTableFilterComposer(
              $db: $db,
              $table: $db.paiements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> installationsRefs(
      Expression<bool> Function($$InstallationsTableFilterComposer f) f) {
    final $$InstallationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.installations,
        getReferencedColumn: (t) => t.technicienId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InstallationsTableFilterComposer(
              $db: $db,
              $table: $db.installations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> ticketsDepannageRefs(
      Expression<bool> Function($$TicketsDepannageTableFilterComposer f) f) {
    final $$TicketsDepannageTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ticketsDepannage,
        getReferencedColumn: (t) => t.assigneA,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TicketsDepannageTableFilterComposer(
              $db: $db,
              $table: $db.ticketsDepannage,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> auditLogsRefs(
      Expression<bool> Function($$AuditLogsTableFilterComposer f) f) {
    final $$AuditLogsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.auditLogs,
        getReferencedColumn: (t) => t.utilisateurId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AuditLogsTableFilterComposer(
              $db: $db,
              $table: $db.auditLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$UtilisateursTableOrderingComposer
    extends Composer<_$AppDatabase, $UtilisateursTable> {
  $$UtilisateursTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nom => $composableBuilder(
      column: $table.nom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get prenom => $composableBuilder(
      column: $table.prenom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get username => $composableBuilder(
      column: $table.username, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get password => $composableBuilder(
      column: $table.password, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get role => $composableBuilder(
      column: $table.role, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$UtilisateursTableAnnotationComposer
    extends Composer<_$AppDatabase, $UtilisateursTable> {
  $$UtilisateursTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nom =>
      $composableBuilder(column: $table.nom, builder: (column) => column);

  GeneratedColumn<String> get prenom =>
      $composableBuilder(column: $table.prenom, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get password =>
      $composableBuilder(column: $table.password, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> ventesRefs<T extends Object>(
      Expression<T> Function($$VentesTableAnnotationComposer a) f) {
    final $$VentesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ventes,
        getReferencedColumn: (t) => t.agentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VentesTableAnnotationComposer(
              $db: $db,
              $table: $db.ventes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> paiementsRefs<T extends Object>(
      Expression<T> Function($$PaiementsTableAnnotationComposer a) f) {
    final $$PaiementsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.paiements,
        getReferencedColumn: (t) => t.agentId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PaiementsTableAnnotationComposer(
              $db: $db,
              $table: $db.paiements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> installationsRefs<T extends Object>(
      Expression<T> Function($$InstallationsTableAnnotationComposer a) f) {
    final $$InstallationsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.installations,
        getReferencedColumn: (t) => t.technicienId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InstallationsTableAnnotationComposer(
              $db: $db,
              $table: $db.installations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> ticketsDepannageRefs<T extends Object>(
      Expression<T> Function($$TicketsDepannageTableAnnotationComposer a) f) {
    final $$TicketsDepannageTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ticketsDepannage,
        getReferencedColumn: (t) => t.assigneA,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TicketsDepannageTableAnnotationComposer(
              $db: $db,
              $table: $db.ticketsDepannage,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> auditLogsRefs<T extends Object>(
      Expression<T> Function($$AuditLogsTableAnnotationComposer a) f) {
    final $$AuditLogsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.auditLogs,
        getReferencedColumn: (t) => t.utilisateurId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AuditLogsTableAnnotationComposer(
              $db: $db,
              $table: $db.auditLogs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$UtilisateursTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UtilisateursTable,
    Utilisateur,
    $$UtilisateursTableFilterComposer,
    $$UtilisateursTableOrderingComposer,
    $$UtilisateursTableAnnotationComposer,
    $$UtilisateursTableCreateCompanionBuilder,
    $$UtilisateursTableUpdateCompanionBuilder,
    (Utilisateur, $$UtilisateursTableReferences),
    Utilisateur,
    PrefetchHooks Function(
        {bool ventesRefs,
        bool paiementsRefs,
        bool installationsRefs,
        bool ticketsDepannageRefs,
        bool auditLogsRefs})> {
  $$UtilisateursTableTableManager(_$AppDatabase db, $UtilisateursTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UtilisateursTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UtilisateursTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UtilisateursTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> nom = const Value.absent(),
            Value<String> prenom = const Value.absent(),
            Value<String> username = const Value.absent(),
            Value<String> password = const Value.absent(),
            Value<String> role = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              UtilisateursCompanion(
            id: id,
            nom: nom,
            prenom: prenom,
            username: username,
            password: password,
            role: role,
            isActive: isActive,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String nom,
            required String prenom,
            required String username,
            required String password,
            Value<String> role = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              UtilisateursCompanion.insert(
            id: id,
            nom: nom,
            prenom: prenom,
            username: username,
            password: password,
            role: role,
            isActive: isActive,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$UtilisateursTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {ventesRefs = false,
              paiementsRefs = false,
              installationsRefs = false,
              ticketsDepannageRefs = false,
              auditLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (ventesRefs) db.ventes,
                if (paiementsRefs) db.paiements,
                if (installationsRefs) db.installations,
                if (ticketsDepannageRefs) db.ticketsDepannage,
                if (auditLogsRefs) db.auditLogs
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (ventesRefs)
                    await $_getPrefetchedData<Utilisateur, $UtilisateursTable,
                            Vente>(
                        currentTable: table,
                        referencedTable:
                            $$UtilisateursTableReferences._ventesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UtilisateursTableReferences(db, table, p0)
                                .ventesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.agentId == item.id),
                        typedResults: items),
                  if (paiementsRefs)
                    await $_getPrefetchedData<Utilisateur, $UtilisateursTable,
                            Paiement>(
                        currentTable: table,
                        referencedTable: $$UtilisateursTableReferences
                            ._paiementsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UtilisateursTableReferences(db, table, p0)
                                .paiementsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.agentId == item.id),
                        typedResults: items),
                  if (installationsRefs)
                    await $_getPrefetchedData<Utilisateur, $UtilisateursTable,
                            Installation>(
                        currentTable: table,
                        referencedTable: $$UtilisateursTableReferences
                            ._installationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UtilisateursTableReferences(db, table, p0)
                                .installationsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.technicienId == item.id),
                        typedResults: items),
                  if (ticketsDepannageRefs)
                    await $_getPrefetchedData<Utilisateur, $UtilisateursTable,
                            TicketsDepannageData>(
                        currentTable: table,
                        referencedTable: $$UtilisateursTableReferences
                            ._ticketsDepannageRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UtilisateursTableReferences(db, table, p0)
                                .ticketsDepannageRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.assigneA == item.id),
                        typedResults: items),
                  if (auditLogsRefs)
                    await $_getPrefetchedData<Utilisateur, $UtilisateursTable,
                            AuditLog>(
                        currentTable: table,
                        referencedTable: $$UtilisateursTableReferences
                            ._auditLogsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UtilisateursTableReferences(db, table, p0)
                                .auditLogsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.utilisateurId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$UtilisateursTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UtilisateursTable,
    Utilisateur,
    $$UtilisateursTableFilterComposer,
    $$UtilisateursTableOrderingComposer,
    $$UtilisateursTableAnnotationComposer,
    $$UtilisateursTableCreateCompanionBuilder,
    $$UtilisateursTableUpdateCompanionBuilder,
    (Utilisateur, $$UtilisateursTableReferences),
    Utilisateur,
    PrefetchHooks Function(
        {bool ventesRefs,
        bool paiementsRefs,
        bool installationsRefs,
        bool ticketsDepannageRefs,
        bool auditLogsRefs})>;
typedef $$VentesTableCreateCompanionBuilder = VentesCompanion Function({
  Value<int> id,
  required int clientId,
  required int formuleId,
  Value<int?> decodeurId,
  required int agentId,
  Value<String> statut,
  Value<String?> motifAnnulation,
  Value<DateTime> dateVente,
  Value<DateTime?> dateValidation,
});
typedef $$VentesTableUpdateCompanionBuilder = VentesCompanion Function({
  Value<int> id,
  Value<int> clientId,
  Value<int> formuleId,
  Value<int?> decodeurId,
  Value<int> agentId,
  Value<String> statut,
  Value<String?> motifAnnulation,
  Value<DateTime> dateVente,
  Value<DateTime?> dateValidation,
});

final class $$VentesTableReferences
    extends BaseReferences<_$AppDatabase, $VentesTable, Vente> {
  $$VentesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ClientsTable _clientIdTable(_$AppDatabase db) => db.clients
      .createAlias($_aliasNameGenerator(db.ventes.clientId, db.clients.id));

  $$ClientsTableProcessedTableManager get clientId {
    final $_column = $_itemColumn<int>('client_id')!;

    final manager = $$ClientsTableTableManager($_db, $_db.clients)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $FormulesTable _formuleIdTable(_$AppDatabase db) => db.formules
      .createAlias($_aliasNameGenerator(db.ventes.formuleId, db.formules.id));

  $$FormulesTableProcessedTableManager get formuleId {
    final $_column = $_itemColumn<int>('formule_id')!;

    final manager = $$FormulesTableTableManager($_db, $_db.formules)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_formuleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $DecodeursTable _decodeurIdTable(_$AppDatabase db) => db.decodeurs
      .createAlias($_aliasNameGenerator(db.ventes.decodeurId, db.decodeurs.id));

  $$DecodeursTableProcessedTableManager? get decodeurId {
    final $_column = $_itemColumn<int>('decodeur_id');
    if ($_column == null) return null;
    final manager = $$DecodeursTableTableManager($_db, $_db.decodeurs)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_decodeurIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $UtilisateursTable _agentIdTable(_$AppDatabase db) => db.utilisateurs
      .createAlias($_aliasNameGenerator(db.ventes.agentId, db.utilisateurs.id));

  $$UtilisateursTableProcessedTableManager get agentId {
    final $_column = $_itemColumn<int>('agent_id')!;

    final manager = $$UtilisateursTableTableManager($_db, $_db.utilisateurs)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_agentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$AbonnementsTable, List<Abonnement>>
      _abonnementsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.abonnements,
              aliasName:
                  $_aliasNameGenerator(db.ventes.id, db.abonnements.venteId));

  $$AbonnementsTableProcessedTableManager get abonnementsRefs {
    final manager = $$AbonnementsTableTableManager($_db, $_db.abonnements)
        .filter((f) => f.venteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_abonnementsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$InstallationsTable, List<Installation>>
      _installationsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.installations,
              aliasName:
                  $_aliasNameGenerator(db.ventes.id, db.installations.venteId));

  $$InstallationsTableProcessedTableManager get installationsRefs {
    final manager = $$InstallationsTableTableManager($_db, $_db.installations)
        .filter((f) => f.venteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_installationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$VentesTableFilterComposer
    extends Composer<_$AppDatabase, $VentesTable> {
  $$VentesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get statut => $composableBuilder(
      column: $table.statut, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get motifAnnulation => $composableBuilder(
      column: $table.motifAnnulation,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateVente => $composableBuilder(
      column: $table.dateVente, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateValidation => $composableBuilder(
      column: $table.dateValidation,
      builder: (column) => ColumnFilters(column));

  $$ClientsTableFilterComposer get clientId {
    final $$ClientsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableFilterComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FormulesTableFilterComposer get formuleId {
    final $$FormulesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.formuleId,
        referencedTable: $db.formules,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FormulesTableFilterComposer(
              $db: $db,
              $table: $db.formules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DecodeursTableFilterComposer get decodeurId {
    final $$DecodeursTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.decodeurId,
        referencedTable: $db.decodeurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DecodeursTableFilterComposer(
              $db: $db,
              $table: $db.decodeurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UtilisateursTableFilterComposer get agentId {
    final $$UtilisateursTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.agentId,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableFilterComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> abonnementsRefs(
      Expression<bool> Function($$AbonnementsTableFilterComposer f) f) {
    final $$AbonnementsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.abonnements,
        getReferencedColumn: (t) => t.venteId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AbonnementsTableFilterComposer(
              $db: $db,
              $table: $db.abonnements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> installationsRefs(
      Expression<bool> Function($$InstallationsTableFilterComposer f) f) {
    final $$InstallationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.installations,
        getReferencedColumn: (t) => t.venteId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InstallationsTableFilterComposer(
              $db: $db,
              $table: $db.installations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$VentesTableOrderingComposer
    extends Composer<_$AppDatabase, $VentesTable> {
  $$VentesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get statut => $composableBuilder(
      column: $table.statut, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get motifAnnulation => $composableBuilder(
      column: $table.motifAnnulation,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateVente => $composableBuilder(
      column: $table.dateVente, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateValidation => $composableBuilder(
      column: $table.dateValidation,
      builder: (column) => ColumnOrderings(column));

  $$ClientsTableOrderingComposer get clientId {
    final $$ClientsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableOrderingComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FormulesTableOrderingComposer get formuleId {
    final $$FormulesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.formuleId,
        referencedTable: $db.formules,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FormulesTableOrderingComposer(
              $db: $db,
              $table: $db.formules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DecodeursTableOrderingComposer get decodeurId {
    final $$DecodeursTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.decodeurId,
        referencedTable: $db.decodeurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DecodeursTableOrderingComposer(
              $db: $db,
              $table: $db.decodeurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UtilisateursTableOrderingComposer get agentId {
    final $$UtilisateursTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.agentId,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableOrderingComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$VentesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VentesTable> {
  $$VentesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get statut =>
      $composableBuilder(column: $table.statut, builder: (column) => column);

  GeneratedColumn<String> get motifAnnulation => $composableBuilder(
      column: $table.motifAnnulation, builder: (column) => column);

  GeneratedColumn<DateTime> get dateVente =>
      $composableBuilder(column: $table.dateVente, builder: (column) => column);

  GeneratedColumn<DateTime> get dateValidation => $composableBuilder(
      column: $table.dateValidation, builder: (column) => column);

  $$ClientsTableAnnotationComposer get clientId {
    final $$ClientsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableAnnotationComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FormulesTableAnnotationComposer get formuleId {
    final $$FormulesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.formuleId,
        referencedTable: $db.formules,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FormulesTableAnnotationComposer(
              $db: $db,
              $table: $db.formules,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$DecodeursTableAnnotationComposer get decodeurId {
    final $$DecodeursTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.decodeurId,
        referencedTable: $db.decodeurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DecodeursTableAnnotationComposer(
              $db: $db,
              $table: $db.decodeurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UtilisateursTableAnnotationComposer get agentId {
    final $$UtilisateursTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.agentId,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableAnnotationComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> abonnementsRefs<T extends Object>(
      Expression<T> Function($$AbonnementsTableAnnotationComposer a) f) {
    final $$AbonnementsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.abonnements,
        getReferencedColumn: (t) => t.venteId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AbonnementsTableAnnotationComposer(
              $db: $db,
              $table: $db.abonnements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> installationsRefs<T extends Object>(
      Expression<T> Function($$InstallationsTableAnnotationComposer a) f) {
    final $$InstallationsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.installations,
        getReferencedColumn: (t) => t.venteId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InstallationsTableAnnotationComposer(
              $db: $db,
              $table: $db.installations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$VentesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $VentesTable,
    Vente,
    $$VentesTableFilterComposer,
    $$VentesTableOrderingComposer,
    $$VentesTableAnnotationComposer,
    $$VentesTableCreateCompanionBuilder,
    $$VentesTableUpdateCompanionBuilder,
    (Vente, $$VentesTableReferences),
    Vente,
    PrefetchHooks Function(
        {bool clientId,
        bool formuleId,
        bool decodeurId,
        bool agentId,
        bool abonnementsRefs,
        bool installationsRefs})> {
  $$VentesTableTableManager(_$AppDatabase db, $VentesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VentesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VentesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VentesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> clientId = const Value.absent(),
            Value<int> formuleId = const Value.absent(),
            Value<int?> decodeurId = const Value.absent(),
            Value<int> agentId = const Value.absent(),
            Value<String> statut = const Value.absent(),
            Value<String?> motifAnnulation = const Value.absent(),
            Value<DateTime> dateVente = const Value.absent(),
            Value<DateTime?> dateValidation = const Value.absent(),
          }) =>
              VentesCompanion(
            id: id,
            clientId: clientId,
            formuleId: formuleId,
            decodeurId: decodeurId,
            agentId: agentId,
            statut: statut,
            motifAnnulation: motifAnnulation,
            dateVente: dateVente,
            dateValidation: dateValidation,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int clientId,
            required int formuleId,
            Value<int?> decodeurId = const Value.absent(),
            required int agentId,
            Value<String> statut = const Value.absent(),
            Value<String?> motifAnnulation = const Value.absent(),
            Value<DateTime> dateVente = const Value.absent(),
            Value<DateTime?> dateValidation = const Value.absent(),
          }) =>
              VentesCompanion.insert(
            id: id,
            clientId: clientId,
            formuleId: formuleId,
            decodeurId: decodeurId,
            agentId: agentId,
            statut: statut,
            motifAnnulation: motifAnnulation,
            dateVente: dateVente,
            dateValidation: dateValidation,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$VentesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {clientId = false,
              formuleId = false,
              decodeurId = false,
              agentId = false,
              abonnementsRefs = false,
              installationsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (abonnementsRefs) db.abonnements,
                if (installationsRefs) db.installations
              ],
              addJoins: <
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
                      dynamic>>(state) {
                if (clientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clientId,
                    referencedTable: $$VentesTableReferences._clientIdTable(db),
                    referencedColumn:
                        $$VentesTableReferences._clientIdTable(db).id,
                  ) as T;
                }
                if (formuleId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.formuleId,
                    referencedTable:
                        $$VentesTableReferences._formuleIdTable(db),
                    referencedColumn:
                        $$VentesTableReferences._formuleIdTable(db).id,
                  ) as T;
                }
                if (decodeurId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.decodeurId,
                    referencedTable:
                        $$VentesTableReferences._decodeurIdTable(db),
                    referencedColumn:
                        $$VentesTableReferences._decodeurIdTable(db).id,
                  ) as T;
                }
                if (agentId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.agentId,
                    referencedTable: $$VentesTableReferences._agentIdTable(db),
                    referencedColumn:
                        $$VentesTableReferences._agentIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (abonnementsRefs)
                    await $_getPrefetchedData<Vente, $VentesTable, Abonnement>(
                        currentTable: table,
                        referencedTable:
                            $$VentesTableReferences._abonnementsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$VentesTableReferences(db, table, p0)
                                .abonnementsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.venteId == item.id),
                        typedResults: items),
                  if (installationsRefs)
                    await $_getPrefetchedData<Vente, $VentesTable,
                            Installation>(
                        currentTable: table,
                        referencedTable:
                            $$VentesTableReferences._installationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$VentesTableReferences(db, table, p0)
                                .installationsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.venteId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$VentesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $VentesTable,
    Vente,
    $$VentesTableFilterComposer,
    $$VentesTableOrderingComposer,
    $$VentesTableAnnotationComposer,
    $$VentesTableCreateCompanionBuilder,
    $$VentesTableUpdateCompanionBuilder,
    (Vente, $$VentesTableReferences),
    Vente,
    PrefetchHooks Function(
        {bool clientId,
        bool formuleId,
        bool decodeurId,
        bool agentId,
        bool abonnementsRefs,
        bool installationsRefs})>;
typedef $$AbonnementsTableCreateCompanionBuilder = AbonnementsCompanion
    Function({
  Value<int> id,
  required int venteId,
  required DateTime dateDebut,
  Value<DateTime?> dateFin,
  required double montantMensuel,
  Value<String> statut,
  Value<String?> modeReglement,
  Value<DateTime> createdAt,
});
typedef $$AbonnementsTableUpdateCompanionBuilder = AbonnementsCompanion
    Function({
  Value<int> id,
  Value<int> venteId,
  Value<DateTime> dateDebut,
  Value<DateTime?> dateFin,
  Value<double> montantMensuel,
  Value<String> statut,
  Value<String?> modeReglement,
  Value<DateTime> createdAt,
});

final class $$AbonnementsTableReferences
    extends BaseReferences<_$AppDatabase, $AbonnementsTable, Abonnement> {
  $$AbonnementsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VentesTable _venteIdTable(_$AppDatabase db) => db.ventes
      .createAlias($_aliasNameGenerator(db.abonnements.venteId, db.ventes.id));

  $$VentesTableProcessedTableManager get venteId {
    final $_column = $_itemColumn<int>('vente_id')!;

    final manager = $$VentesTableTableManager($_db, $_db.ventes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_venteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$PaiementsTable, List<Paiement>>
      _paiementsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.paiements,
              aliasName: $_aliasNameGenerator(
                  db.abonnements.id, db.paiements.abonnementId));

  $$PaiementsTableProcessedTableManager get paiementsRefs {
    final manager = $$PaiementsTableTableManager($_db, $_db.paiements)
        .filter((f) => f.abonnementId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_paiementsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$AbonnementsTableFilterComposer
    extends Composer<_$AppDatabase, $AbonnementsTable> {
  $$AbonnementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateDebut => $composableBuilder(
      column: $table.dateDebut, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateFin => $composableBuilder(
      column: $table.dateFin, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get montantMensuel => $composableBuilder(
      column: $table.montantMensuel,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get statut => $composableBuilder(
      column: $table.statut, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get modeReglement => $composableBuilder(
      column: $table.modeReglement, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$VentesTableFilterComposer get venteId {
    final $$VentesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.venteId,
        referencedTable: $db.ventes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VentesTableFilterComposer(
              $db: $db,
              $table: $db.ventes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> paiementsRefs(
      Expression<bool> Function($$PaiementsTableFilterComposer f) f) {
    final $$PaiementsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.paiements,
        getReferencedColumn: (t) => t.abonnementId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PaiementsTableFilterComposer(
              $db: $db,
              $table: $db.paiements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AbonnementsTableOrderingComposer
    extends Composer<_$AppDatabase, $AbonnementsTable> {
  $$AbonnementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateDebut => $composableBuilder(
      column: $table.dateDebut, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateFin => $composableBuilder(
      column: $table.dateFin, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get montantMensuel => $composableBuilder(
      column: $table.montantMensuel,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get statut => $composableBuilder(
      column: $table.statut, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get modeReglement => $composableBuilder(
      column: $table.modeReglement,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$VentesTableOrderingComposer get venteId {
    final $$VentesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.venteId,
        referencedTable: $db.ventes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VentesTableOrderingComposer(
              $db: $db,
              $table: $db.ventes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AbonnementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AbonnementsTable> {
  $$AbonnementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get dateDebut =>
      $composableBuilder(column: $table.dateDebut, builder: (column) => column);

  GeneratedColumn<DateTime> get dateFin =>
      $composableBuilder(column: $table.dateFin, builder: (column) => column);

  GeneratedColumn<double> get montantMensuel => $composableBuilder(
      column: $table.montantMensuel, builder: (column) => column);

  GeneratedColumn<String> get statut =>
      $composableBuilder(column: $table.statut, builder: (column) => column);

  GeneratedColumn<String> get modeReglement => $composableBuilder(
      column: $table.modeReglement, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$VentesTableAnnotationComposer get venteId {
    final $$VentesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.venteId,
        referencedTable: $db.ventes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VentesTableAnnotationComposer(
              $db: $db,
              $table: $db.ventes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> paiementsRefs<T extends Object>(
      Expression<T> Function($$PaiementsTableAnnotationComposer a) f) {
    final $$PaiementsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.paiements,
        getReferencedColumn: (t) => t.abonnementId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PaiementsTableAnnotationComposer(
              $db: $db,
              $table: $db.paiements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$AbonnementsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AbonnementsTable,
    Abonnement,
    $$AbonnementsTableFilterComposer,
    $$AbonnementsTableOrderingComposer,
    $$AbonnementsTableAnnotationComposer,
    $$AbonnementsTableCreateCompanionBuilder,
    $$AbonnementsTableUpdateCompanionBuilder,
    (Abonnement, $$AbonnementsTableReferences),
    Abonnement,
    PrefetchHooks Function({bool venteId, bool paiementsRefs})> {
  $$AbonnementsTableTableManager(_$AppDatabase db, $AbonnementsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AbonnementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AbonnementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AbonnementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> venteId = const Value.absent(),
            Value<DateTime> dateDebut = const Value.absent(),
            Value<DateTime?> dateFin = const Value.absent(),
            Value<double> montantMensuel = const Value.absent(),
            Value<String> statut = const Value.absent(),
            Value<String?> modeReglement = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              AbonnementsCompanion(
            id: id,
            venteId: venteId,
            dateDebut: dateDebut,
            dateFin: dateFin,
            montantMensuel: montantMensuel,
            statut: statut,
            modeReglement: modeReglement,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int venteId,
            required DateTime dateDebut,
            Value<DateTime?> dateFin = const Value.absent(),
            required double montantMensuel,
            Value<String> statut = const Value.absent(),
            Value<String?> modeReglement = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              AbonnementsCompanion.insert(
            id: id,
            venteId: venteId,
            dateDebut: dateDebut,
            dateFin: dateFin,
            montantMensuel: montantMensuel,
            statut: statut,
            modeReglement: modeReglement,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AbonnementsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({venteId = false, paiementsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (paiementsRefs) db.paiements],
              addJoins: <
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
                      dynamic>>(state) {
                if (venteId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.venteId,
                    referencedTable:
                        $$AbonnementsTableReferences._venteIdTable(db),
                    referencedColumn:
                        $$AbonnementsTableReferences._venteIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (paiementsRefs)
                    await $_getPrefetchedData<Abonnement, $AbonnementsTable,
                            Paiement>(
                        currentTable: table,
                        referencedTable: $$AbonnementsTableReferences
                            ._paiementsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$AbonnementsTableReferences(db, table, p0)
                                .paiementsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.abonnementId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$AbonnementsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AbonnementsTable,
    Abonnement,
    $$AbonnementsTableFilterComposer,
    $$AbonnementsTableOrderingComposer,
    $$AbonnementsTableAnnotationComposer,
    $$AbonnementsTableCreateCompanionBuilder,
    $$AbonnementsTableUpdateCompanionBuilder,
    (Abonnement, $$AbonnementsTableReferences),
    Abonnement,
    PrefetchHooks Function({bool venteId, bool paiementsRefs})>;
typedef $$PaiementsTableCreateCompanionBuilder = PaiementsCompanion Function({
  Value<int> id,
  required int abonnementId,
  required double montant,
  required DateTime datePaiement,
  required String mode,
  Value<String?> reference,
  required int agentId,
  Value<DateTime> createdAt,
});
typedef $$PaiementsTableUpdateCompanionBuilder = PaiementsCompanion Function({
  Value<int> id,
  Value<int> abonnementId,
  Value<double> montant,
  Value<DateTime> datePaiement,
  Value<String> mode,
  Value<String?> reference,
  Value<int> agentId,
  Value<DateTime> createdAt,
});

final class $$PaiementsTableReferences
    extends BaseReferences<_$AppDatabase, $PaiementsTable, Paiement> {
  $$PaiementsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AbonnementsTable _abonnementIdTable(_$AppDatabase db) =>
      db.abonnements.createAlias(
          $_aliasNameGenerator(db.paiements.abonnementId, db.abonnements.id));

  $$AbonnementsTableProcessedTableManager get abonnementId {
    final $_column = $_itemColumn<int>('abonnement_id')!;

    final manager = $$AbonnementsTableTableManager($_db, $_db.abonnements)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_abonnementIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $UtilisateursTable _agentIdTable(_$AppDatabase db) =>
      db.utilisateurs.createAlias(
          $_aliasNameGenerator(db.paiements.agentId, db.utilisateurs.id));

  $$UtilisateursTableProcessedTableManager get agentId {
    final $_column = $_itemColumn<int>('agent_id')!;

    final manager = $$UtilisateursTableTableManager($_db, $_db.utilisateurs)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_agentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PaiementsTableFilterComposer
    extends Composer<_$AppDatabase, $PaiementsTable> {
  $$PaiementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get montant => $composableBuilder(
      column: $table.montant, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get datePaiement => $composableBuilder(
      column: $table.datePaiement, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mode => $composableBuilder(
      column: $table.mode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reference => $composableBuilder(
      column: $table.reference, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$AbonnementsTableFilterComposer get abonnementId {
    final $$AbonnementsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.abonnementId,
        referencedTable: $db.abonnements,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AbonnementsTableFilterComposer(
              $db: $db,
              $table: $db.abonnements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UtilisateursTableFilterComposer get agentId {
    final $$UtilisateursTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.agentId,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableFilterComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PaiementsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaiementsTable> {
  $$PaiementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get montant => $composableBuilder(
      column: $table.montant, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get datePaiement => $composableBuilder(
      column: $table.datePaiement,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mode => $composableBuilder(
      column: $table.mode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reference => $composableBuilder(
      column: $table.reference, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$AbonnementsTableOrderingComposer get abonnementId {
    final $$AbonnementsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.abonnementId,
        referencedTable: $db.abonnements,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AbonnementsTableOrderingComposer(
              $db: $db,
              $table: $db.abonnements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UtilisateursTableOrderingComposer get agentId {
    final $$UtilisateursTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.agentId,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableOrderingComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PaiementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaiementsTable> {
  $$PaiementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get montant =>
      $composableBuilder(column: $table.montant, builder: (column) => column);

  GeneratedColumn<DateTime> get datePaiement => $composableBuilder(
      column: $table.datePaiement, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$AbonnementsTableAnnotationComposer get abonnementId {
    final $$AbonnementsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.abonnementId,
        referencedTable: $db.abonnements,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AbonnementsTableAnnotationComposer(
              $db: $db,
              $table: $db.abonnements,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UtilisateursTableAnnotationComposer get agentId {
    final $$UtilisateursTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.agentId,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableAnnotationComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PaiementsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PaiementsTable,
    Paiement,
    $$PaiementsTableFilterComposer,
    $$PaiementsTableOrderingComposer,
    $$PaiementsTableAnnotationComposer,
    $$PaiementsTableCreateCompanionBuilder,
    $$PaiementsTableUpdateCompanionBuilder,
    (Paiement, $$PaiementsTableReferences),
    Paiement,
    PrefetchHooks Function({bool abonnementId, bool agentId})> {
  $$PaiementsTableTableManager(_$AppDatabase db, $PaiementsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaiementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaiementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaiementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> abonnementId = const Value.absent(),
            Value<double> montant = const Value.absent(),
            Value<DateTime> datePaiement = const Value.absent(),
            Value<String> mode = const Value.absent(),
            Value<String?> reference = const Value.absent(),
            Value<int> agentId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              PaiementsCompanion(
            id: id,
            abonnementId: abonnementId,
            montant: montant,
            datePaiement: datePaiement,
            mode: mode,
            reference: reference,
            agentId: agentId,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int abonnementId,
            required double montant,
            required DateTime datePaiement,
            required String mode,
            Value<String?> reference = const Value.absent(),
            required int agentId,
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              PaiementsCompanion.insert(
            id: id,
            abonnementId: abonnementId,
            montant: montant,
            datePaiement: datePaiement,
            mode: mode,
            reference: reference,
            agentId: agentId,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PaiementsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({abonnementId = false, agentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (abonnementId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.abonnementId,
                    referencedTable:
                        $$PaiementsTableReferences._abonnementIdTable(db),
                    referencedColumn:
                        $$PaiementsTableReferences._abonnementIdTable(db).id,
                  ) as T;
                }
                if (agentId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.agentId,
                    referencedTable:
                        $$PaiementsTableReferences._agentIdTable(db),
                    referencedColumn:
                        $$PaiementsTableReferences._agentIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$PaiementsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PaiementsTable,
    Paiement,
    $$PaiementsTableFilterComposer,
    $$PaiementsTableOrderingComposer,
    $$PaiementsTableAnnotationComposer,
    $$PaiementsTableCreateCompanionBuilder,
    $$PaiementsTableUpdateCompanionBuilder,
    (Paiement, $$PaiementsTableReferences),
    Paiement,
    PrefetchHooks Function({bool abonnementId, bool agentId})>;
typedef $$InstallationsTableCreateCompanionBuilder = InstallationsCompanion
    Function({
  Value<int> id,
  required int venteId,
  required int technicienId,
  required DateTime datePrevue,
  Value<DateTime?> dateReelle,
  Value<double?> signalPct,
  Value<double?> azimut,
  Value<double?> elevation,
  Value<double?> longueurCable,
  Value<String?> photosPaths,
  Value<String?> rapportPath,
  Value<bool> checklistComplete,
  Value<String> statut,
  Value<String?> signatureClientPath,
  Value<DateTime> createdAt,
});
typedef $$InstallationsTableUpdateCompanionBuilder = InstallationsCompanion
    Function({
  Value<int> id,
  Value<int> venteId,
  Value<int> technicienId,
  Value<DateTime> datePrevue,
  Value<DateTime?> dateReelle,
  Value<double?> signalPct,
  Value<double?> azimut,
  Value<double?> elevation,
  Value<double?> longueurCable,
  Value<String?> photosPaths,
  Value<String?> rapportPath,
  Value<bool> checklistComplete,
  Value<String> statut,
  Value<String?> signatureClientPath,
  Value<DateTime> createdAt,
});

final class $$InstallationsTableReferences
    extends BaseReferences<_$AppDatabase, $InstallationsTable, Installation> {
  $$InstallationsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $VentesTable _venteIdTable(_$AppDatabase db) => db.ventes.createAlias(
      $_aliasNameGenerator(db.installations.venteId, db.ventes.id));

  $$VentesTableProcessedTableManager get venteId {
    final $_column = $_itemColumn<int>('vente_id')!;

    final manager = $$VentesTableTableManager($_db, $_db.ventes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_venteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $UtilisateursTable _technicienIdTable(_$AppDatabase db) =>
      db.utilisateurs.createAlias($_aliasNameGenerator(
          db.installations.technicienId, db.utilisateurs.id));

  $$UtilisateursTableProcessedTableManager get technicienId {
    final $_column = $_itemColumn<int>('technicien_id')!;

    final manager = $$UtilisateursTableTableManager($_db, $_db.utilisateurs)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_technicienIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$InstallationsTableFilterComposer
    extends Composer<_$AppDatabase, $InstallationsTable> {
  $$InstallationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get datePrevue => $composableBuilder(
      column: $table.datePrevue, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateReelle => $composableBuilder(
      column: $table.dateReelle, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get signalPct => $composableBuilder(
      column: $table.signalPct, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get azimut => $composableBuilder(
      column: $table.azimut, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get elevation => $composableBuilder(
      column: $table.elevation, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longueurCable => $composableBuilder(
      column: $table.longueurCable, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get photosPaths => $composableBuilder(
      column: $table.photosPaths, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rapportPath => $composableBuilder(
      column: $table.rapportPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get checklistComplete => $composableBuilder(
      column: $table.checklistComplete,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get statut => $composableBuilder(
      column: $table.statut, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get signatureClientPath => $composableBuilder(
      column: $table.signatureClientPath,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$VentesTableFilterComposer get venteId {
    final $$VentesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.venteId,
        referencedTable: $db.ventes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VentesTableFilterComposer(
              $db: $db,
              $table: $db.ventes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UtilisateursTableFilterComposer get technicienId {
    final $$UtilisateursTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.technicienId,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableFilterComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InstallationsTableOrderingComposer
    extends Composer<_$AppDatabase, $InstallationsTable> {
  $$InstallationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get datePrevue => $composableBuilder(
      column: $table.datePrevue, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateReelle => $composableBuilder(
      column: $table.dateReelle, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get signalPct => $composableBuilder(
      column: $table.signalPct, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get azimut => $composableBuilder(
      column: $table.azimut, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get elevation => $composableBuilder(
      column: $table.elevation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longueurCable => $composableBuilder(
      column: $table.longueurCable,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get photosPaths => $composableBuilder(
      column: $table.photosPaths, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rapportPath => $composableBuilder(
      column: $table.rapportPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get checklistComplete => $composableBuilder(
      column: $table.checklistComplete,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get statut => $composableBuilder(
      column: $table.statut, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get signatureClientPath => $composableBuilder(
      column: $table.signatureClientPath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$VentesTableOrderingComposer get venteId {
    final $$VentesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.venteId,
        referencedTable: $db.ventes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VentesTableOrderingComposer(
              $db: $db,
              $table: $db.ventes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UtilisateursTableOrderingComposer get technicienId {
    final $$UtilisateursTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.technicienId,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableOrderingComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InstallationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstallationsTable> {
  $$InstallationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get datePrevue => $composableBuilder(
      column: $table.datePrevue, builder: (column) => column);

  GeneratedColumn<DateTime> get dateReelle => $composableBuilder(
      column: $table.dateReelle, builder: (column) => column);

  GeneratedColumn<double> get signalPct =>
      $composableBuilder(column: $table.signalPct, builder: (column) => column);

  GeneratedColumn<double> get azimut =>
      $composableBuilder(column: $table.azimut, builder: (column) => column);

  GeneratedColumn<double> get elevation =>
      $composableBuilder(column: $table.elevation, builder: (column) => column);

  GeneratedColumn<double> get longueurCable => $composableBuilder(
      column: $table.longueurCable, builder: (column) => column);

  GeneratedColumn<String> get photosPaths => $composableBuilder(
      column: $table.photosPaths, builder: (column) => column);

  GeneratedColumn<String> get rapportPath => $composableBuilder(
      column: $table.rapportPath, builder: (column) => column);

  GeneratedColumn<bool> get checklistComplete => $composableBuilder(
      column: $table.checklistComplete, builder: (column) => column);

  GeneratedColumn<String> get statut =>
      $composableBuilder(column: $table.statut, builder: (column) => column);

  GeneratedColumn<String> get signatureClientPath => $composableBuilder(
      column: $table.signatureClientPath, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$VentesTableAnnotationComposer get venteId {
    final $$VentesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.venteId,
        referencedTable: $db.ventes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$VentesTableAnnotationComposer(
              $db: $db,
              $table: $db.ventes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UtilisateursTableAnnotationComposer get technicienId {
    final $$UtilisateursTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.technicienId,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableAnnotationComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InstallationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InstallationsTable,
    Installation,
    $$InstallationsTableFilterComposer,
    $$InstallationsTableOrderingComposer,
    $$InstallationsTableAnnotationComposer,
    $$InstallationsTableCreateCompanionBuilder,
    $$InstallationsTableUpdateCompanionBuilder,
    (Installation, $$InstallationsTableReferences),
    Installation,
    PrefetchHooks Function({bool venteId, bool technicienId})> {
  $$InstallationsTableTableManager(_$AppDatabase db, $InstallationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstallationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InstallationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InstallationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> venteId = const Value.absent(),
            Value<int> technicienId = const Value.absent(),
            Value<DateTime> datePrevue = const Value.absent(),
            Value<DateTime?> dateReelle = const Value.absent(),
            Value<double?> signalPct = const Value.absent(),
            Value<double?> azimut = const Value.absent(),
            Value<double?> elevation = const Value.absent(),
            Value<double?> longueurCable = const Value.absent(),
            Value<String?> photosPaths = const Value.absent(),
            Value<String?> rapportPath = const Value.absent(),
            Value<bool> checklistComplete = const Value.absent(),
            Value<String> statut = const Value.absent(),
            Value<String?> signatureClientPath = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              InstallationsCompanion(
            id: id,
            venteId: venteId,
            technicienId: technicienId,
            datePrevue: datePrevue,
            dateReelle: dateReelle,
            signalPct: signalPct,
            azimut: azimut,
            elevation: elevation,
            longueurCable: longueurCable,
            photosPaths: photosPaths,
            rapportPath: rapportPath,
            checklistComplete: checklistComplete,
            statut: statut,
            signatureClientPath: signatureClientPath,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int venteId,
            required int technicienId,
            required DateTime datePrevue,
            Value<DateTime?> dateReelle = const Value.absent(),
            Value<double?> signalPct = const Value.absent(),
            Value<double?> azimut = const Value.absent(),
            Value<double?> elevation = const Value.absent(),
            Value<double?> longueurCable = const Value.absent(),
            Value<String?> photosPaths = const Value.absent(),
            Value<String?> rapportPath = const Value.absent(),
            Value<bool> checklistComplete = const Value.absent(),
            Value<String> statut = const Value.absent(),
            Value<String?> signatureClientPath = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              InstallationsCompanion.insert(
            id: id,
            venteId: venteId,
            technicienId: technicienId,
            datePrevue: datePrevue,
            dateReelle: dateReelle,
            signalPct: signalPct,
            azimut: azimut,
            elevation: elevation,
            longueurCable: longueurCable,
            photosPaths: photosPaths,
            rapportPath: rapportPath,
            checklistComplete: checklistComplete,
            statut: statut,
            signatureClientPath: signatureClientPath,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$InstallationsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({venteId = false, technicienId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (venteId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.venteId,
                    referencedTable:
                        $$InstallationsTableReferences._venteIdTable(db),
                    referencedColumn:
                        $$InstallationsTableReferences._venteIdTable(db).id,
                  ) as T;
                }
                if (technicienId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.technicienId,
                    referencedTable:
                        $$InstallationsTableReferences._technicienIdTable(db),
                    referencedColumn: $$InstallationsTableReferences
                        ._technicienIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$InstallationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $InstallationsTable,
    Installation,
    $$InstallationsTableFilterComposer,
    $$InstallationsTableOrderingComposer,
    $$InstallationsTableAnnotationComposer,
    $$InstallationsTableCreateCompanionBuilder,
    $$InstallationsTableUpdateCompanionBuilder,
    (Installation, $$InstallationsTableReferences),
    Installation,
    PrefetchHooks Function({bool venteId, bool technicienId})>;
typedef $$TicketsDepannageTableCreateCompanionBuilder
    = TicketsDepannageCompanion Function({
  Value<int> id,
  required int clientId,
  Value<int?> assigneA,
  required String categorie,
  required String description,
  Value<String?> codeErreur,
  Value<String> statut,
  Value<String?> etapesResolution,
  Value<DateTime?> dateEscalade,
  Value<DateTime?> dateResolution,
  Value<DateTime> createdAt,
});
typedef $$TicketsDepannageTableUpdateCompanionBuilder
    = TicketsDepannageCompanion Function({
  Value<int> id,
  Value<int> clientId,
  Value<int?> assigneA,
  Value<String> categorie,
  Value<String> description,
  Value<String?> codeErreur,
  Value<String> statut,
  Value<String?> etapesResolution,
  Value<DateTime?> dateEscalade,
  Value<DateTime?> dateResolution,
  Value<DateTime> createdAt,
});

final class $$TicketsDepannageTableReferences extends BaseReferences<
    _$AppDatabase, $TicketsDepannageTable, TicketsDepannageData> {
  $$TicketsDepannageTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ClientsTable _clientIdTable(_$AppDatabase db) =>
      db.clients.createAlias(
          $_aliasNameGenerator(db.ticketsDepannage.clientId, db.clients.id));

  $$ClientsTableProcessedTableManager get clientId {
    final $_column = $_itemColumn<int>('client_id')!;

    final manager = $$ClientsTableTableManager($_db, $_db.clients)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $UtilisateursTable _assigneATable(_$AppDatabase db) =>
      db.utilisateurs.createAlias($_aliasNameGenerator(
          db.ticketsDepannage.assigneA, db.utilisateurs.id));

  $$UtilisateursTableProcessedTableManager? get assigneA {
    final $_column = $_itemColumn<int>('assigne_a');
    if ($_column == null) return null;
    final manager = $$UtilisateursTableTableManager($_db, $_db.utilisateurs)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_assigneATable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TicketsDepannageTableFilterComposer
    extends Composer<_$AppDatabase, $TicketsDepannageTable> {
  $$TicketsDepannageTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get categorie => $composableBuilder(
      column: $table.categorie, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get codeErreur => $composableBuilder(
      column: $table.codeErreur, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get statut => $composableBuilder(
      column: $table.statut, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get etapesResolution => $composableBuilder(
      column: $table.etapesResolution,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateEscalade => $composableBuilder(
      column: $table.dateEscalade, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateResolution => $composableBuilder(
      column: $table.dateResolution,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$ClientsTableFilterComposer get clientId {
    final $$ClientsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableFilterComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UtilisateursTableFilterComposer get assigneA {
    final $$UtilisateursTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.assigneA,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableFilterComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TicketsDepannageTableOrderingComposer
    extends Composer<_$AppDatabase, $TicketsDepannageTable> {
  $$TicketsDepannageTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get categorie => $composableBuilder(
      column: $table.categorie, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get codeErreur => $composableBuilder(
      column: $table.codeErreur, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get statut => $composableBuilder(
      column: $table.statut, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get etapesResolution => $composableBuilder(
      column: $table.etapesResolution,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateEscalade => $composableBuilder(
      column: $table.dateEscalade,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateResolution => $composableBuilder(
      column: $table.dateResolution,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$ClientsTableOrderingComposer get clientId {
    final $$ClientsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableOrderingComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UtilisateursTableOrderingComposer get assigneA {
    final $$UtilisateursTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.assigneA,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableOrderingComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TicketsDepannageTableAnnotationComposer
    extends Composer<_$AppDatabase, $TicketsDepannageTable> {
  $$TicketsDepannageTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get categorie =>
      $composableBuilder(column: $table.categorie, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get codeErreur => $composableBuilder(
      column: $table.codeErreur, builder: (column) => column);

  GeneratedColumn<String> get statut =>
      $composableBuilder(column: $table.statut, builder: (column) => column);

  GeneratedColumn<String> get etapesResolution => $composableBuilder(
      column: $table.etapesResolution, builder: (column) => column);

  GeneratedColumn<DateTime> get dateEscalade => $composableBuilder(
      column: $table.dateEscalade, builder: (column) => column);

  GeneratedColumn<DateTime> get dateResolution => $composableBuilder(
      column: $table.dateResolution, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ClientsTableAnnotationComposer get clientId {
    final $$ClientsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableAnnotationComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$UtilisateursTableAnnotationComposer get assigneA {
    final $$UtilisateursTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.assigneA,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableAnnotationComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TicketsDepannageTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TicketsDepannageTable,
    TicketsDepannageData,
    $$TicketsDepannageTableFilterComposer,
    $$TicketsDepannageTableOrderingComposer,
    $$TicketsDepannageTableAnnotationComposer,
    $$TicketsDepannageTableCreateCompanionBuilder,
    $$TicketsDepannageTableUpdateCompanionBuilder,
    (TicketsDepannageData, $$TicketsDepannageTableReferences),
    TicketsDepannageData,
    PrefetchHooks Function({bool clientId, bool assigneA})> {
  $$TicketsDepannageTableTableManager(
      _$AppDatabase db, $TicketsDepannageTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TicketsDepannageTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TicketsDepannageTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TicketsDepannageTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> clientId = const Value.absent(),
            Value<int?> assigneA = const Value.absent(),
            Value<String> categorie = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<String?> codeErreur = const Value.absent(),
            Value<String> statut = const Value.absent(),
            Value<String?> etapesResolution = const Value.absent(),
            Value<DateTime?> dateEscalade = const Value.absent(),
            Value<DateTime?> dateResolution = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              TicketsDepannageCompanion(
            id: id,
            clientId: clientId,
            assigneA: assigneA,
            categorie: categorie,
            description: description,
            codeErreur: codeErreur,
            statut: statut,
            etapesResolution: etapesResolution,
            dateEscalade: dateEscalade,
            dateResolution: dateResolution,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int clientId,
            Value<int?> assigneA = const Value.absent(),
            required String categorie,
            required String description,
            Value<String?> codeErreur = const Value.absent(),
            Value<String> statut = const Value.absent(),
            Value<String?> etapesResolution = const Value.absent(),
            Value<DateTime?> dateEscalade = const Value.absent(),
            Value<DateTime?> dateResolution = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              TicketsDepannageCompanion.insert(
            id: id,
            clientId: clientId,
            assigneA: assigneA,
            categorie: categorie,
            description: description,
            codeErreur: codeErreur,
            statut: statut,
            etapesResolution: etapesResolution,
            dateEscalade: dateEscalade,
            dateResolution: dateResolution,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$TicketsDepannageTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({clientId = false, assigneA = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (clientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clientId,
                    referencedTable:
                        $$TicketsDepannageTableReferences._clientIdTable(db),
                    referencedColumn:
                        $$TicketsDepannageTableReferences._clientIdTable(db).id,
                  ) as T;
                }
                if (assigneA) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.assigneA,
                    referencedTable:
                        $$TicketsDepannageTableReferences._assigneATable(db),
                    referencedColumn:
                        $$TicketsDepannageTableReferences._assigneATable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$TicketsDepannageTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TicketsDepannageTable,
    TicketsDepannageData,
    $$TicketsDepannageTableFilterComposer,
    $$TicketsDepannageTableOrderingComposer,
    $$TicketsDepannageTableAnnotationComposer,
    $$TicketsDepannageTableCreateCompanionBuilder,
    $$TicketsDepannageTableUpdateCompanionBuilder,
    (TicketsDepannageData, $$TicketsDepannageTableReferences),
    TicketsDepannageData,
    PrefetchHooks Function({bool clientId, bool assigneA})>;
typedef $$ReparationsTableCreateCompanionBuilder = ReparationsCompanion
    Function({
  Value<int> id,
  required int decodeurId,
  required int clientId,
  required String defautConstate,
  required bool sousGarantie,
  Value<String> statut,
  Value<String?> notesInterne,
  Value<String?> bordereauPath,
  Value<DateTime> dateReception,
  Value<DateTime?> dateRestitution,
});
typedef $$ReparationsTableUpdateCompanionBuilder = ReparationsCompanion
    Function({
  Value<int> id,
  Value<int> decodeurId,
  Value<int> clientId,
  Value<String> defautConstate,
  Value<bool> sousGarantie,
  Value<String> statut,
  Value<String?> notesInterne,
  Value<String?> bordereauPath,
  Value<DateTime> dateReception,
  Value<DateTime?> dateRestitution,
});

final class $$ReparationsTableReferences
    extends BaseReferences<_$AppDatabase, $ReparationsTable, Reparation> {
  $$ReparationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DecodeursTable _decodeurIdTable(_$AppDatabase db) =>
      db.decodeurs.createAlias(
          $_aliasNameGenerator(db.reparations.decodeurId, db.decodeurs.id));

  $$DecodeursTableProcessedTableManager get decodeurId {
    final $_column = $_itemColumn<int>('decodeur_id')!;

    final manager = $$DecodeursTableTableManager($_db, $_db.decodeurs)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_decodeurIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ClientsTable _clientIdTable(_$AppDatabase db) =>
      db.clients.createAlias(
          $_aliasNameGenerator(db.reparations.clientId, db.clients.id));

  $$ClientsTableProcessedTableManager get clientId {
    final $_column = $_itemColumn<int>('client_id')!;

    final manager = $$ClientsTableTableManager($_db, $_db.clients)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$DevisTable, List<Devi>> _devisRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.devis,
          aliasName:
              $_aliasNameGenerator(db.reparations.id, db.devis.reparationId));

  $$DevisTableProcessedTableManager get devisRefs {
    final manager = $$DevisTableTableManager($_db, $_db.devis)
        .filter((f) => f.reparationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_devisRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ReparationsTableFilterComposer
    extends Composer<_$AppDatabase, $ReparationsTable> {
  $$ReparationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get defautConstate => $composableBuilder(
      column: $table.defautConstate,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get sousGarantie => $composableBuilder(
      column: $table.sousGarantie, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get statut => $composableBuilder(
      column: $table.statut, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notesInterne => $composableBuilder(
      column: $table.notesInterne, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bordereauPath => $composableBuilder(
      column: $table.bordereauPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateReception => $composableBuilder(
      column: $table.dateReception, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dateRestitution => $composableBuilder(
      column: $table.dateRestitution,
      builder: (column) => ColumnFilters(column));

  $$DecodeursTableFilterComposer get decodeurId {
    final $$DecodeursTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.decodeurId,
        referencedTable: $db.decodeurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DecodeursTableFilterComposer(
              $db: $db,
              $table: $db.decodeurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ClientsTableFilterComposer get clientId {
    final $$ClientsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableFilterComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> devisRefs(
      Expression<bool> Function($$DevisTableFilterComposer f) f) {
    final $$DevisTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.devis,
        getReferencedColumn: (t) => t.reparationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DevisTableFilterComposer(
              $db: $db,
              $table: $db.devis,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ReparationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReparationsTable> {
  $$ReparationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get defautConstate => $composableBuilder(
      column: $table.defautConstate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get sousGarantie => $composableBuilder(
      column: $table.sousGarantie,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get statut => $composableBuilder(
      column: $table.statut, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notesInterne => $composableBuilder(
      column: $table.notesInterne,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bordereauPath => $composableBuilder(
      column: $table.bordereauPath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateReception => $composableBuilder(
      column: $table.dateReception,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dateRestitution => $composableBuilder(
      column: $table.dateRestitution,
      builder: (column) => ColumnOrderings(column));

  $$DecodeursTableOrderingComposer get decodeurId {
    final $$DecodeursTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.decodeurId,
        referencedTable: $db.decodeurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DecodeursTableOrderingComposer(
              $db: $db,
              $table: $db.decodeurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ClientsTableOrderingComposer get clientId {
    final $$ClientsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableOrderingComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ReparationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReparationsTable> {
  $$ReparationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get defautConstate => $composableBuilder(
      column: $table.defautConstate, builder: (column) => column);

  GeneratedColumn<bool> get sousGarantie => $composableBuilder(
      column: $table.sousGarantie, builder: (column) => column);

  GeneratedColumn<String> get statut =>
      $composableBuilder(column: $table.statut, builder: (column) => column);

  GeneratedColumn<String> get notesInterne => $composableBuilder(
      column: $table.notesInterne, builder: (column) => column);

  GeneratedColumn<String> get bordereauPath => $composableBuilder(
      column: $table.bordereauPath, builder: (column) => column);

  GeneratedColumn<DateTime> get dateReception => $composableBuilder(
      column: $table.dateReception, builder: (column) => column);

  GeneratedColumn<DateTime> get dateRestitution => $composableBuilder(
      column: $table.dateRestitution, builder: (column) => column);

  $$DecodeursTableAnnotationComposer get decodeurId {
    final $$DecodeursTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.decodeurId,
        referencedTable: $db.decodeurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DecodeursTableAnnotationComposer(
              $db: $db,
              $table: $db.decodeurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ClientsTableAnnotationComposer get clientId {
    final $$ClientsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.clientId,
        referencedTable: $db.clients,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClientsTableAnnotationComposer(
              $db: $db,
              $table: $db.clients,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> devisRefs<T extends Object>(
      Expression<T> Function($$DevisTableAnnotationComposer a) f) {
    final $$DevisTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.devis,
        getReferencedColumn: (t) => t.reparationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DevisTableAnnotationComposer(
              $db: $db,
              $table: $db.devis,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ReparationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ReparationsTable,
    Reparation,
    $$ReparationsTableFilterComposer,
    $$ReparationsTableOrderingComposer,
    $$ReparationsTableAnnotationComposer,
    $$ReparationsTableCreateCompanionBuilder,
    $$ReparationsTableUpdateCompanionBuilder,
    (Reparation, $$ReparationsTableReferences),
    Reparation,
    PrefetchHooks Function({bool decodeurId, bool clientId, bool devisRefs})> {
  $$ReparationsTableTableManager(_$AppDatabase db, $ReparationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReparationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReparationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReparationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> decodeurId = const Value.absent(),
            Value<int> clientId = const Value.absent(),
            Value<String> defautConstate = const Value.absent(),
            Value<bool> sousGarantie = const Value.absent(),
            Value<String> statut = const Value.absent(),
            Value<String?> notesInterne = const Value.absent(),
            Value<String?> bordereauPath = const Value.absent(),
            Value<DateTime> dateReception = const Value.absent(),
            Value<DateTime?> dateRestitution = const Value.absent(),
          }) =>
              ReparationsCompanion(
            id: id,
            decodeurId: decodeurId,
            clientId: clientId,
            defautConstate: defautConstate,
            sousGarantie: sousGarantie,
            statut: statut,
            notesInterne: notesInterne,
            bordereauPath: bordereauPath,
            dateReception: dateReception,
            dateRestitution: dateRestitution,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int decodeurId,
            required int clientId,
            required String defautConstate,
            required bool sousGarantie,
            Value<String> statut = const Value.absent(),
            Value<String?> notesInterne = const Value.absent(),
            Value<String?> bordereauPath = const Value.absent(),
            Value<DateTime> dateReception = const Value.absent(),
            Value<DateTime?> dateRestitution = const Value.absent(),
          }) =>
              ReparationsCompanion.insert(
            id: id,
            decodeurId: decodeurId,
            clientId: clientId,
            defautConstate: defautConstate,
            sousGarantie: sousGarantie,
            statut: statut,
            notesInterne: notesInterne,
            bordereauPath: bordereauPath,
            dateReception: dateReception,
            dateRestitution: dateRestitution,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ReparationsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {decodeurId = false, clientId = false, devisRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (devisRefs) db.devis],
              addJoins: <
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
                      dynamic>>(state) {
                if (decodeurId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.decodeurId,
                    referencedTable:
                        $$ReparationsTableReferences._decodeurIdTable(db),
                    referencedColumn:
                        $$ReparationsTableReferences._decodeurIdTable(db).id,
                  ) as T;
                }
                if (clientId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.clientId,
                    referencedTable:
                        $$ReparationsTableReferences._clientIdTable(db),
                    referencedColumn:
                        $$ReparationsTableReferences._clientIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (devisRefs)
                    await $_getPrefetchedData<Reparation, $ReparationsTable,
                            Devi>(
                        currentTable: table,
                        referencedTable:
                            $$ReparationsTableReferences._devisRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ReparationsTableReferences(db, table, p0)
                                .devisRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.reparationId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ReparationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ReparationsTable,
    Reparation,
    $$ReparationsTableFilterComposer,
    $$ReparationsTableOrderingComposer,
    $$ReparationsTableAnnotationComposer,
    $$ReparationsTableCreateCompanionBuilder,
    $$ReparationsTableUpdateCompanionBuilder,
    (Reparation, $$ReparationsTableReferences),
    Reparation,
    PrefetchHooks Function({bool decodeurId, bool clientId, bool devisRefs})>;
typedef $$DevisTableCreateCompanionBuilder = DevisCompanion Function({
  Value<int> id,
  required int reparationId,
  required double montantHt,
  required double montantTtc,
  required String lignes,
  Value<String> statutValidation,
  Value<DateTime> createdAt,
});
typedef $$DevisTableUpdateCompanionBuilder = DevisCompanion Function({
  Value<int> id,
  Value<int> reparationId,
  Value<double> montantHt,
  Value<double> montantTtc,
  Value<String> lignes,
  Value<String> statutValidation,
  Value<DateTime> createdAt,
});

final class $$DevisTableReferences
    extends BaseReferences<_$AppDatabase, $DevisTable, Devi> {
  $$DevisTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ReparationsTable _reparationIdTable(_$AppDatabase db) =>
      db.reparations.createAlias(
          $_aliasNameGenerator(db.devis.reparationId, db.reparations.id));

  $$ReparationsTableProcessedTableManager get reparationId {
    final $_column = $_itemColumn<int>('reparation_id')!;

    final manager = $$ReparationsTableTableManager($_db, $_db.reparations)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_reparationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DevisTableFilterComposer extends Composer<_$AppDatabase, $DevisTable> {
  $$DevisTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get montantHt => $composableBuilder(
      column: $table.montantHt, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get montantTtc => $composableBuilder(
      column: $table.montantTtc, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lignes => $composableBuilder(
      column: $table.lignes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get statutValidation => $composableBuilder(
      column: $table.statutValidation,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$ReparationsTableFilterComposer get reparationId {
    final $$ReparationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.reparationId,
        referencedTable: $db.reparations,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReparationsTableFilterComposer(
              $db: $db,
              $table: $db.reparations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DevisTableOrderingComposer
    extends Composer<_$AppDatabase, $DevisTable> {
  $$DevisTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get montantHt => $composableBuilder(
      column: $table.montantHt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get montantTtc => $composableBuilder(
      column: $table.montantTtc, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lignes => $composableBuilder(
      column: $table.lignes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get statutValidation => $composableBuilder(
      column: $table.statutValidation,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$ReparationsTableOrderingComposer get reparationId {
    final $$ReparationsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.reparationId,
        referencedTable: $db.reparations,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReparationsTableOrderingComposer(
              $db: $db,
              $table: $db.reparations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DevisTableAnnotationComposer
    extends Composer<_$AppDatabase, $DevisTable> {
  $$DevisTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get montantHt =>
      $composableBuilder(column: $table.montantHt, builder: (column) => column);

  GeneratedColumn<double> get montantTtc => $composableBuilder(
      column: $table.montantTtc, builder: (column) => column);

  GeneratedColumn<String> get lignes =>
      $composableBuilder(column: $table.lignes, builder: (column) => column);

  GeneratedColumn<String> get statutValidation => $composableBuilder(
      column: $table.statutValidation, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ReparationsTableAnnotationComposer get reparationId {
    final $$ReparationsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.reparationId,
        referencedTable: $db.reparations,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReparationsTableAnnotationComposer(
              $db: $db,
              $table: $db.reparations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DevisTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DevisTable,
    Devi,
    $$DevisTableFilterComposer,
    $$DevisTableOrderingComposer,
    $$DevisTableAnnotationComposer,
    $$DevisTableCreateCompanionBuilder,
    $$DevisTableUpdateCompanionBuilder,
    (Devi, $$DevisTableReferences),
    Devi,
    PrefetchHooks Function({bool reparationId})> {
  $$DevisTableTableManager(_$AppDatabase db, $DevisTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DevisTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DevisTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DevisTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> reparationId = const Value.absent(),
            Value<double> montantHt = const Value.absent(),
            Value<double> montantTtc = const Value.absent(),
            Value<String> lignes = const Value.absent(),
            Value<String> statutValidation = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              DevisCompanion(
            id: id,
            reparationId: reparationId,
            montantHt: montantHt,
            montantTtc: montantTtc,
            lignes: lignes,
            statutValidation: statutValidation,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int reparationId,
            required double montantHt,
            required double montantTtc,
            required String lignes,
            Value<String> statutValidation = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              DevisCompanion.insert(
            id: id,
            reparationId: reparationId,
            montantHt: montantHt,
            montantTtc: montantTtc,
            lignes: lignes,
            statutValidation: statutValidation,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$DevisTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({reparationId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (reparationId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.reparationId,
                    referencedTable:
                        $$DevisTableReferences._reparationIdTable(db),
                    referencedColumn:
                        $$DevisTableReferences._reparationIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$DevisTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DevisTable,
    Devi,
    $$DevisTableFilterComposer,
    $$DevisTableOrderingComposer,
    $$DevisTableAnnotationComposer,
    $$DevisTableCreateCompanionBuilder,
    $$DevisTableUpdateCompanionBuilder,
    (Devi, $$DevisTableReferences),
    Devi,
    PrefetchHooks Function({bool reparationId})>;
typedef $$AuditLogsTableCreateCompanionBuilder = AuditLogsCompanion Function({
  Value<int> id,
  Value<int?> utilisateurId,
  required String action,
  required String entite,
  Value<int?> entiteId,
  Value<String?> details,
  Value<DateTime> createdAt,
});
typedef $$AuditLogsTableUpdateCompanionBuilder = AuditLogsCompanion Function({
  Value<int> id,
  Value<int?> utilisateurId,
  Value<String> action,
  Value<String> entite,
  Value<int?> entiteId,
  Value<String?> details,
  Value<DateTime> createdAt,
});

final class $$AuditLogsTableReferences
    extends BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog> {
  $$AuditLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UtilisateursTable _utilisateurIdTable(_$AppDatabase db) =>
      db.utilisateurs.createAlias(
          $_aliasNameGenerator(db.auditLogs.utilisateurId, db.utilisateurs.id));

  $$UtilisateursTableProcessedTableManager? get utilisateurId {
    final $_column = $_itemColumn<int>('utilisateur_id');
    if ($_column == null) return null;
    final manager = $$UtilisateursTableTableManager($_db, $_db.utilisateurs)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_utilisateurIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AuditLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get action => $composableBuilder(
      column: $table.action, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entite => $composableBuilder(
      column: $table.entite, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get entiteId => $composableBuilder(
      column: $table.entiteId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get details => $composableBuilder(
      column: $table.details, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$UtilisateursTableFilterComposer get utilisateurId {
    final $$UtilisateursTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.utilisateurId,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableFilterComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AuditLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get action => $composableBuilder(
      column: $table.action, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entite => $composableBuilder(
      column: $table.entite, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get entiteId => $composableBuilder(
      column: $table.entiteId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get details => $composableBuilder(
      column: $table.details, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$UtilisateursTableOrderingComposer get utilisateurId {
    final $$UtilisateursTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.utilisateurId,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableOrderingComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AuditLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get entite =>
      $composableBuilder(column: $table.entite, builder: (column) => column);

  GeneratedColumn<int> get entiteId =>
      $composableBuilder(column: $table.entiteId, builder: (column) => column);

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$UtilisateursTableAnnotationComposer get utilisateurId {
    final $$UtilisateursTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.utilisateurId,
        referencedTable: $db.utilisateurs,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UtilisateursTableAnnotationComposer(
              $db: $db,
              $table: $db.utilisateurs,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AuditLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AuditLogsTable,
    AuditLog,
    $$AuditLogsTableFilterComposer,
    $$AuditLogsTableOrderingComposer,
    $$AuditLogsTableAnnotationComposer,
    $$AuditLogsTableCreateCompanionBuilder,
    $$AuditLogsTableUpdateCompanionBuilder,
    (AuditLog, $$AuditLogsTableReferences),
    AuditLog,
    PrefetchHooks Function({bool utilisateurId})> {
  $$AuditLogsTableTableManager(_$AppDatabase db, $AuditLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> utilisateurId = const Value.absent(),
            Value<String> action = const Value.absent(),
            Value<String> entite = const Value.absent(),
            Value<int?> entiteId = const Value.absent(),
            Value<String?> details = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              AuditLogsCompanion(
            id: id,
            utilisateurId: utilisateurId,
            action: action,
            entite: entite,
            entiteId: entiteId,
            details: details,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int?> utilisateurId = const Value.absent(),
            required String action,
            required String entite,
            Value<int?> entiteId = const Value.absent(),
            Value<String?> details = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              AuditLogsCompanion.insert(
            id: id,
            utilisateurId: utilisateurId,
            action: action,
            entite: entite,
            entiteId: entiteId,
            details: details,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AuditLogsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({utilisateurId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (utilisateurId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.utilisateurId,
                    referencedTable:
                        $$AuditLogsTableReferences._utilisateurIdTable(db),
                    referencedColumn:
                        $$AuditLogsTableReferences._utilisateurIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$AuditLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AuditLogsTable,
    AuditLog,
    $$AuditLogsTableFilterComposer,
    $$AuditLogsTableOrderingComposer,
    $$AuditLogsTableAnnotationComposer,
    $$AuditLogsTableCreateCompanionBuilder,
    $$AuditLogsTableUpdateCompanionBuilder,
    (AuditLog, $$AuditLogsTableReferences),
    AuditLog,
    PrefetchHooks Function({bool utilisateurId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ClientsTableTableManager get clients =>
      $$ClientsTableTableManager(_db, _db.clients);
  $$DecodeursTableTableManager get decodeurs =>
      $$DecodeursTableTableManager(_db, _db.decodeurs);
  $$FormulesTableTableManager get formules =>
      $$FormulesTableTableManager(_db, _db.formules);
  $$UtilisateursTableTableManager get utilisateurs =>
      $$UtilisateursTableTableManager(_db, _db.utilisateurs);
  $$VentesTableTableManager get ventes =>
      $$VentesTableTableManager(_db, _db.ventes);
  $$AbonnementsTableTableManager get abonnements =>
      $$AbonnementsTableTableManager(_db, _db.abonnements);
  $$PaiementsTableTableManager get paiements =>
      $$PaiementsTableTableManager(_db, _db.paiements);
  $$InstallationsTableTableManager get installations =>
      $$InstallationsTableTableManager(_db, _db.installations);
  $$TicketsDepannageTableTableManager get ticketsDepannage =>
      $$TicketsDepannageTableTableManager(_db, _db.ticketsDepannage);
  $$ReparationsTableTableManager get reparations =>
      $$ReparationsTableTableManager(_db, _db.reparations);
  $$DevisTableTableManager get devis =>
      $$DevisTableTableManager(_db, _db.devis);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
}
