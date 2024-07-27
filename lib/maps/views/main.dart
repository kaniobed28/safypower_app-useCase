import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:latlong2/latlong.dart';
import 'package:safypower_app/main-board/views/main.dart';
import 'package:safypower_app/reuseable/custom_elevated_button.dart';
import 'package:safypower_app/reuseable/custom_text_form_field.dart';
import 'package:safypower_app/reuseable/item_positioner.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            FlutterMap(
              options: const MapOptions(
                initialCenter: LatLng(48.8763, 2.3536),
                initialZoom: 18.0,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  // userAgentPackageName: 'com.example.app',
                ),
                const MarkerLayer(
                  markers: [
                    Marker(
                      width: 80.0,
                      height: 80.0,
                      point: LatLng(48.8763, 2.3536),
                      child: Icon(
                        Icons.location_on,
                        color: Colors.red,
                        size: 40.0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const ItemPositioner(
                sizeFromBottomFactor: 0.85,
                itemPositionerChild:
                    CustomTextFormField(hintText: "Recherche un lieu",prefixIcon: Icon(Icons.search),)),
            Positioned(
              bottom: 10,
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomElevatedButton(
                        elevatedButtonChild: Text(
                          "Voir la liste",
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        onPressed: () {}),
                    const SizedBox(
                      width: 60,
                      height: 80,
                      child: Stack(children: [
                        Positioned(
                          bottom: 20,
                          child: CustomElevatedButton2(
                            buttonChild: Icon(Icons.apps_rounded),
                          ),
                        ),
                      ]),
                    ),
                    CustomElevatedButton(
                        buttonColor: const Color(0xFF132FBA),
                        elevatedButtonChild: Row(
                          children: [
                            const Icon(
                              FontAwesomeIcons.upRightFromSquare,
                              color: Colors.white,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text(
                              "Itinéraire",
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ],
                        ),
                        onPressed: () {}),
                  ],
                ),
              ),
            ),
            const ItemPositioner(
                sizeFromBottomFactor: 0.15, itemPositionerChild: MonoPrixCard())
          ],
        ),
      ),
    );
  }
}

class MonoPrixCard extends StatelessWidget {
  const MonoPrixCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 10,
      borderRadius: BorderRadius.circular(15),
      color: Colors.grey.shade200,
      child: const SizedBox(
        height: 150,
        child: Row(
          children: [
            Flexible(
                child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ClipOval(
                    child: Material(
                      elevation: 10,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: Color.fromARGB(255, 255, 255, 255),
                        foregroundImage: AssetImage("assets/images/dl1.png"),
                      ),
                    ),
                  ),
                  Text(
                    "Monoprix",
                    style: TextStyle(color: Color(0xFF687890)),
                  )
                ],
              ),
            )),
            Flexible(
                // child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.flash_on,
                        color: Colors.white,
                      ),
                      Text(
                        "x3",
                        style: TextStyle(color: Color(0xFF687890)),
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "11 Rue de Molinel",
                            style: TextStyle(
                                color: Color(
                                  0xFF687890,
                                ),
                                fontSize: 14,fontStyle: FontStyle.italic),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "10eme arr.",
                            style:
                                TextStyle(color: Color(0xFF687890), fontSize: 14,fontStyle: FontStyle.italic),
                                textAlign: TextAlign.left,
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Fermé",
                            style:
                                TextStyle(color: Color(0xFFC91616), fontSize: 14,),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            
            ),
          ],
        ),
      ),
    );
  }
}
