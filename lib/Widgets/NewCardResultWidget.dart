import 'dart:io';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class NewCardResultWidget extends StatelessWidget {
  final File? imageFile;
  final ImageProvider? defaultImage;
  final String nom;
  final String prenoms;
  final String categorie;
  final String poste;
  final int nb;
  final String? firebaseId;

  const NewCardResultWidget({
    Key? key,
    this.imageFile,
    this.defaultImage,
    required this.nom,
    required this.prenoms,
    required this.categorie,
    required this.poste,
    required this.nb,
    this.firebaseId,
  }) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300 ,
      width: 420,
      child: Stack(
        children: [
          Container(decoration: BoxDecoration(border: Border.all(width: 4, color: Color(0xFFFF014b39))),
            child: Image.asset("Assets/bg.png", fit: BoxFit.cover,width: 450,alignment: AlignmentGeometry.xy(0, 0.38),),),
          Positioned(child: Image.asset("Assets/logo.png", fit: BoxFit.cover, height: 72,), top: 10, left: 8,),
          Positioned(child: Image.asset("Assets/feca.png", fit: BoxFit.cover, height: 65,), top: 10, right: 15,),
          Positioned(child: Text("COMPANY CATEGORY\n_________\nCOMPANY NAME",
            style: TextStyle(color: Colors.white, fontSize: 13,decoration: TextDecoration.none, height: 1, fontWeight: FontWeight.bold),textAlign: TextAlign.center,), top: 30, right: 10, left: 20,),
          Positioned(child: Container(padding: EdgeInsets.only(top: 10),height: 40,width: 100,child: Text("CARTE DE MEMBRE N°$nb",style: TextStyle(fontSize: 18, decoration: TextDecoration.none, color: Colors.white),textAlign: TextAlign.center,),
            decoration: BoxDecoration(color: Color(0xFFFF014b39), borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))),),bottom: 0,left: 90,right: 90,),
          Positioned(child: Container(height: 50, width: 200,decoration: BoxDecoration(color: Colors.white54, borderRadius: BorderRadius.circular(22)),),top: 98,left: 170,),
          Positioned(child: Container(height: 120, width: 160, child: imageFile != null ? Image.file(imageFile!, fit: BoxFit.contain,) : Image(image: defaultImage ?? const AssetImage('Assets/avatar.png'), fit: BoxFit.contain,),
            decoration: BoxDecoration(color: Color(0xFFFF014b39), border: Border.all(width: 4, color: Color(0xFFFF014b39)),borderRadius: BorderRadius.circular(15)),),top: 85, left: 45,),
          Positioned(child: Text("Saison XXXX-XXXX",
            style: TextStyle(color: Colors.white, fontSize: 11,decoration: TextDecoration.none, height: 1, fontWeight: FontWeight.bold),textAlign: TextAlign.center,), top: 82, right: 100,),
          Positioned(child: Text("$nom $prenoms\n\n $categorie",
            style: TextStyle(color: Colors.black, fontSize: 12,decoration: TextDecoration.none, height: 1, fontWeight: FontWeight.bold),textAlign: TextAlign.center,), top: 105, left: 190,right: 90,),
          Positioned(child: Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)), child: firebaseId != null ?
          QrImageView(
            data: firebaseId!,
            version: QrVersions.auto,
            size: 80.0,
          ):Card(),),bottom: 40, left: 10,)


        ],
      ),
      decoration: BoxDecoration(
          color: Colors.black54
      ),
    );
  }
}