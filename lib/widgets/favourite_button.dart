import 'package:flutter/material.dart';

class FavouriteButton extends StatefulWidget {
  const FavouriteButton({
    super.key,
  });

  @override
  State<FavouriteButton> createState() => _FavouriteButtonState();
}

class _FavouriteButtonState extends State<FavouriteButton> {
  bool isFavourite = false;

  @override
  Widget build(BuildContext context) {
    if (isFavourite) {
      return GestureDetector(
        child: Icon(
          Icons.favorite_rounded,
          size: 32,
          color: Colors.black,
        ),
        onTap: () {
          setState(() {
            isFavourite = false;
          });
        },
      );
    } else {
      return GestureDetector(
        child: Icon(
          Icons.favorite_outline_rounded,
          size: 32,
          color: Colors.black,
        ),
        onTap: () {
          setState(() {
            isFavourite = true;
          });
        },
      );
    }
  }
}
