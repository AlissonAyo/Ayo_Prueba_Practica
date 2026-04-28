import 'package:flutter/material.dart';
import '../controller/ejer_amigos_controller.dart';

// 1. Atomos
// Label
class Label extends StatelessWidget {
  final String text;

  // constructor
  Label(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }
}

// Number Field
class NumberField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;

  NumberField({super.key, required this.controller, required this.hint});

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    keyboardType: TextInputType.number,
    decoration: InputDecoration(
      labelText: hint,
      border: OutlineInputBorder(),
    ),
  );
}

// Boton
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  PrimaryButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(text),
    );
  }
}

// Resultado
class ResultText extends StatelessWidget {
  final String text;
  ResultText(this.text, {super.key});
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }
}

// Molecula
class AmigosInput extends StatelessWidget {
  final TextEditingController aC;
  final TextEditingController bC;

  AmigosInput({
    super.key,
    required this.aC,
    required this.bC,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Row(
        children: [
          Expanded(
            child: NumberField(
              controller: aC,
              hint: 'Número A',
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: NumberField(
              controller: bC,
              hint: 'Número B',
            ),
          ),
        ],
      ),
    );
  }
}

// Organismo
class AmigosCard extends StatefulWidget {
  AmigosCard({super.key});

  @override
  State<StatefulWidget> createState() => _AmigosCard();
}

class _AmigosCard extends State<AmigosCard> {
  final _ctrla = TextEditingController();
  final _ctrlb = TextEditingController();

  final _controller = AmigosController();
  String _resultado = '';

  void _calcular() {
    setState(() {
      _resultado = _controller.procesarAmigos(_ctrla.text, _ctrlb.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Label('Verificar Números Amigos'),
            SizedBox(height: 10),
            
            AmigosInput(aC: _ctrla, bC: _ctrlb),

            SizedBox(height: 10),

            PrimaryButton(
              text: 'Calcular',
              onPressed: _calcular,
            ),

            SizedBox(height: 20),

            ResultText(_resultado),
          ],
        ),
      ),
    );
  }
}

class AmigosPage extends StatelessWidget {
  AmigosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ejercicio 18: Números Amigos')),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: AmigosCard(),
        ),
      ),
    );
  }
}
