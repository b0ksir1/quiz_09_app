import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  // Property
  late List<int> gugudan;
  late int selectedDan;

  List<String> _calculate(int dan) {
     return List.generate(9, (index) {
      int multiplier = index + 1;
      return '$dan x $multiplier = ${dan * multiplier}';
    });
}

  @override
  void initState() {
    super.initState();
    
    gugudan = List.generate(8, (index) => index + 2);
    selectedDan = gugudan[0];
    
  }


  @override
  Widget build(BuildContext context) {
    
    List<String> gugudanresult = _calculate(selectedDan);

    return Scaffold(
      appBar: AppBar(
        title: Text('$selectedDan단'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Picker View로 $selectedDan단 선택',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(
              width: 300,
              height: 250,
              child: CupertinoPicker(
                itemExtent: 50, 
                scrollController: FixedExtentScrollController(initialItem: 0),
                onSelectedItemChanged: (value) {
                  selectedDan = gugudan[value]; 
                  setState(() {}); 
                }, 
                children: gugudan.map((dan) => Center(
                    child: Text('$dan단')
                  )).toList(),
                ),
              ),
              
              Text(
                '선택된 단: $selectedDan',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
              ),
              
              SizedBox(
                height: 20
              ),

              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 50),
                  itemCount: gugudanresult.length, 
                  itemBuilder: (context, index) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Text(
                          gugudanresult[index],
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}