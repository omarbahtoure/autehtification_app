import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class MaPageGraphique extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double progressionActuelle =
        100.0; // Simulation à 75% (devrait être orange)

    return Scaffold(
      appBar: AppBar(title: const Text("Tableau de Bord")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Text("Avancement du projet", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 20),

            // La barre de progression avec vos couleurs
            maBarreProgression(progressionActuelle),

            const SizedBox(height: 40),
            const Text(
              "Répartition des activités",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(
                      color: Colors.blue,
                      value: 60,
                      // Pourcentage de l'activité A
                      title: 'A (60%)',
                      radius: 50,
                      titleStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    PieChartSectionData(
                      color: Colors.purple,
                      value: 40,
                      // Pourcentage de l'activité B
                      title: 'B (40%)',
                      radius: 50,
                      titleStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 200,
              child: PieChart(PieChartData(sections: sections)),
            ),
            const SizedBox(height: 40),
            const Text(
              "Évolution hebdomadaire",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 250, child: graphEvolution()),
          ],
        ),
      ),
    );
  }

  // Exemple de données pour le camembert
  List<PieChartSectionData> sections = [
    PieChartSectionData(value: 40, color: Colors.blue, title: 'Activité A'),
    PieChartSectionData(value: 30, color: Colors.purple, title: 'Activité B'),
    PieChartSectionData(value: 30, color: Colors.grey, title: 'Autre'),
  ];

  // À placer dans votre build :

  Widget graphEvolution() {
    return LineChart(
      LineChartData(
        gridData: FlGridData(show: false),
        titlesData: FlTitlesData(show: true),
        lineBarsData: [
          LineChartBarData(
            spots: [
              const FlSpot(1, 20), // Semaine 1, Valeur 20
              const FlSpot(2, 50), // Semaine 2, Valeur 50
              const FlSpot(3, 85), // Semaine 3, Valeur 85
            ],
            isCurved: true,
            color: Colors.blue,
            barWidth: 4,
          ),
        ],
      ),
    );
  }

  Color obtenirCouleurSelonNiveau(double pourcentage) {
    if (pourcentage < 70) {
      return Colors.red; // Vert pour < 70%
    } else if (pourcentage < 100) {
      return Colors.orange; // Orange pour 70% à 100%
    } else {
      return Colors.green; // Rouge pour > 100%
    }
  }

  Widget maBarreProgression(double progression) {
    // On récupère la couleur une seule fois pour l'utiliser partout
    Color couleurActuelle = obtenirCouleurSelonNiveau(progression);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Progression : ${progression.toStringAsFixed(0)}%",
          style: TextStyle(
            color: couleurActuelle,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 10),
        ClipRRect(
          // Pour arrondir les bords de la barre
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progression / 100,
            // Flutter veut une valeur entre 0.0 et 1.0
            minHeight: 12,
            backgroundColor: Colors.grey[200],
            // C'est ici qu'on applique la couleur dynamique
            valueColor: AlwaysStoppedAnimation<Color>(couleurActuelle),
          ),
        ),
      ],
    );
  }
}
