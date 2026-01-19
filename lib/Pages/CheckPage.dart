import 'package:flutter/material.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../Widgets/CheckResultWidget.dart';

class CheckPage extends StatefulWidget {
  const CheckPage({Key? key}) : super(key: key);

  @override
  State<CheckPage> createState() => _CheckPageState();
}

class _CheckPageState extends State<CheckPage> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  String? qrText;

  @override
  void reassemble() {
    super.reassemble();
    if (controller != null) {
      controller!.pauseCamera();
      controller!.resumeCamera();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scanner le QR Code"),
        centerTitle: true,
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            flex: 2,
            child: QRView(
              key: qrKey,
              onQRViewCreated: _onQRViewCreated,
              overlay: QrScannerOverlayShape(
                borderColor: Colors.blue,
                borderRadius: 10,
                borderLength: 30,
                borderWidth: 8,
                cutOutSize: 300,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: Text(
                qrText != null ? "°_°" : "Scannez le code QR",
                style: const TextStyle(fontSize: 18),
              ),
            ),
          )
        ],
      ),
    );
  }

  bool isValidUUID(String value) {
    final uuidRegex = RegExp(
      r'^[0-9a-fA-F]{8}-'
      r'[0-9a-fA-F]{4}-'
      r'[0-9a-fA-F]{4}-'
      r'[0-9a-fA-F]{4}-'
      r'[0-9a-fA-F]{12}$',
    );
    return uuidRegex.hasMatch(value);
  }


  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) async {

      controller.pauseCamera(); // éviter les scans multiples

      setState(() {
        qrText = scanData.code;
      });

      if (qrText != null && isValidUUID(qrText!)) {
        // 🔹 Vérification dans Supabase
        final response = await Supabase.instance.client
            .from('membres')
            .select()
            .eq('id', qrText!)
            .maybeSingle();

        if (response != null) {
          String nom = response['nom'] ?? "";
          String prenoms = response['prenoms'] ?? "";
          String categorie = response['categorie'] ?? "";
          String poste = response['poste'] ?? "";
          String status = response['status'] ?? "Inconnu";
          String photoUrl = response['photo_url'] ?? "";

          showDialog(
            context: context,
            builder: (context) => CheckResultWidget(
              nom: nom,
              prenoms: prenoms,
              categorie: categorie,
              poste: poste,
              status: status,
              photoUrl: photoUrl,
            ),
          );
        } else {
          showDialog(
            context: context,
            builder: (context) => const AlertDialog(
              title: Text("Résultat du scan"),
              content: Text("❌ Aucun membre trouvé pour cet ID"),
            ),
          );
        }
      } else {
        // ❌ QR code invalide (pas un UUID)
        showDialog(
          context: context,
          builder: (context) => const AlertDialog(
            title: Text("Erreur"),
            content: Text("Le code scanné n'est pas un UUID valide"),
          ),
        );
      }

      controller.resumeCamera();
    });
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}