import 'package:bloc_countries/constants/colors.dart';
import 'package:bloc_countries/data/model/countries.dart';
import 'package:flutter/material.dart';

class CountriesItem extends StatelessWidget {
  final Countries countries;

  const CountriesItem({super.key, required this.countries});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsetsDirectional.fromSTEB(8, 8, 8, 8),
      padding: EdgeInsetsDirectional.all(4),
      decoration: BoxDecoration(
        color: Mycolors.myWhite,
        borderRadius: BorderRadius.circular(8),
      ),
      child: GridTile(
        child: Container(
          color: Mycolors.myGray,
          child:
              countries.image.isNotEmpty
                  ? FadeInImage.assetNetwork(
                    width: double.infinity,
                    height: double.infinity,
                    placeholder: "/assets/images/loading.gif",
                    image: countries.image,
                    fit: BoxFit.cover,
                  )
                  : Image.asset('assets/images/error.png'),
        ),
        footer: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          color: Colors.black54,
          alignment: Alignment.bottomCenter,
          child: Text(
            '${countries.name}',
            style: TextStyle(
              height: 1.3,
              fontSize: 16,
              color: Mycolors.myWhite,
              fontWeight: FontWeight.bold,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
