import 'package:favorite_places/models/place.dart';
import 'package:favorite_places/screens/places_details.dart';
import 'package:flutter/material.dart';

class PlacesList extends StatelessWidget{

  const PlacesList({super.key, required this.places});

  final List<Place> places;


  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    if(places.isEmpty){
      return const Center(
        child: Text("no places added yet"),
      );
    }

    return ListView.builder(
      itemCount: places.length,
      itemBuilder: (ctx, index)=>ListTile(
        leading: CircleAvatar(
          radius: 26,
          backgroundImage: FileImage(places[index].image),
        ),
        title: Text(
          places[index].title, 
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Theme.of(context).colorScheme.onBackground)
          ),
          subtitle: Text(places[index].location.address),
          onTap: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (ctx)=> PlacesDetails(place: places[index],)));
          },
    )
    );
  }

  
}