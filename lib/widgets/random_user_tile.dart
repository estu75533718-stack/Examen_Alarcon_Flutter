import 'package:flutter/material.dart';

import '../models/random_user.dart';

class RandomUserTile extends StatelessWidget {

  final RandomUser user;

  const RandomUserTile({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {

    return Card(

      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),

      child: ListTile(

        leading: CircleAvatar(
          radius: 28,
          backgroundImage: NetworkImage(user.image),
        ),

        title: Text(
          "${user.firstName} ${user.lastName}",
        ),

        subtitle: Text(user.email),

        trailing: Text(user.country),

      ),
    );
  }
}