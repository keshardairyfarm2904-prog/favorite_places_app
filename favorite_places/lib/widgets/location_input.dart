import 'dart:convert';

import 'package:favorite_places/models/place.dart';
import 'package:favorite_places/screens/map.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:http/http.dart' as http;

class LocationInput extends StatefulWidget{
  const LocationInput({super.key, required this.onSelectLocation}); 

  final void Function (PlaceLocation location) onSelectLocation;
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _LocationInputState();
  }

  
}


class _LocationInputState extends State<LocationInput>{
  // Location? _pickedLocation;
  PlaceLocation? _pickedLocation;
  var _isGettingLocation = false;

 String get localImage {
  try{
    if (_pickedLocation == null) {
    return '';
  }

  final lat = _pickedLocation!.latitude;
  final lng = _pickedLocation!.longitude;
  return "https://maps.googleapis.com/maps/api/staticmap?center=${lat},${lng}&zoom=16&size=600x300&maptype=roadmap&markers=color:red%7Clabel:A%7C${lat},${lng}&key=AIzaSyCycuR2Ty8Dhq1EkMYTL3uZqmjD8dMjxx4";
  }catch(e){
    print("error is : ${e}");
    return "";
  }
}

  Future<void> _savePlace(double latitude, double longitude) async{
    final url = Uri.parse(
        'https://maps.googleapis.com/maps/api/geocode/json?latlng=${latitude},${longitude}&key=AIzaSyCycuR2Ty8Dhq1EkMYTL3uZqmjD8dMjxx4'
    );

    final response = await http.get(url);
    final resData = json.decode(response.body);
    final address = resData['results'][0]['formatted_address'];


    setState(() {
      _pickedLocation = PlaceLocation(latitude: latitude, longitude: longitude, address: address);
      _isGettingLocation = false;
      print("your address is ${_pickedLocation?.address}");

      
   });
   widget.onSelectLocation(_pickedLocation!);
    // print("${_locationDat.longitude}");

  }
  void _getCurrentLocation() async{
 
    Location location = new Location();
    bool _serviceEnabled;
    PermissionStatus _permissionGranted;
    LocationData _locationDat;

    _serviceEnabled = await location.serviceEnabled();
    if(!_serviceEnabled){
      _serviceEnabled = await location.requestService();
      if(!_serviceEnabled){
        return;
      }
    }
    _permissionGranted = await location.hasPermission();
    if(_permissionGranted == PermissionStatus.denied){
      _permissionGranted = await location.requestPermission();
      if(_permissionGranted != PermissionStatus.granted){
        return;
      }
    }

      setState(() {
      _isGettingLocation = true;
   });
    _locationDat = await location.getLocation();

    final lat = _locationDat.latitude;
    final lng = _locationDat.longitude;

    if(lat==null || lng==null){
      return;
    }
         
    _savePlace(lat, lng);
  }


  void selectOnMap() async{
   final pickedLocation = await Navigator.of(context).push<LatLng>(MaterialPageRoute(builder: (ctx)=>MapScreen()));

   if(pickedLocation == null){
    return;
   }
   _savePlace(pickedLocation.latitude, pickedLocation.longitude);
  }
  @override
  Widget build(BuildContext context) {
    Widget previewContent = Text("no location chosen", textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Theme.of(context).colorScheme.background),);
/*

*/
    if(_pickedLocation != null){
      previewContent = Image.network(localImage, fit: BoxFit.cover, width: double.infinity, height: 400,);
    }
    if(_isGettingLocation){
      previewContent = CircularProgressIndicator();
    }
    // TODO: implement build
    return Column(
      children: [
        Container(
          alignment: Alignment.center,
          height: 170,
          width: double.infinity,
           decoration: BoxDecoration(
        border: Border.all(width: 1, color: Theme.of(context).colorScheme.primary.withOpacity(0.2)
        )
      ),
      child: previewContent,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextButton.icon(
              icon: Icon(Icons.location_on),
              onPressed: _getCurrentLocation, 
              label: Text("get current location"), 
              
            ),
            TextButton.icon(
              icon: Icon(Icons.map),
              onPressed: selectOnMap, 
              label: Text("select on map"), 
            ),
          ],
        )
      ],
    );
  }

}