import 'package:flutter/material.dart';
import 'package:google_place/google_place.dart';
import 'package:winpark/core/constants/constants.dart';

class SearchButton extends StatefulWidget {
  final Function(double, double) onPlaceSelected;

  const SearchButton({Key? key, required this.onPlaceSelected}) : super(key: key);

  @override
  _SearchButtonState createState() => _SearchButtonState();
}

class _SearchButtonState extends State<SearchButton> {
  bool _isExpanded = false;
  TextEditingController _controller = TextEditingController();
  List<AutocompletePrediction> predictions = [];
  GooglePlace? googlePlace;

  @override
  void initState() {
    super.initState();
    googlePlace = GooglePlace(mapApiKey); // Initialize Google Place with your API key
  }

  // Method to fetch autocomplete predictions as the user types
  void autoCompleteSearch(String value) async {
    if (value.isNotEmpty) {
      var result = await googlePlace?.autocomplete.get(value);
      if (result != null && result.predictions != null) {
        setState(() {
          predictions = result.predictions!;
        });
        print('Searched location: ${predictions.toString()}');
      }
    } else {
      setState(() {
        predictions = [];
      });
    }
  }

  // Fetch place details based on placeId and pass lat/lng to parent
  void getPlaceDetails(String placeId) async {
    var result = await googlePlace?.details.get(placeId);
    if (result != null && result.result != null) {
      var place = result.result!;
      var lat = place.geometry?.location?.lat;
      var lng = place.geometry?.location?.lng;

      if (lat != null && lng != null) {
        widget.onPlaceSelected(lat, lng); // Pass lat/lng to the parent widget
      }
    }
  }

  // Handle the search submission (e.g., pressing enter)
  void _handleSearchSubmit() {
    if (predictions.isNotEmpty) {
      String placeId = predictions[0].placeId!;
      getPlaceDetails(placeId);

      setState(() {
        _isExpanded = false;
        _controller.clear();
        predictions = [];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 300),
              width: _isExpanded ? MediaQuery.of(context).size.width * 0.945 : 50,
              height: 50,
              child: Row(
                children: [
                  Expanded(
                    child: _isExpanded
                        ? Padding(
                      padding: const EdgeInsets.only(left: 25.0),
                      child: TextField(
                        controller: _controller,
                        onChanged: (value) {
                          autoCompleteSearch(value); // Trigger search
                        },
                        onSubmitted: (value) {
                          _handleSearchSubmit(); // Submit search on enter
                        },
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                        ),
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          hintText: 'Search your location',
                          hintStyle: TextStyle(color: Colors.grey),
                          border: InputBorder.none,
                        ),
                      ),
                    )
                        : IconButton(
                      color: Colors.white,
                      icon: Icon(Icons.search),
                      onPressed: () {
                        setState(() {
                          _isExpanded = !_isExpanded;
                        });
                      },
                    ),
                  ),
                  if (_isExpanded)
                    IconButton(
                      icon: Icon(Icons.close),
                      onPressed: () {
                        setState(() {
                          _isExpanded = false;
                          _controller.clear();
                          predictions = [];
                        });
                      },
                    ),
                ],
              ),
              decoration: BoxDecoration(
                color: _isExpanded ? Colors.white : Colors.green,
                borderRadius: BorderRadius.circular(25),
              ),
            ),
          ],
        ),
        if (_isExpanded && predictions.isNotEmpty)
          Flexible(
            child: Container(
              width: MediaQuery.of(context).size.width * 0.92,
              margin: const EdgeInsets.only(top: 5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    blurRadius: 5,
                    offset: Offset(0, 3), // Shadow position
                  ),
                ],
              ),
              height: 200, // Set a fixed height for the list view
              child: ListView.builder(
                padding: const EdgeInsets.all(8.0),
                itemCount: predictions.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(Icons.location_on),
                    title: Text(predictions[index].description ?? ""),
                    onTap: () {
                      String placeId = predictions[index].placeId!;
                      getPlaceDetails(placeId); // Fetch place details on tap
            
                      setState(() {
                        _isExpanded = false;
                        _controller.clear();
                        predictions = [];
                      });
                    },
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}
