import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../Widgets/BoutonWidget.dart';
import '../Widgets/NewCardResultWidget.dart';

class NewCardPage extends StatefulWidget {
  const NewCardPage({Key? key}) : super(key: key);

  @override
  State<NewCardPage> createState() => _NewCardPageState();
}

class _NewCardPageState extends State<NewCardPage> {
  final _formKey = GlobalKey<FormState>();

  File? _imageFile;
  final _nomController = TextEditingController();
  final _prenomsController = TextEditingController();
  final _categorieController = TextEditingController();
  //final _posteController = TextEditingController();

  String? _supabaseId;
  String? _photoUrl;
  int nbCarte = 0;

  // ✅ clé pour capturer le widget
  final GlobalKey _cardKey = GlobalKey();

  Future<void> _pickImage() async {
    final pickedFile =
    await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  Future<String?> _uploadImageToStorage(String docId) async {
    if (_imageFile == null) return null;
    try {
      final bytes = await _imageFile!.readAsBytes();
      final fileName = "membres/$docId.jpg";

      // Upload vers Supabase Storage
      final response = await Supabase.instance.client.storage
          .from('membres')
          .uploadBinary(fileName, bytes);

      if (response.isEmpty) {
        throw Exception("Erreur upload image");
      }

      final publicUrl = Supabase.instance.client.storage
          .from('membres')
          .getPublicUrl(fileName);

      return publicUrl;
    } catch (e) {
      debugPrint("Erreur upload image: $e");
      return null;
    }
  }

  Future<void> _saveAndShareCard() async {
    try {
      // ✅ capture via RenderRepaintBoundary
      RenderRepaintBoundary boundary =
      _cardKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData =
      await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      final directory = await getApplicationDocumentsDirectory();
      final imagePath = File('${directory.path}/carte_membre.png');
      await imagePath.writeAsBytes(pngBytes);


      // ✅ Charger une image depuis les assets
      ByteData assetData = await rootBundle.load('Assets/verso.png');
      Uint8List assetBytes = assetData.buffer.asUint8List();
      final assetImagePath = File('${directory.path}/verso.png');
      await assetImagePath.writeAsBytes(assetBytes);




      final result = await ImageGallerySaverPlus.saveFile(imagePath.path);
      final result3 = await ImageGallerySaverPlus.saveFile(assetImagePath.path);

      debugPrint("Images sauvegardées: $result $result3");

      await Share.shareFiles([imagePath.path, assetImagePath.path],
          text: "Voici ta carte de membre COMPANY_NAME");
    } catch (e) {
      debugPrint("Erreur capture: $e");
    }
  }

  Future<int> getMembersCount() async {
    final response = await Supabase.instance.client
        .rpc('get_members_count'); // appelle une fonction SQL
    return response as int;
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      // ✅ insertion dans Supabase
      final response = await Supabase.instance.client
          .from('membres')
          .insert({
        'nom': _nomController.text,
        'prenoms': _prenomsController.text,
        'categorie': _categorieController.text,
        'poste': 'RAS',
        'status': 'Membre',
        'created_at': DateTime.now().toIso8601String(),
      })
          .select()
          .single();

      final docId = response['id'].toString();

      String? photoUrl = await _uploadImageToStorage(docId);

      if (photoUrl != null) {
        await Supabase.instance.client
            .from('membres')
            .update({'photo_url': photoUrl})
            .eq('id', docId);
      }

      setState(() {
        _supabaseId = docId;
        _photoUrl = photoUrl;
      });


      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Carte enregistrée"),
          content: Text("La carte a été sauvegardée et l'ID est : $_supabaseId"),
          actions: [
            TextButton(
              onPressed: () async {
                await _saveAndShareCard();
                Navigator.of(context).pop();
              },
              child: const Text("OK"),
            ),
          ],
        ),
      );


    }
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final count = await getMembersCount();
      setState(() {
        nbCarte = count;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nouvelle Carte de Membre"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage:_imageFile != null ? FileImage(_imageFile!) : null,
                  child: _imageFile == null
                      ? const Icon(Icons.camera_alt, size: 40,)
                      : null,
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: "Nom",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                value == null || value.isEmpty ? "Entrez le nom" : null,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _prenomsController,
                decoration: const InputDecoration(
                  labelText: "Prénoms",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                value == null || value.isEmpty ? "Entrez les prénoms" : null,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _categorieController,
                decoration: const InputDecoration(
                  labelText: "Catégorie",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                value == null || value.isEmpty ? "Entrez la catégorie" : null,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 40),
              ButtonWidget(
                text: "Créer la carte",
                color: Colors.black54,
                onPressed: () {
                  _submitForm(); // ✅ appel correct
                },
              ),
              const SizedBox(height: 50),
              if (_nomController.text.isNotEmpty ||
                  _prenomsController.text.isNotEmpty ||
                  _categorieController.text.isNotEmpty ||
                  _imageFile != null)
                RepaintBoundary(
                  key: _cardKey, // ✅ clé pour capture
                  child: NewCardResultWidget(
                    imageFile: _imageFile ,
                    defaultImage: const AssetImage('Assets/avatar.png'),
                    nom: _nomController.text,
                    prenoms: _prenomsController.text,
                    categorie: _categorieController.text,
                    poste: 'RAS',
                    nb: nbCarte+1,
                    firebaseId: _supabaseId, // renommé mais même usage
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}