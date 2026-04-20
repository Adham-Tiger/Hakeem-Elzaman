import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/character_cubit.dart';
import '../cubit/character_state.dart';
import '../widgets/character_card.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hakeem Elzaman'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Enter an Arabic Historical Character',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    context.read<CharacterCubit>().fetchCharacter(_controller.text.trim());
                  },
                ),
              ),
              onSubmitted: (value) {
                context.read<CharacterCubit>().fetchCharacter(value.trim());
              },
            ),
            const SizedBox(height: 20),
            Expanded(
              child: BlocBuilder<CharacterCubit, CharacterState>(
                builder: (context, state) {
                   if (state is CharacterInitial) {
                     return const Center(
                       child: Text('Search for a character to see their history.'),
                     );
                   } else if (state is CharacterLoading) {
                     return const Center(child: CircularProgressIndicator());
                   } else if (state is CharacterLoaded) {
                     return SingleChildScrollView(
                       child: CharacterCard(character: state.character),
                     );
                   } else if (state is CharacterError) {
                     return Center(
                       child: Text(
                         'Error: ${state.message}',
                         style: const TextStyle(color: Colors.red),
                         textAlign: TextAlign.center,
                       ),
                     );
                   }
                   return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
