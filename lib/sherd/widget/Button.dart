import 'package:electronic_app/sherd/themes/color.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ButtonWithAndText extends StatelessWidget {
  ButtonWithAndText({
    super.key,
    required this.titleButton,
    required this.continBoutton,
    required this.iconButton,
    required this.onperssed,
  });
  Function() onperssed;
  String titleButton;
  String continBoutton;
  Icon iconButton;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onperssed,

          style: ButtonStyle(
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
            ),
            backgroundColor: WidgetStatePropertyAll(white),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                titleButton,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: black,
                ),
              ),
              Row(
                children: [
                  Text(
                    continBoutton,
                    style: TextStyle(color: lightRed, fontSize: 15),
                  ),
                  IconButton(onPressed: () {}, icon: iconButton),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class ElvatedButonText extends StatelessWidget {
  ElvatedButonText({
    super.key,
    required this.onpressed,
    required this.butonText,
    this.buttonColor,
  });
  String butonText;
  Function() onpressed;
  Color? buttonColor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onpressed,
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(buttonColor ?? orange),
      ),
      child: Text(
        butonText,
        style: TextStyle(
          color: white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class BuildAddButton extends StatefulWidget {
  BuildAddButton({super.key, required this.Quantity, });
  
int Quantity;
  @override
  State<BuildAddButton> createState() => _BuildAddButtonState();
}

class _BuildAddButtonState extends State<BuildAddButton> {
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        setState(() { 
          widget.Quantity++;
        });
      },
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: orange,
        ),
        child: Icon(Icons.add, color: white),
      ),
    );
  }
}

// ignore: must_be_immutable
class BuildQuantitySelector extends StatelessWidget {
  BuildQuantitySelector({super.key, required this.quantity});
  int quantity;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: orange),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () {
              if (quantity > 0) {
                quantity--;
              }
            },
            icon: Icon(Icons.remove, color: white),
          ),
          Text(quantity.toString(),
              style: TextStyle(
                color: white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              )),
              IconButton(
            onPressed: () {
              quantity++;
            },
            icon: Icon(Icons.add, color: white),
          ),
        ],
      ),
    );
  }
}
