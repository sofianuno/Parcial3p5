import 'package:flutter/material.dart';

class Detalles extends StatefulWidget {
  final String clave;
  final String nombre;
  final String correo;
  const Detalles({
    super.key,
    required this.clave,
    required this.nombre,
    required this.correo,
  });

  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<Detalles> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('DETALLES'),
        backgroundColor: const Color.fromARGB(255, 234, 104, 23),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Card(
            elevation: 10,
            shadowColor: const Color.fromARGB(255, 219, 165, 107),
            margin: EdgeInsets.all(10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 100,
                    height: 100,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage(
                        'data:image/png;base64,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',
                      ),
                    ),
                  ),
                  SizedBox(
                    child: Text(
                      '${widget.clave}',
                      style: TextStyle(fontSize: 15, color: Colors.deepOrange),
                      selectionColor: Color.fromARGB(255, 208, 100, 12),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                    child: Text(
                      '${widget.nombre}',
                      style: TextStyle(fontSize: 15, color: Colors.deepOrange),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                    child: Text(
                      '${widget.correo}',
                      style: TextStyle(fontSize: 15, color: Colors.deepOrange),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
