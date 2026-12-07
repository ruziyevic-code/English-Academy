import 'package:flutter/material.dart';
abstract final class AcademyPalette {
 static const green=Color(0xff238d70);
 static const mint=Color(0xff83dfb9);
 static const dark=Color(0xff111113);
 static const darkCard=Color(0xff202024);
 static const light=Color(0xfff7f8f5);
 static const blue=Color(0xff4479b8);
 static const violet=Color(0xff8461b5);
 static const amber=Color(0xffb16b32);
 static List<BoxShadow> depth(Brightness brightness)=>[BoxShadow(color:Colors.black.withOpacity(brightness == Brightness.dark ? 0.24 : 0.08),offset:const Offset(0,4),blurRadius:12)];
}
