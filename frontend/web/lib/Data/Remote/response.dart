class Response {
  Response({
    num? responseCode,
    String? message,
    String? data,
  }) {
    _responseCode = responseCode;
    _message = message;
    _data = data;
  }

  Response.fromJson(dynamic json) {
    _responseCode = json['responseCode'];
    _message = json['message'];
    _data = json['data'];
  }
  num? _responseCode;
  String? _message;
  String? _data;

  num? get responseCode => _responseCode;
  String? get message => _message;
  String? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['responseCode'] = _responseCode;
    map['message'] = _message;
    if (_data != null) {
      map['data'] = _data;
    }
    return map;
  }
}
