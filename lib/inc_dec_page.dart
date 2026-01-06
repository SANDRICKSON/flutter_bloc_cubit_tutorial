import 'package:bloc_tutorial/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class IncDecPage extends StatelessWidget {
  const IncDecPage({super.key});

  @override
  Widget build(BuildContext context) {

    final counterCubit = BlocProvider.of<CounterCubit>(context);
    return Scaffold(
      floatingActionButton: Column(
        mainAxisAlignment: .end,
        children: [
          FloatingActionButton(
            onPressed: () {
              counterCubit.increment();

            },
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
          Gap(20),


          FloatingActionButton(
            onPressed: () {
              counterCubit.decrease();
            },
            tooltip: 'Decrease',
            child: const Icon(Icons.minimize),
          ),
        ],
      ),

    );
  }
}
