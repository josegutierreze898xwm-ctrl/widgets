import 'package:flutter/material.dart';


class AppTheme {



static const Color _indigo= Colors.indigo;
  static const Color _indigoaccent= Colors.indigoAccent;
  static const Color _lightblue= Colors.lightBlue;


  static ThemeData get temaPrincipal{
    final colorSheme=  ColorScheme.fromSeed(
      seedColor: _indigo,
      primary: _indigo,
      onPrimary: _indigoaccent,
      secondary: _lightblue,
);  

     return ThemeData(
   
//tema de la appbar
 appBarTheme: AppBarTheme(
      backgroundColor: colorSheme.primary,
      foregroundColor: colorSheme.onPrimary,
      centerTitle: true,
      elevation: 12,
      shadowColor: Colors.black54,

//tema de iconos
      iconTheme: IconThemeData(
        color: Colors.white,
        size: 28
    ),

    actionsIconTheme: IconThemeData(
      color: Colors.white,
      size: 26
    ),

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.vertical(
        bottom: Radius.circular(12)
      )
    ),

    titleTextStyle: TextStyle(
      letterSpacing: 10,
      fontSize: 25,
      fontWeight: FontWeight.bold,
      color: Colors.white
    )
    ),
    
//tema de los botones flotantes
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: Color(0xFFf59e0b),
      foregroundColor: Color(0xFF1e293b),
      elevation: 12,
      focusElevation: 8,
      highlightElevation: 12,
      iconSize: 30,
      shape:
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16), // O BorderRadius.only(...)
        side: BorderSide(color: Color(0xFF1e293b), width: 2), // Borde opcional
      )
          ),

//temas de los los  botones
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: OutlinedButton.styleFrom(
              foregroundColor: colorSheme.primary,
              side: BorderSide(color: colorSheme.primary, width: 3),
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14)
            )
          ),

          outlinedButtonTheme: OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(
              foregroundColor: colorSheme.primary,
              side: BorderSide(
                color: colorSheme.primary,
                width: 7
              ),
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            )
          ),

          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: colorSheme.primary,
              textStyle: TextStyle(fontWeight: FontWeight.bold)
            )
          ),


//tema de los textos
          textTheme: TextTheme(
            headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: -0.5),
            titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600,),
            bodyLarge: TextStyle(fontSize: 16, height: 1.5),
            bodyMedium: TextStyle(fontSize: 14)
          ),

          dialogTheme: DialogThemeData(
            backgroundColor: Colors.white,
            elevation: 10.0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20),
            side: BorderSide(color: colorSheme.primary, width: 3)),
            titleTextStyle: TextStyle(
              fontSize: 40, 
              color: colorSheme.primary, 
              fontWeight: FontWeight.bold
          ),
          contentTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w400
          ),
          ),



//tema de los textfield
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.deepPurple.shade100,
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: colorSheme.secondary, width: 5),
            ),
            labelStyle: TextStyle(color: Colors.black),
            prefixIconColor: Colors.white,
            prefixIconConstraints: BoxConstraints(
              minWidth: 48,
              maxHeight: 48
            ),
          ),


          switchTheme: SwitchThemeData(
            thumbColor: WidgetStateProperty.resolveWith((states){
              return states.contains(WidgetState.selected) ? Colors.green.shade100 : Colors.red.shade100;
            }
          ),
          trackColor: WidgetStateProperty.resolveWith((states){
              return states.contains(WidgetState.selected) ? Colors.green : Colors.red;
            }),),



            checkboxTheme: CheckboxThemeData(
              fillColor: WidgetStateProperty.resolveWith((states){
              return states.contains(WidgetState.selected) ? Colors.green : Colors.red;             
          }),
          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(4))
            ),


//tema del slider
            sliderTheme: SliderThemeData(
              activeTrackColor: Colors.green,
              inactiveTrackColor: Colors.red,
              thumbColor: colorSheme.primary
            ),



            chipTheme: ChipThemeData(
              backgroundColor: colorSheme.primary,
              labelStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(8)),
              side: BorderSide.none
            ),



            dividerTheme: DividerThemeData(
              color: colorSheme.primary,
              thickness: 2.5,
              space: 32
            ),
            
            iconTheme: IconThemeData(
              color: colorSheme.primary,
              size: 30
            )
            );
  }}


