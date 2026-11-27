import 'package:flutter/material.dart';
import 'package:flutter_theams/pantallas/widgets_pantalla.dart';

class PrincipalPantalla extends StatelessWidget {
  const PrincipalPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ventana 1: Inicio'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.palette, size: 80,),
              SizedBox(width: 16,),
               Text('Theamdata Implementado',
               style:  Theme.of(context).textTheme.headlineMedium,
               textAlign: TextAlign.center,),
          
               SizedBox(height: 12,),
          
               Text('Toda la configuración visual  de la applicación está centralizada en main,dart',
                style:  Theme.of(context).textTheme.bodyLarge,
               textAlign: TextAlign.center,),
          
               const SizedBox(height: 12,),
          
               ElevatedButton.icon(
                onPressed: (){
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => const WidgetsPantalla()));
          
                },
                icon: Icon(Icons.arrow_forward), 
                label: Text('Ir a ventana de widgets'))
            ],
          ),
        ),
      ),
    );
  }
}