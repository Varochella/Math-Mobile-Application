import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'area_page.dart';
import 'counter.dart';


class VolumePage extends StatefulWidget{
  const VolumePage({super.key});

  @override
  State<VolumePage> createState() => _VolumePageState();
}

class _VolumePageState extends State<VolumePage>{
  String? choose;
  final _lengthController = TextEditingController();
  final _widthController = TextEditingController();
  final _heightController = TextEditingController();
  final _baseController = TextEditingController();
  final _radiusController = TextEditingController();
  double? volume;

  void calculateArea(){
    setState(() {
      if(choose == "Cuboids"){
        final length = double.tryParse(_lengthController.text) ?? 0;
        final width = double.tryParse(_widthController.text) ?? 0;
        final height = double.tryParse(_heightController.text) ?? 0;
        volume = length * width * height;
      }else if(choose == "Pyramid"){
        final baseArea = double.tryParse(_baseController.text) ?? 0;
        final height = double.tryParse(_heightController.text) ?? 0;
        volume = (1/3) * baseArea * height;
      }else if(choose == "Cylinder"){
        final radius = double.tryParse(_radiusController.text) ?? 0;
        final height = double.tryParse(_heightController.text) ?? 0;
        volume = radius * radius * height * 3.14;
      }
    });
  }

  @override
  void dispose(){
    _lengthController.dispose();
    _widthController.dispose();
    _baseController.dispose();
    _heightController.dispose();
    _radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("VOLUME CALCULATOR",
          style: GoogleFonts.merriweather(
            textStyle: const TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Choose Shape",
            style: GoogleFonts.alegreya(
              textStyle: TextStyle(
                fontSize: 25, 
                fontWeight: FontWeight.bold
              ),
            ),
            ),
            const SizedBox(height: 15,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom( 
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    shape: RoundedRectangleBorder( 
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: () => setState((){
                    choose = "Cuboids";
                    volume = null;
                    _lengthController.clear();
                    _widthController.clear();
                    _heightController.clear();
                  }),
                  child: Text("CUBOIDS",
                  style: GoogleFonts.alegreya(
                    textStyle: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  ),
                ),
                const SizedBox(width: 4,),
                ElevatedButton(
                  style: ElevatedButton.styleFrom( 
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    shape: RoundedRectangleBorder( 
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: () => setState((){
                    choose = "Pyramid";
                    volume = null;
                    _baseController.clear();
                    _heightController.clear();
                  }),
                  child: Text("PYRAMID",
                  style: GoogleFonts.alegreya(
                    textStyle: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  ),
                ),
                const SizedBox(width: 4,),
                ElevatedButton(
                  style: ElevatedButton.styleFrom( 
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    shape: RoundedRectangleBorder( 
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: () => setState((){
                    choose = "Cylinder";
                    volume = null;
                    _radiusController.clear();
                    _heightController.clear();
                  }),
                  child: Text("CYLINDER",
                  style: GoogleFonts.alegreya(
                    textStyle: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15,),

            if(choose == "Cuboids") ...[
              TextField(
                controller: _lengthController,
                decoration: const InputDecoration(
                  labelText: "length",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12,),
              TextField(
                controller: _widthController,
                decoration: const InputDecoration(
                  labelText: "width",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12,),
              TextField(
                controller: _heightController,
                decoration: const InputDecoration(
                  labelText: "height",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ]else if(choose == "Pyramid") ...[
              TextField(
                controller: _baseController,
                decoration: const InputDecoration(
                  labelText: "baseArea",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12,),
              TextField(
                controller: _heightController,
                decoration: const InputDecoration(
                  labelText: "height",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ]else if(choose == "Cylinder") ...[
              TextField(
                controller: _radiusController,
                decoration: const InputDecoration(
                  labelText: "radius",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12,),
              TextField(
                controller: _heightController,
                decoration: const InputDecoration(
                  labelText: "height",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ],

            const SizedBox(height: 12,),

            ElevatedButton(
              style: ElevatedButton.styleFrom( 
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                    shape: RoundedRectangleBorder( 
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
              onPressed: calculateArea, 
              child: Text("Calculate",
                style: GoogleFonts.alegreya(
                  textStyle: TextStyle(
                  fontSize: 15,
                  color: Colors.white,
                  fontWeight: FontWeight.bold
                  ),
                ),
              ),
              ),
              const SizedBox(height: 24,),

              if(volume != null)
                Text("Volume: $volume",
                  style: 
                  const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
                ),
            ],
          ),
        ),
        bottomNavigationBar: LayoutBuilder(
        builder: (context, constraint){
          bool isWidenScreen = constraint.maxWidth > 600;
          return Container(
            color: Colors.blue,
            padding: const EdgeInsets.all(8),
            height: 75,
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      minimumSize: const Size(double.infinity, 75),
                      padding: EdgeInsets.symmetric(vertical: 16, horizontal: isWidenScreen? 12 : 8),
                    ),
                    onPressed: (){
                      Navigator.pushReplacement(
                        context, 
                        MaterialPageRoute(builder: (context) => AreaPage()),
                      );
                    },
                    label:  Text("AREA",
                    style: GoogleFonts.alegreya(
                      textStyle: TextStyle(
                        fontSize: 20,
                        color: Colors.black
                      ),
                    ),
                    ),
                  ),
                ),
                const SizedBox(width: 8,),

                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      minimumSize: const Size(double.infinity, 75),
                      padding: EdgeInsets.symmetric(vertical: 16, horizontal: isWidenScreen? 12 : 8),
                    ),
                    onPressed: (){
                      Navigator.pushReplacement(
                        context, 
                        MaterialPageRoute(builder: (context) => CounterPage()),
                      );
                    },
                    label:  Text("COUNTER",
                    style: GoogleFonts.alegreya(
                      textStyle: TextStyle(
                        fontSize: 20,
                        color: Colors.black
                      ),
                    ),
                    ),
                  ),
                ),
                const SizedBox(width: 8,),
              ],
            ),
          );
        }
      ),
    );
  }
}