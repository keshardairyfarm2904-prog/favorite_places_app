import 'dart:io';

import 'package:favorite_places/models/place.dart';
import 'package:favorite_places/providers/user_places.dart';
import 'package:favorite_places/widgets/image_input.dart';
import 'package:favorite_places/widgets/location_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddPlaceScreen extends ConsumerStatefulWidget{
  const AddPlaceScreen({super.key});
  @override
  ConsumerState<AddPlaceScreen> createState() {
    // TODO: implement createState
    return _AddPlaceScreenState();
  }
  
}


class _AddPlaceScreenState extends ConsumerState<AddPlaceScreen>{
  final _titleController = TextEditingController();
  File? _selectedImage;
  PlaceLocation? _selectedLocation;
  void _savePlace(){
    final enteredTitle = _titleController.text;

    if(enteredTitle == null || enteredTitle.isEmpty || _selectedLocation == null){
      return;
    }

    ref.read(UserPlacesProvider.notifier).addPlace(enteredTitle, _selectedImage!, _selectedLocation!);
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Add New Place"),

      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(labelText: "Title"),
              controller: _titleController,
              style: TextStyle(color: Theme.of(context).colorScheme.onBackground),
            ),
            SizedBox(height: 10,),
            ImageInput(onPickImage: (image){_selectedImage = image;},),
            SizedBox(height: 16,),
            LocationInput(onSelectLocation: (location){
              _selectedLocation = location;
            },),    
            SizedBox(height: 16,),
            ElevatedButton.icon(
              icon: Icon(Icons.add),
              onPressed: _savePlace, 
              label: Text("add place")),

          ],
        ),
      ),
    );
  }
  
}