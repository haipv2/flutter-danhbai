class AppModel {
   int id;
   int nextRound;
   String users;
   String user1;
   String user2;
   String user3;
   String user4;
   String settings;
    String date;
    String sum;

   AppModel(
      this.id,
      this.nextRound,
      this.users,
      this.user1,
      this.user2,
      this.user3,
      this.user4,
      this.settings,
      this.date,
      this.sum,
       ); // Convert a Dog into a Map. The keys must correspond to the names of the
  // columns in the database.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nextRound': nextRound,
      'users': users,
      'user1': user1,
      'user2': user2,
      'user3': user3,
      'user4': user4,
      'settings': settings,
      'date': date,
      'sum': sum,
    };
  }

  // Implement toString to make it easier to see information about
  // each dog when using the print statement.
  @override
  String toString() {
    return 'App Id: $id';
  }
}
