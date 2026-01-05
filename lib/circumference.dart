import 'package:flutter/material.dart';

class circumference extends StatefulWidget {
  const circumference({super.key});

  @override
  State<circumference> createState() => circumferenceState();
}

class circumferenceState extends State<circumference> {
  final InputDecoration _textFieldStyle = InputDecoration(
    fillColor: Colors.limeAccent,
    border: OutlineInputBorder(),
  );

  double _radius = 0;
  double _result = 0;
  final double _pi =
      3.14159265358979323846264338327950288419716939937510582097494459230781640628620899862803482534211706798214808651328238644709384;

  final TextEditingController _radiusCtrl = TextEditingController();

  void _circumference() {
    _radius = double.tryParse(_radiusCtrl.text) ?? 0;

    setState(() {
      _result = (_radius * _radius) * _pi;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("คำนวนเส้นรอบวงวงกลม"), centerTitle: true),
      body: Column(
        children: [
          SizedBox(height: 10),
          Text("$_radiusยกกำลัง2 X 3.141592"),
          Text(
            "เส้นรอบวงวงกลม = $_result",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.all(10),
            child: TextField(
              controller: _radiusCtrl,
              keyboardType: TextInputType.number,
              decoration: _textFieldStyle.copyWith(
                label: Text("ความยาวรัศมี"),
                hint: Text("กรอกความยาวรัศมี"),
              ),
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(onPressed: () => _circumference(), child: Text("กดคำนวน")),
        ],
      ),
    );
  }
}
