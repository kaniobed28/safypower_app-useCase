import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:safypower_app/reuseable/company_logo.dart';
import 'package:safypower_app/reuseable/custom_elevated_button.dart';
import 'package:safypower_app/reuseable/item_positioner.dart';

class MainBoard extends StatelessWidget {
  const MainBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Stack(
              // mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[

                  ItemPositioner(sizeFromBottomFactor: 0.65, itemPositionerChild: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [

                      
                      const CompanyLogo(),
                      Text(
                          'SAFYPOWER',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                    ],
                  ),
                ),),
                
                
              
                // Flashez le QR code button from here
                 ItemPositioner(
                  sizeFromBottomFactor: 0.5,
                  itemPositionerChild: CustomElevatedButton(
                      elevatedButtonChild: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.qr_code_scanner),
                          Text('Flashez le QR code'),
                        ],
                      ),
                      onPressed: () {}),
                ),
                // Comment ça marche? button here
                ItemPositioner(sizeFromBottomFactor: 0.3, itemPositionerChild: CustomElevatedButton(
                              elevatedButtonChild:
                                  const Text("Comment ça marche?"),
                              onPressed: () {})),
                // Comment ça marche? button here
                // Positioned(
                //   bottom: MediaQuery.of(context).size.height * 0.3,
                //   child: SizedBox(
                //     width: MediaQuery.of(context).size.width,
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       children: [
                //         SizedBox(
                //           width: MediaQuery.of(context).size.width * 0.9,
                //           child: CustomElevatedButton(
                //               elevatedButtonChild:
                //                   const Text("Comment ça marche?"),
                //               onPressed: () {}),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),

                // Bottom navbar from here
                Positioned(
                  bottom: 10,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomElevatedButton(
                            elevatedButtonChild: const Icon(
                              Icons.house_outlined,
                              color: Colors.white,
                            ),
                            onPressed: () {}),
                        const SizedBox(
                          width: 60,
                          height: 80,
                          child: Stack(children: [
                            Positioned(
                              bottom: 20,
                              child: CustomElevatedButton2(
                                buttonChild: Icon(Icons.maps_home_work_sharp),
                              ),
                            ),
                          ]),
                        ),
                        CustomElevatedButton(
                            elevatedButtonChild: const Icon(
                              Icons.menu,
                              color: Colors.white,
                            ),
                            onPressed: () {}),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // ),
      ),
    );
  }
}



class CustomElevatedButton2 extends StatelessWidget {
  final dynamic buttonChild;
  const CustomElevatedButton2({
    super.key,
    this.buttonChild,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100, // Background color of the container
        shape: BoxShape.circle, // Makes the container circular
      ),
      padding: const EdgeInsets.all(10.0),
      width: 60.0,
      height: 60.0,
      // color: Color.fromARGB(255, 192, 96, 96),
      child: SizedBox(
        width: 50.0,
        height: 50.0,
        child: Material(
          elevation: 10,
          shape: const CircleBorder(
              eccentricity: 0,
              side: BorderSide(color: Colors.transparent, width: 1.0)),
          child: Center(child: buttonChild),
        ),
      ),
      // ),
    );
  }
}
