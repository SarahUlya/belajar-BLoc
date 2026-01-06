import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latihan3_11pplg/BLoc/calculator_bloc.dart';
import 'package:latihan3_11pplg/Event/calculator_event.dart';
import 'package:latihan3_11pplg/State/calculator_state.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage>{
  final TextEditingController aCtrl = TextEditingController();
  final TextEditingController bCtrl = TextEditingController();

  double _parse(TextEditingController c)=> double.tryParse(c.text) ?? 0;

@override
void dispose(){
  aCtrl.dispose();
  bCtrl.dispose();
  super.dispose();
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kalkulator')),
      body: Padding(padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: TextField(
                controller: aCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'ANGKA 1',
                  border: OutlineInputBorder(),
                ),
              ),
              ),
              SizedBox(width: 10),
              Expanded(child: TextField(
                controller: bCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'ANGKA 2',
                  border: OutlineInputBorder(),
                ),
              ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _btn(context, '+', (){
                context.read<CalculatorBloc>().add(
                  AddEvent(_parse(aCtrl), _parse(bCtrl)),
                );
              }),
              _btn(context, '-', (){
                context.read<CalculatorBloc>().add(
                  SubtractEvent(_parse(aCtrl), _parse(bCtrl)),
                );
              }),
              _btn(context, 'x', (){
                context.read<CalculatorBloc>().add(
                  MultiplyEvent(_parse(aCtrl), _parse(bCtrl)),
                );
              }),
              _btn(context, '/', (){
                context.read<CalculatorBloc>().add(
                  DivideEvent(_parse(aCtrl), _parse(bCtrl)),
                );
              }),
            ],
          ),

          SizedBox(height: 30),
          BlocBuilder<CalculatorBloc, CalculatorState>(
            builder: (context, state){
              return Text('HASIL : ${state.result}',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              );
            },
            ),

            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: (){
                aCtrl.clear();
                bCtrl.clear();
                context.read<CalculatorBloc>().add(ResetEvent());
              }, 
              child: Text('RESET'),
              ),
            ),
        ],
      ),
      ),
    );
  }

  Widget _btn(BuildContext context, String text, VoidCallback onTap){
    return ElevatedButton(onPressed: onTap, 
    child: Text(text, style: TextStyle(fontSize: 18)),
    );
  }
}