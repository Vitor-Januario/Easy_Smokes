import 'package:flutter/material.dart';
import 'smoke_selection_page.dart';

class MapPage extends StatelessWidget {
  final String mapName;

  const MapPage({super.key, required this.mapName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(mapName)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // BOTÃO TR
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.orange[800], // Cor de fundo (Laranja TR)
                foregroundColor: Colors.white, // Cor do texto
                minimumSize: const Size(150, 50), // Tamanho maior
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    8,
                  ), // Bordas menos arredondadas
                ),
                elevation: 5, // Sombra para dar profundidade
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        SmokeSelectionPage(mapName: mapName, side: "TR"),
                  ),
                );
              },
              child: const Text(
                "TR",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),

            const SizedBox(height: 20),

            // BOTÃO CT
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.blue[900], // Azul escuro característico dos CTs
                foregroundColor: Colors.white, // Cor do texto
                minimumSize: const Size(
                  150,
                  50,
                ), // Mesmo tamanho do botão TR para ficar simétrico
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    8,
                  ), // Bordas levemente quadradas (estilo militar)
                ),
                elevation: 5,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SmokeSelectionPage(
                      mapName: mapName,
                      side: "CT",
                    ), // Enviando o lado CT
                  ),
                );
              },
              child: const Text(
                "CT SIDE",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
