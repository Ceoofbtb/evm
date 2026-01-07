class Voter {
  final String id;
  final String name;
  final String votedParty;
  final bool hasVoted;

  Voter({required this.id, required this.name, this.votedParty = '', this.hasVoted = false});

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'votedParty': votedParty, 'hasVoted': hasVoted};
  }
}