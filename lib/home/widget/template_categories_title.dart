import 'package:flutter/material.dart';

class TemplateCategoriesTitle extends StatelessWidget {
  const TemplateCategoriesTitle({super.key,
  required this.iconData,
  required this.title,
  required this.isSelected,
  required this.onTap});
  final String title;
  final IconData iconData;
  final bool isSelected;
  final Function() onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
      mainAxisSize: MainAxisSize.min,  
      children: [
      Text(title,
      style: TextStyle(
        color: isSelected?Color.fromARGB(255, 165, 207, 229):Colors.white,
        fontSize: isSelected ? 22 : 20,
      ),),
      Icon(iconData,
      color: isSelected?Color.fromARGB(255, 165, 207, 229):Colors.white,
      size: isSelected ? 22 : 20,)
      ],),
    );
  }
}