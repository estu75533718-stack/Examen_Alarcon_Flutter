import 'package:flutter/material.dart';

import '../models/random_user.dart';
import '../services/random_user_service.dart';
import '../widgets/random_user_tile.dart';

class RandomUserListScreen extends StatefulWidget {

  const RandomUserListScreen({super.key});

  @override
  State<RandomUserListScreen> createState() =>
      _RandomUserListScreenState();
}

class _RandomUserListScreenState
    extends State<RandomUserListScreen> {

  late Future<List<RandomUser>> futureUsers;

  @override
  void initState() {
    super.initState();
    futureUsers = RandomUserService().getUsers();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Random Users"),
        centerTitle: true,
      ),

      body: FutureBuilder<List<RandomUser>>(

        future: futureUsers,

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );

          }

          if (snapshot.hasError) {

            return Center(
              child: Text(snapshot.error.toString()),
            );

          }

          final users = snapshot.data!;

          return ListView.builder(

            itemCount: users.length,

            itemBuilder: (context, index) {

              return RandomUserTile(
                user: users[index],
              );

            },

          );

        },

      ),
    );
  }
}