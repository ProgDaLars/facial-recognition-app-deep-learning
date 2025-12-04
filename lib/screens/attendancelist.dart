import 'package:flutter/material.dart';
import 'package:rguthesis/utils.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// ignore: use_key_in_widget_constructors
class AttendaceRecords extends StatefulWidget {
  final List<Map<String, dynamic>> jsonDat;
  const AttendaceRecords({Key? key, required this.jsonDat}) : super(key: key);

  @override
  _AttendaceRecordsState createState() => _AttendaceRecordsState();
}

class _AttendaceRecordsState extends State<AttendaceRecords> {
  List<Map<String, dynamic>> _data = [];

  @override
  void initState() {
    _data = widget.jsonDat as List<Map<String, dynamic>>;

    // [
    //   {"Date": "2023-07-25", "Course": "CSC", "Gender": "Male"},
    //   {"Date": "2023-07-25", "Course": "CSC", "Gender": "Male"}
    // ];
    // fetchData().then((data) {
    // setState(() {
    //   _data = jsonDat;
    // });
    // }).catchError((error) {
    //   print('Error fetching data: $error');
    // });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 252, 250, 250),
        foregroundColor: ColorConst.lightBackground,
        elevation: 0.0,
        title: const Text('Examination Attendance List'),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: _buildColumns(),
            rows: _buildRows(),
          ),
        ),
      ),
    );
  }

  List<DataColumn> _buildColumns() {
    return _data.isNotEmpty
        ? _data[0].keys.map((key) => DataColumn(label: Text(key))).toList()
        : [];
  }

  List<DataRow> _buildRows() {
    return _data.map((row) {
      return DataRow(
        cells: row.entries
            .map((entry) => DataCell(Text(entry.value.toString())))
            .toList(),
      );
    }).toList();
  }
}

Future<List<Map<String, dynamic>>> fetchData() async {
  final response = await http.get(Uri.parse(
      'https://379o5q9k4d.execute-api.us-east-1.amazonaws.com/prod/fetchrecords'));
  if (response.statusCode == 200) {
    final List<dynamic> jsonData = json.decode(response.body);
    return jsonData.cast<Map<String, dynamic>>();
  } else {
    var jsonResponse = json.decode(response.body);
    return toastMessage(
        'Failed to fetch attendance list' + jsonResponse['message'], 'L');
  }
}
