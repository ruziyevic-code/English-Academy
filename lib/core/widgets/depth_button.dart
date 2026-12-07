import 'package:flutter/material.dart';
import '../theme/academy_palette.dart';
class DepthButton extends StatefulWidget {
 final VoidCallback? onPressed;
 final String label;
 const DepthButton({super.key,required this.label,required this.onPressed});
 @override State<DepthButton> createState()=>_DepthButtonState();
}
class _DepthButtonState extends State<DepthButton>{
 bool pressed=false;
 @override Widget build(BuildContext context){
 final enabled=widget.onPressed!=null;
 final duration=MediaQuery.disableAnimationsOf(context)?Duration.zero:const Duration(milliseconds:100);
 return Listener(onPointerDown:enabled?(_)=>setState(()=>pressed=true):null,onPointerUp:(_)=>setState(()=>pressed=false),onPointerCancel:(_)=>setState(()=>pressed=false),child:Container(decoration:BoxDecoration(color:enabled?const Color(0xff125c49):Colors.transparent,borderRadius:BorderRadius.circular(16)),child:AnimatedPadding(duration:duration,padding:EdgeInsets.only(top:pressed?4:0,bottom:pressed?0:4),child:SizedBox(width:double.infinity,child:FilledButton(style:FilledButton.styleFrom(backgroundColor:AcademyPalette.green,foregroundColor:Colors.white),onPressed:widget.onPressed,child:Text(widget.label))))));
 }
}
