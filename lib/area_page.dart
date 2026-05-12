import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'volume_page.dart';
import 'counter.dart';

class AreaPage extends StatefulWidget{
  const AreaPage({super.key});

  @override
  State<AreaPage> createState() => _AreaPageState();
}

class _AreaPageState extends State<AreaPage>{
  String? choose;
  final _sideController = TextEditingController();
  final _heightController = TextEditingController();
  final _baseController = TextEditingController();
  final _radiusController = TextEditingController();
  double? area;

  void calculateArea(){
    setState(() {
      if(choose == "Square"){
        final side = double.tryParse(_sideController.text) ?? 0;
        area = side * side;
      }else if(choose == "Triangle"){
        final base = double.tryParse(_baseController.text) ?? 0;
        final height = double.tryParse(_heightController.text) ?? 0;
        area = base * height * 0.5;
      }else if(choose == "Circle"){
        final radius = double.tryParse(_radiusController.text) ?? 0;
        area = radius * radius * 3.14;
      }
    });
  }

  @override
  void dispose(){
    _sideController.dispose();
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
        title: Text("AREA CALCULATOR",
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
                    choose = "Square";
                    area = null;
                  }),
                  child: Text("SQUARE",
                  style: GoogleFonts.alegreya(
                    textStyle: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ),
                ),
                const SizedBox(width: 4),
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
                    choose = "Triangle";
                    area = null;
                  }),
                  child: Text("TRIANGLE",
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
                    choose = "Circle";
                    area = null;
                  }),
                  child: Text("CIRCULAR",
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

            if(choose == "Square") ...[
              TextField(
                controller: _sideController,
                decoration: const InputDecoration(
                  labelText: "side",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ]else if(choose == "Triangle") ...[
              TextField(
                controller: _baseController,
                decoration: const InputDecoration(
                  labelText: "base",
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
            ]else if(choose == "Circle") ...[
              TextField(
                controller: _radiusController,
                decoration: const InputDecoration(
                  labelText: "radius",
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
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12,),

              if(area != null)
                Text("Area: $area",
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
                        MaterialPageRoute(builder: (context) => VolumePage()),
                      );
                    },
                    label:  Text("VOLUME",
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