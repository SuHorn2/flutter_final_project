import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:untitled5/model/rent.dart';

part 'rent_provider.g.dart';
@riverpod
List<Rent>rent(Ref ref){
  return rents;
}

@riverpod
List<Rent>userPost(Ref ref){
  return rents.where((r)=>r.userId=="3").toList();
}