import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/card_bloc.dart';
import '../bloc/card_event.dart';
import '../bloc/card_state.dart';

class SavedCardsPage extends StatelessWidget {
  const SavedCardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<CardBloc>().add(LoadSavedCardsEvent());

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Cards')),
      body: BlocBuilder<CardBloc, CardState>(
        builder: (context, state) {
          if (state is CardLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is CardLoaded && state.cards.isNotEmpty) {
            return ListView.builder(
              itemCount: state.cards.length,
              itemBuilder: (_, i) {
                final c = state.cards[i];
                return ListTile(
                  leading: c.imagePath != null
                      ? Image.file(
                          File(c.imagePath!),
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                        )
                      : const Icon(Icons.contact_page),
                  title: Text(c.name ?? 'Unknown'),
                  subtitle: Text('${c.email ?? ''}\n${c.phone ?? ''}'),
                );
              },
            );
          } else if (state is CardLoaded && state.cards.isEmpty) {
            return const Center(child: Text('No cards saved yet.'));
          }
          return const Center(child: Text('Loading saved cards...'));
        },
      ),
    );
  }
}
