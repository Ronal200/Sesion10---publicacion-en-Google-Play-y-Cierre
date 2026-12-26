import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wallet_unsaac/features/wallet/domain/entities/movement.dart';
import 'package:wallet_unsaac/features/wallet/presentation/blocs/movements/movements_bloc.dart';
import 'package:wallet_unsaac/features/wallet/presentation/blocs/movements/movements_state.dart';
import 'package:wallet_unsaac/features/wallet/presentation/widgets/movement_tile.dart';

/// Historial completo, del movimiento más reciente al más antiguo.
class MovementHistoryPage extends StatelessWidget {
  const MovementHistoryPage({super.key, required this.hideAmount});

  final bool hideAmount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todos los movimientos')),
      body: BlocBuilder<MovementsBloc, MovementsState>(
        builder: (context, state) {
          final List<Movement> movements = [
            ...?state.lastKnownReady?.summary.movements,
          ]..sort((a, b) => b.date.compareTo(a.date));

          if (movements.isEmpty) {
            return const Center(
              child: Text('Todavía no registraste movimientos.'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: movements.length,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: MovementTile(
                movement: movements[index],
                hideAmount: hideAmount,
              ),
            ),
          );
        },
      ),
    );
  }
}
