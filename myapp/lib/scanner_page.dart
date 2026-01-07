import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'party_list_page.dart';
// import 'dart:ui'; // This defines Size, PlatformDispatcher, etc.
// import 'package:flutter/material.dart';

class ScannerPage extends StatefulWidget {
  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  bool isScanning = true;

  void _verifyVoter(String qrData) async {
    setState(() => isScanning = false);
    
    // Assuming QR data format: "ID-123,Name-John Doe"
    final data = qrData.split(',');
    String voterId = data[0];
    String voterName = data[1];

    var doc = await FirebaseFirestore.instance.collection('voters').doc(voterId).get();

    if (doc.exists && doc['hasVoted'] == true) {
      _showAlreadyVotedDialog(doc['votedParty']);
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => PartyListPage(voterId: voterId, voterName: voterName)),
      );
    }
  }

  void _showAlreadyVotedDialog(String party) {
    showDialog(
      context: context,
      builder: (p) => AlertDialog(
        title: Text("Access Denied"),
        content: Text("You have already voted for: $party"),
        actions: [TextButton(onPressed: () => Navigator.pop(p), child: Text("OK"))],
      ),
    ).then((_) => setState(() => isScanning = true));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Scan Voter ID")),
      body: MobileScanner(
        onDetect: (capture) {
          if (isScanning) {
            final List<Barcode> barcodes = capture.barcodes;
            if (barcodes.isNotEmpty) _verifyVoter(barcodes.first.rawValue ?? "");
          }
        },
      ),
    );
  }
}