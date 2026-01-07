import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class VotingConfirmationPage extends StatelessWidget {
  final String voterId;
  final String voterName;
  final String selectedParty;

  VotingConfirmationPage({required this.voterId, required this.voterName, required this.selectedParty});

  Future<void> _castVote(BuildContext context) async {
    await FirebaseFirestore.instance.collection('voters').doc(voterId).set({
      'id': voterId,
      'name': voterName,
      'votedParty': selectedParty,
      'hasVoted': true,
      'timestamp': FieldValue.serverTimestamp(),
    });

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Vote Cast Successfully!")));
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Confirm Vote")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Voter: $voterName", style: TextStyle(fontSize: 20)),
            Text("Voting for: $selectedParty", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue)),
            SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: EdgeInsets.symmetric(horizontal: 50, vertical: 20)),
              onPressed: () => _castVote(context),
              child: Text("VOTE NOW", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}