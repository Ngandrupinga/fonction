import 'dart:io';

// Fonction qui convertit un nombre arabe en nombre romain
String arabeRomain(int nombre) {
  if (nombre <= 0 || nombre > 3999) {
    return "Nombre invalide (1 - 3999 seulement)";
  }

  Map<int, String> valeurs = {
    1000: "M",
    900: "CM",
    500: "D",
    400: "CD",
    100: "C",
    90: "XC",
    50: "L",
    40: "XL",
    10: "X",
    9: "IX",
    5: "V",
    4: "IV",
    1: "I"
  };

  String resultat = "";

  valeurs.forEach((valeur, symbole) {
    while (nombre >= valeur) {
      resultat += symbole;
      nombre -= valeur;
    }
  });

  return resultat;
}

// Fonction qui convertit un nombre romain en nombre arabe
int romainArabe(String romain) {
  Map<String, int> valeurs = {
    "I": 1,
    "V": 5,
    "X": 10,
    "L": 50,
    "C": 100,
    "D": 500,
    "M": 1000
  };

  int total = 0;

  for (int i = 0; i < romain.length; i++) {
    int valeurActuelle = valeurs[romain[i]] ?? 0;
    int valeurSuivante = 0;

    if (i + 1 < romain.length) {
      valeurSuivante = valeurs[romain[i + 1]] ?? 0;
    }

    if (valeurActuelle < valeurSuivante) {
      total -= valeurActuelle;
    } else {
      total += valeurActuelle;
    }
  }

  return total;
}
void main() {
  // Test arabe → romain
  int nombre = 3000;
  print("Arabe : $nombre → Romain : ${arabeRomain(nombre)}");
  // Test romain → arabe
  String romain = "MMLCX";
  print("Romain : $romain → Arabe : ${romainArabe(romain)}");
}
