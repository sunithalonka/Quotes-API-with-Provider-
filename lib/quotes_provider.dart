import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:quotesapiwithprovider/quotes_model.dart';
class QuotesProvider extends ChangeNotifier{
QuotesModel? quotesModel;

  Future<void> getQuotes()async{
    String url = 'https://dummyjson.com/quotes';
    Uri uri = Uri.parse(url);
   var response = await  http.get(uri);
   if(response.statusCode==200){
     var data = jsonDecode(response.body);
   quotesModel =   QuotesModel.fromJson(data);
   notifyListeners();
   }
   else{
     throw Exception('Something went wrong');
   }
  }
}