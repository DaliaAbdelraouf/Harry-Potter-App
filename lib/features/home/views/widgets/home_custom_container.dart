import 'package:flutter/material.dart';

class HomeIconButton extends StatelessWidget {
  final String imagePath; 
  final String? title; 
  final VoidCallback? onTap;

  const HomeIconButton({
    super.key,
    required this.imagePath, 
     this.title,
    this.onTap,
  });

@override Widget build(BuildContext context) { 
  return GestureDetector( 
    onTap: onTap, 
    child: Container(
       width: 70,
        height: 70, 
        decoration: const BoxDecoration( color: Color.fromARGB(90, 255, 255, 255),
        borderRadius: BorderRadius.all(Radius.circular(25)), ),
         child: ClipRRect( 
          borderRadius: BorderRadius.circular(25), 
          child: Center( 
            child: Column(
              
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Image.asset( 
                    width: 40, 
                    height: 40, 
                    imagePath, 
                    fit: BoxFit.cover, ),
                ),
                  Text(title ?? '',style: TextStyle(fontSize: 12),)
              ],
            ), 
        ), 
      ), 
    ), 
              
              
  ); 
  }
}
