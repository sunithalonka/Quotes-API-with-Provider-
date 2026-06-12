import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quotesapiwithprovider/quotes_provider.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (context)=>QuotesProvider(),child: MyApp(),));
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
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  context.read<QuotesProvider>().getQuotes();
  }
  @override
  Widget build(BuildContext context) {
  var quotesModel =  context.watch<QuotesProvider>().quotesModel;
    return Scaffold(
      appBar: AppBar(title: Text('Quotes'),),
      body: quotesModel==null? Center(child: CircularProgressIndicator(),):
          ListView.builder(
              itemCount: quotesModel.quotes.length,
              itemBuilder: (context,index){
                var quote = quotesModel.quotes[index];
                return Card(
                  elevation: 10,
                  child: ListTile(
                    title: Text(quote.quote),
                    subtitle: Text(quote.author),
                  ),
                );
              })
    );
  }
}



