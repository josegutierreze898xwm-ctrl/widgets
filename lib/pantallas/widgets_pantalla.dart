import 'package:flutter/material.dart';

class WidgetsPantalla extends StatefulWidget {
  const WidgetsPantalla({super.key});

  @override
  State<WidgetsPantalla> createState() => _WidgetsPantallaState();
}

class _WidgetsPantallaState extends State<WidgetsPantalla> {

  bool siwtchValor = true;
   bool checkchValor = true;
   double valorslider = 0.5;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('Ventana 2: Widget'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
        showDialog(context: context, builder: (context)=>AlertDialog(
          title: Text('Alerta Dialogo'),
          content: Text('Este mensaje es el contenido de alerta'),
          actions: [
            TextButton(onPressed: ()=> Navigator.pop(context), child: Text('Cerrar'))
           ],
          )
         );
        },
        child: Icon(Icons.message),
        ),
        body: Padding(
          padding: const EdgeInsets.all(30.0),
          child: ListView(
            children: [
              Text('Tipografia del (TextTheme)',
              style: Theme.of(context).textTheme.titleLarge),
              Text('este es un parrafo usando bodylarge',
              style: Theme.of(context).textTheme.bodyLarge ,),
              SizedBox(height: 30,),
              Divider(),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  ElevatedButton(onPressed: (){}, child: Text('Evaated')),
                   OutlinedButton(onPressed: (){}, child: Text('Outlined')),
                    TextButton(onPressed: (){}, child: Text('TextButton')),
                ],
              ),
              SizedBox(height: 30,),
              Divider(),
          
             SizedBox(height: 20,),
              Text('Inputs del (TextField)',
              style: Theme.of(context).textTheme.titleLarge,),
              SizedBox(height: 20,),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Correo Electronico',
                  prefixIcon: Icon(Icons.email)
                ),
              ),
              SizedBox(height: 20,),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Telefono',
                  prefixIcon: Icon(Icons.phone)
                ),
              ),
          
              SizedBox(height: 25,),
              Divider(),
              Text('cards del(txtTheme)',
              style: Theme.of(context).textTheme.titleLarge,),
              SizedBox(height: 25,),
          
              Card(
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: Text('Activar notificaciones'),
                        value: siwtchValor,
                        onChanged: (val)=> setState(() {
                          siwtchValor=val;
                        })
                      ),
          
                      CheckboxListTile(
                        title: Text('Aceptar'),
                        value: checkchValor,
                        onChanged: (val)=> 
                        setState(() =>checkchValor=val ?? false
                        )
                      ),
                      Slider(
                        value: valorslider, 
                        onChanged: (val)=> setState(() {
                          valorslider=val;
                        }),),
          
          
          
                        Text('Chips (chipTheme)', style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 8),
                        const Wrap(
                          spacing: 8,
                          children: [
                            Chip(label: Text('Flutter')),
                            Chip(label: Text('Dart')),
                            Chip(label: Text('Material 3')),
              ],
            ),
          
          
          
                    ],
                  ),),
              ),
                    ],),
        ));
  }
}