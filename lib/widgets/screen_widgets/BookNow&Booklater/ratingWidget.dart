import 'package:flutter/material.dart';

class RatingDialog extends StatefulWidget {
  @override
  _RatingDialogState createState() => _RatingDialogState();
}

class _RatingDialogState extends State<RatingDialog> {
  int _rating = 0;

  void _setRating(int rating) {
    setState(() {
      _rating = rating;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Rate Your Experience'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              return IconButton(
                icon: Icon(
                  _rating > index ? Icons.star : Icons.star_border,
                  color: Colors.yellow,
                ),
                onPressed: () => _setRating(index + 1),
              );
            }),
          ),
          if (_rating > 0) Text('Rating: $_rating'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            // Handle submit logic, like saving the rating or sending it to the server
            Navigator.of(context).pop(_rating); // Close dialog and return the rating
          },
          child: Text('Submit'),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(); // Close dialog without any action
          },
          child: Text('Cancel'),
        ),
      ],
    );
  }
}
