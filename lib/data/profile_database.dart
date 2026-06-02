import 'package:sqflite/sqflite.dart';

class ProfileDatabase {
  ProfileDatabase._();

  static final ProfileDatabase instance = ProfileDatabase._();

  static const String _tableName = 'profile_data';
  Database? _database;

  Future<Database> get database async {
    final currentDatabase = _database;
    if (currentDatabase != null) return currentDatabase;

    final dbPath = await getDatabasesPath();
    final database = await openDatabase(
      '$dbPath/profile.db',
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
            key TEXT PRIMARY KEY,
            value TEXT NOT NULL
          )
        ''');
      },
    );
    _database = database;
    return database;
  }

  Future<Map<String, String>> loadProfile() async {
    final db = await database;
    final rows = await db.query(_tableName);

    final data = <String, String>{};
    for (final row in rows) {
      data[row['key'] as String] = row['value'] as String;
    }

    return {...defaultProfileData, ...data};
  }

  Future<void> saveProfileValues(Map<String, String> values) async {
    final db = await database;
    final batch = db.batch();

    for (final entry in values.entries) {
      batch.insert(_tableName, {
        'key': entry.key,
        'value': entry.value,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    await batch.commit(noResult: true);
  }
}

const defaultProfileData = <String, String>{
  'about_me':
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Lectus id commodo egestas metus interdum dolor.',
  'work_title': 'Manager',
  'work_company': 'Amazon Inc',
  'work_period': 'Jan 2015 - Feb 2022 - 5 Years',
  'education_title': 'Information Technology',
  'education_school': 'University of Oxford',
  'education_period': 'Sep 2010 - Aug 2013 - 5 Years',
  'skills': 'Leadership,Teamwork,Visioner,Target oriented,Consistent,+5 more',
  'languages': 'English,German,Spanish,Mandarin,Italy',
  'appreciation_title': 'Wireless Symposium (RWS)',
  'appreciation_role': 'Young Scientist',
  'appreciation_year': '2014',
  'resume_title': 'Jamet kudasi - CV - UI/UX Designer',
  'resume_meta': '867 Kb - 14 Feb 2022 at 11:30 am',
};
