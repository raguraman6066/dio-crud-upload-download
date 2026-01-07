import 'dart:io';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            TextButton(
              onPressed: () {
                fetchData();
              },
              child: Text("Fetch Data"),
              //200- ok
            ),
            TextButton(
              onPressed: () {
                postData();
              },
              child: Text("Post Data"),
              //201- created
            ),
            TextButton(
              onPressed: () {
                updateData();
              },
              child: Text("Update Data"),
            ),
            TextButton(
              onPressed: () {
                patchData();
              },
              child: Text("Patch Data"),
            ),
            TextButton(
              onPressed: () {
                deleteData();
              },
              child: Text("Delete Data"),
            ),
            TextButton(
              onPressed: () {
                downloadFile();
              },
              child: Text("Download File"),
            ),
            TextButton(
              onPressed: () {
                uploadFile();
              },
              child: Text("Upload File"),
            ),
          ],
        ),
      ),
    );
  }

  void fetchData() async {
    var dio = Dio();
    var response = await dio.get(
      "https://jsonplaceholder.typicode.com/todos/1",
    );
    print(response.statusCode);
    print(response.data.toString());
  }

  void postData() async {
    var dio = Dio();
    var response = await dio.post(
      "https://jsonplaceholder.typicode.com/posts",
      data: {"name": "guest", "email": "guest@gmail.com"},
    );
    //return some customize response for our post data.
    print(response.statusCode);
    print(response.data.toString());
  }

  void updateData() async {
    //update - recreate the data
    //if data available it updates or it would create new
    //send all field data to server
    var dio = Dio();
    var response = await dio.put(
      "https://jsonplaceholder.typicode.com/posts/1",
      data: {"name": "guest22", "email": "guest22@gmail.com"},
    );
    print(response.statusCode);
    print(response.data.toString());
  }

  void patchData() async {
    //patch - add new data to existing data.
    //only update particular data, rest remains same.
    //only send necessary data to server.
    var dio = Dio();
    var response = await dio.patch(
      "https://jsonplaceholder.typicode.com/todos/1",
      data: {"title": "sample title"},
    );
    print(response.statusCode);
    print(response.data.toString());
  }

  void deleteData() async {
    var dio = Dio();
    var response = await dio.delete(
      "https://jsonplaceholder.typicode.com/todos/1",
    );
    print(response.statusCode);
    print(response.data.toString());
  }

  Future<void> downloadFile() async {
    var dio = Dio();

    // Get app directory
    Directory directory = await getApplicationDocumentsDirectory();
    String savePath = '${directory.path}/file1.txt';
    var response = await dio.download(
      "https://example-files.online-convert.com/document/txt/example.txt",
      savePath,
    );
    print(response.statusCode);
    print('File downloaded to: $savePath');
  }

  Future<void> uploadFile() async {
    //https://api.imgbb.com/
    var dio = Dio();
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result != null) {
      File file = File(result.files.single.path ?? "");
      String fileName = file.path.split("/").last;
      String filePath = file.path;
      FormData data = FormData.fromMap({
        'key': '828c016ebfe475f5a404e608e49e657f',
        'image': await MultipartFile.fromFile(filePath, filename: fileName),
      });
      var response = await dio.post(
        "https://api.imgbb.com/1/upload",
        data: data,
        onSendProgress: (count, total) => print("$count $total"),
      );
      print(response.statusCode);
    } else {
      print("result is null");
    }
  }
}
