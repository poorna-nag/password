import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statemangement/features/auth/presentetion/bloc/loginState.dart';
import 'package:statemangement/features/auth/presentetion/bloc/loginbloc.dart';

class HomeScreen extends StatelessWidget {
  final String name;
  final int age;

  const HomeScreen({super.key, required this.name, required this.age});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: BlocBuilder<LoginBloc, LoginState>(
        builder: (context, state) {
          if (state is LoginLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is LoadinginitState) {
            return Center(child: Text("Please log in"));
          } else if (state is LoginSuccess) {
            return Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Text("Name: ${state.name}", style: TextStyle(fontSize: 18)),
                  SizedBox(height: 10),
                  Text("Age: ${state.age}", style: TextStyle(fontSize: 18)),
                ],
              ),
            );
          } else if (state is LoginSuccess) {
            return Center(
              child: Column(
                children: [Text(state.name), Text(state.age.toString())],
              ),
            );
          }
          return Center(child: Text("Unknown state"));
        },
      ),
    );
  }
}

// child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             children: [
//               Text("name: $name", style: TextStyle(fontSize: 18)),
//               SizedBox(height: 10),
//               Text("age: $age", style: TextStyle(fontSize: 18)),
//             ],
//           ),
//         ),
