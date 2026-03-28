import 'dart:convert';

import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_exited_list_response_model.dart';

CePermanentMappingExitedCeListResponseModel cePermanentMappingPrimaryCeResponseModelFromJson(String str) =>
    CePermanentMappingExitedCeListResponseModel.fromJson(json.decode(str));

String cePermanentMappingPrimaryCeResponseModelToJson(CePermanentMappingExitedCeListResponseModel data) => json.encode(data.toJson());
