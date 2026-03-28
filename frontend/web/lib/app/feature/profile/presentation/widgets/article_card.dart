import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class GridArticleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final String publishedAt;
  final String readDuration;

  const GridArticleCard({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.publishedAt,
    required this.readDuration,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 308.px,
      height: 252.px,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white.withOpacity(1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Column(
              children: [
                Image.asset(
                  imagePath,
                  width: 292,
                  height: 164,
                  fit: BoxFit.cover,
                  opacity: const AlwaysStoppedAnimation(1),
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "$readDuration min read",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyleWrapper.textStyle600(
              fontSize: 16.px,
            ),
          ),
          Text(
            publishedAt,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
            ),
          ),
          // const Expanded(
          //   child: Wrap(
          //     children: [
          //       Card(
          //         color: ColorWrapper.greyColor2,
          //         child: Padding(
          //           padding: EdgeInsets.all(8.0),
          //           child: Text('Lorem ipsum'),
          //         ),
          //       ),
          //       Card(
          //         color: ColorWrapper.greyColor2,
          //         child: Padding(
          //           padding: EdgeInsets.all(8.0),
          //           child: Text('Lorem ipsum'),
          //         ),
          //       ),
          //       Card(
          //         color: ColorWrapper.greyColor2,
          //         child: Padding(
          //           padding: EdgeInsets.all(8.0),
          //           child: Text('Lorem ipsum'),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
       
        ],
      ),
    );
  }
}

class ListArticleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final String publishedAt;
  final String readDuration;

  const ListArticleCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.publishedAt,
    required this.readDuration,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white.withOpacity(1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              imagePath,
              width: 300.px, // Half of grid image width for list
              height: 169,
              fit: BoxFit.cover,
              opacity: const AlwaysStoppedAnimation(1),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyleWrapper.textStyle600(
                    fontSize: 16.px,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      publishedAt,
                      style: TextStyleWrapper.textStyle400(
                        fontSize: 13.px,
                      ),
                    ),
                    Text(
                      "$readDuration min read",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
