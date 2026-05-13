import 'dart:convert';
import 'package:http/http.dart' as http;

class apiCalls {

  Future<dynamic> getPokemonList() async {        
    try {
      Map<String, dynamic> request = {};
      final response = await http
          .get(Uri.parse('https://pokeapi.co/api/v2/pokemon?limit=100'),
            headers: {
              "Accept": "application/json",
              "content-type": "application/json",
            },            
          )
          .timeout(Duration(seconds: 3));      


      return json.decode((response.body))["results"];
    } catch (ex, st) {
      print("No se pudo obtener la lista de pokemon!");
    }    
  }

    Future<dynamic> getPokemonData(String url) async {        
    try {     
      final response = await http
          .get(Uri.parse(url),
            headers: {
              "Accept": "application/json",
              "content-type": "application/json",
            },            
          )
          .timeout(Duration(seconds: 3));      


      return json.decode((response.body));
    } catch (ex, st) {
      print(st);
    }    
  }


}