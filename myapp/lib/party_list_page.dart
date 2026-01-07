import 'package:flutter/material.dart';
import 'voting_conformation_page.dart';

class PartyListPage extends StatelessWidget {
  final String voterId;
  final String voterName;
  final List<String> parties = ["Party A", "Party B", "Party C", "Independent"];

  PartyListPage({required this.voterId, required this.voterName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Select a Party")),
      body: ListView.builder(
        itemCount: parties.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(parties[index]),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => VotingConfirmationPage(
                voterId: voterId, voterName: voterName, selectedParty: parties[index])),
            ),
          );
        },
      ),
    );
  }
}