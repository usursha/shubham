import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/feature/loader_wrapper/loader_wrapper.dart';
import 'package:ops360/app/core/common/api_header.dart';

class TokenImage extends StatefulWidget {
  final String imageUrl;
  final String token;

  const TokenImage({
    super.key,
    required this.imageUrl,
    required this.token,
  });

  @override
  State<TokenImage> createState() => _TokenImageState();
}

class _TokenImageState extends State<TokenImage> {
  late Map<String, String> header;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getHeader();
    });
  }

  Future<void> getHeader() async {
    header = await ApiHeader.getTokenHeader();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: widget.imageUrl,
      httpHeaders: header,
      placeholder: (context, url) => Center(
        child: LoaderWrapper.circularLoader(),
      ),
      errorWidget: (context, url, error) => const Icon(Icons.error),
      fit: BoxFit.cover,
    );
  }
}
