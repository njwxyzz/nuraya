import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/counter_bloc.dart';
import '../bloc/counter_event.dart';
import '../bloc/counter_state.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterBloc()..add(const CounterStarted()),
      child: const CounterView(),
    );
  }
}

class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nuraya'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () =>
                context.read<CounterBloc>().add(const CounterReset()),
            tooltip: 'Reset',
          ),
        ],
      ),
      body: SafeArea(
        child: BlocBuilder<CounterBloc, CounterState>(
          builder: (context, state) {
            return Column(
              children: [
                const SizedBox(height: 20),
                // Target selector
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [33, 99, 100].map((t) {
                    final bool isSelected = state.target == t;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: ChoiceChip(
                        label: Text('$t'),
                        selected: isSelected,
                        onSelected: (_) => context
                            .read<CounterBloc>()
                            .add(CounterTargetChanged(t)),
                      ),
                    );
                  }).toList(),
                ),
                const Spacer(),
                // Count display
                Text(
                  '${state.count}',
                  style: TextStyle(
                    fontSize: 90,
                    fontWeight: FontWeight.bold,
                    color: state.reachedTarget ? Colors.teal : Colors.black87,
                  ),
                ),
                Text(
                  'of ${state.target}',
                  style: const TextStyle(fontSize: 20, color: Colors.grey),
                ),
                if (state.reachedTarget)
                  const Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Text(
                      'Alhamdulillah 🌙',
                      style: TextStyle(fontSize: 18, color: Colors.teal),
                    ),
                  ),
                const Spacer(),
                // Tap button
                Padding(
                  padding: const EdgeInsets.only(bottom: 60),
                  child: GestureDetector(
                    onTap: () => context
                        .read<CounterBloc>()
                        .add(const CounterIncremented()),
                    child: Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.teal.withOpacity(0.1),
                        border: Border.all(color: Colors.teal, width: 3),
                      ),
                      child: const Center(
                        child: Icon(Icons.touch_app,
                            size: 60, color: Colors.teal),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}