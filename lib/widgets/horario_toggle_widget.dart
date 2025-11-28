import 'package:flutter/material.dart';

class HorarioToggleWidget extends StatefulWidget {
  final String horario;

  const HorarioToggleWidget({
    super.key,
    required this.horario,
  });

  @override
  State<HorarioToggleWidget> createState() => _HorarioToggleWidgetState();
}

class _HorarioToggleWidgetState extends State<HorarioToggleWidget> {
  bool _isHorarioVisible = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Horario',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _isHorarioVisible = !_isHorarioVisible;
                });
              },
              icon: Icon(
                _isHorarioVisible ? Icons.visibility_off : Icons.visibility,
              ),
              label: Text(
                _isHorarioVisible ? 'Ocultar' : 'Mostrar',
              ),
            ),
          ],
        ),
        if (_isHorarioVisible) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              widget.horario,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ],
    );
  }
}

