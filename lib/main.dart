import 'package:flutter/material.dart';
import 'package:pokeapi/api/apiCalls.dart';
import 'package:fluttertoast/fluttertoast.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(        
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  //ponemos una lista de pokemon a visualizar unicamente con su nombre.
  //al tocar un pokemon... mandamos a llamar a la data relacionada con ese pokemon.
  //y finalmente mostramos sus detalles.

  

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  
  apiCalls api = apiCalls();
  var pokemonList = [];  
  String nombre = "Selecciona un pokemon.";
  String sprite = "";

  @override
  void initState() {    
    super.initState();  
    getPokemonList();  
  }

  void getPokemonList() async {
    pokemonList = await api.getPokemonList();    
    setState(() {      
    });
  }

  void getPokemonData(String url) async {
    var data = await api.getPokemonData(url);
    
    setState(() {
      nombre = data["forms"][0]["name"];  
      sprite = data["sprites"]["front_default"];
      print(sprite);
    });    
      
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(children: [
          Text("Nombre: $nombre"),
          Text("Imagen:"),
          sprite != "" ? Image.network(sprite): Container(),

          SizedBox(height: 300, child: ListView.builder(
          itemCount: pokemonList.length, 
          itemBuilder:(context, index){
            return TextButton(onPressed: () async {
                getPokemonData(pokemonList[index]["url"].toString());
            }, child: Text(pokemonList[index]["name"]));            
          }         
        ))
        ])
      ),
    
    );
  }
}
