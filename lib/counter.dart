import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'area_page.dart';
import 'volume_page.dart';

class CounterPage extends StatefulWidget{
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage>{
  int numCounter = 0;

  void increment(){
    setState(() {
      numCounter++;
    });
  } 

  void decrement(){
    setState(() {
      numCounter--;
    });
  }

  void reset(){
    setState(() {
      numCounter = 0;
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("COUNTER",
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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: decrement, icon: const Icon(Icons.remove),
                  iconSize: 40,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '$numCounter',
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  onPressed: increment,
                  icon: const Icon(Icons.add),
                  color: Colors.black,
                  iconSize: 40,
                ),
              ],
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom( 
                backgroundColor: Colors.blue,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                shape: RoundedRectangleBorder( 
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onPressed: reset,
              child: Text("Reset",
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