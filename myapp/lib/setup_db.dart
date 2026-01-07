import 'package:cloud_firestore/cloud_firestore.dart';

// Call this function once from your main.dart to seed the database
Future<void> seedDatabase() async {
  final db = FirebaseFirestore.instance;
  
  // Create a voter who has NOT voted
  await db.collection('voters').doc('VOTER1').set({
    'id': 'VOTER1',
    'name': 'Test User One',
    'hasVoted': false,
    'votedParty': '',
  });

  // Create a voter who HAS already voted
  await db.collection('voters').doc('VOTER2').set({
    'id': 'VOTER2',
    'name': 'Test User Two',
    'hasVoted': true,
    'votedParty': 'Party A',
  });
  
  print("Database Seeded!");
}