import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
part 'get_designations_response.g.dart';

@JsonSerializable()
class GetDesignationsResponse extends DataResponse<List<Designation>>{
  
  GetDesignationsResponse({
    super.message,
    super.data,
  });

  factory GetDesignationsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetDesignationsResponseFromJson(json);

}
