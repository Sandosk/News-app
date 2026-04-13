import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/constants/colors.dart';
import 'package:news_app/core/features/home/presentation/screens/home_screen.dart';

class DetailsScreen extends StatelessWidget {
  DetailsScreen({super.key, this.content, this.image, this.title});
  String? image;
  String? title;
  String? content;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: blackBackground,

      appBar: AppBar(
        title: Text(
          'Details News',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 22,
            color: whiteText,
          ),
        ),
        centerTitle: true,
        backgroundColor: blueBackground,
        toolbarHeight: 70,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              SizedBox(height: 80),

              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Center(
                  child: CachedNetworkImage(
                    // وفرت على السيرفر
                    imageUrl: image ?? dummyImage,
                    placeholder: (context, url) =>
                        Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) =>
                        Icon(Icons.error, size: 30, color: redText),
                    width: 380,
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              Text(
                title ?? 'ERROR',
                style: TextStyle(
                  color: whiteText,
                  fontSize: 24,
                  fontWeight: FontWeight.w400,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 25),
              Text(
                content ?? 'no Content',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: grayText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
