import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Data/Remote/Network/retrofit/api_calls.dart';

class PhotoVideoGalleryTab extends StatefulWidget {
  const PhotoVideoGalleryTab({super.key});

  @override
  State<PhotoVideoGalleryTab> createState() => _PhotoVideoGalleryTabState();
}

class _PhotoVideoGalleryTabState extends State<PhotoVideoGalleryTab> {
  bool _isShowLoader = false;

  getPhotoVideoGalleryData() async {
    _isShowLoader = true;
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final atmId = prefs.getString("atmId");
    final getPhotoVideo =
        await CesSingleAtmTicketDetails.getPhotoVideoApiCall(atmId: '$atmId');

    print("GetPhotoVideo___${getPhotoVideo.length}");

    if (getPhotoVideo.isEmpty) {
      Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    } else {}
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getPhotoVideoGalleryData();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: Card(
        color: Colors.red,
        elevation: 8,
        shadowColor: Colors.grey[400]!,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
        child: const Column(
          children: [],
        ),
      ),
    );
  }
}
