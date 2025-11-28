class Restaurant {
  final String nombre;
  final String tipoCocina;
  final String direccion;
  final String horario;
  final String descripcion;
  final String imagen;
  final double calificacion;

  Restaurant({
    required this.nombre,
    required this.tipoCocina,
    required this.direccion,
    required this.horario,
    required this.descripcion,
    required this.imagen,
    required this.calificacion,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      nombre: json['nombre'] as String,
      tipoCocina: json['tipo_cocina'] as String,
      direccion: json['direccion'] as String,
      horario: json['horario'] as String,
      descripcion: json['descripcion'] as String,
      imagen: json['imagen'] as String,
      calificacion: (json['calificacion'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'tipo_cocina': tipoCocina,
      'direccion': direccion,
      'horario': horario,
      'descripcion': descripcion,
      'imagen': imagen,
      'calificacion': calificacion,
    };
  }
}

