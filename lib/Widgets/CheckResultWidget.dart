import 'package:flutter/material.dart';

class CheckResultWidget extends StatelessWidget {
  final String nom;
  final String prenoms;
  final String categorie;
  final String poste;
  final String status;
  final String photoUrl;

  const CheckResultWidget({
    Key? key,
    required this.nom,
    required this.prenoms,
    required this.categorie,
    required this.poste,
    required this.status,
    required this.photoUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Colors.purple, width: 2),
      ),
      title: const Text(
        "Résultat du scan",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (photoUrl.isNotEmpty)
            CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(photoUrl),
            )
          else
            const CircleAvatar(
              radius: 40,
              child: Icon(Icons.person, size: 40),
            ),
          const SizedBox(height: 12),
          Text("Nom : $nom", style: const TextStyle(fontSize: 16)),
          Text("Prénoms : $prenoms", style: const TextStyle(fontSize: 16)),
          Text("Catégorie : $categorie", style: const TextStyle(fontSize: 16)),
          SizedBox(height: 20,),
          //Text("Poste : $poste", style: const TextStyle(fontSize: 16)),
          Text("Status : $status",
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue)),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text("Fermer"),
        ),
      ],
    );
  }
}