import 'package:flutter/material.dart';
import '../models/restaurant.dart';

class FavoriteButtonWidget extends StatefulWidget {
  final Restaurant restaurant;

  const FavoriteButtonWidget({
    super.key,
    required this.restaurant,
  });

  @override
  State<FavoriteButtonWidget> createState() => _FavoriteButtonWidgetState();
}

class _FavoriteButtonWidgetState extends State<FavoriteButtonWidget> {
  bool _isFavorite = false;

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
    
    // Mostrar un mensaje de confirmación
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isFavorite
              ? '${widget.restaurant.nombre} agregado a favoritos'
              : '${widget.restaurant.nombre} eliminado de favoritos',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: _toggleFavorite,
      icon: Icon(
        _isFavorite ? Icons.favorite : Icons.favorite_border,
        color: _isFavorite ? Colors.red : Colors.grey,
        size: 28,
      ),
      tooltip: _isFavorite ? 'Quitar de favoritos' : 'Agregar a favoritos',
    );
  }
}

