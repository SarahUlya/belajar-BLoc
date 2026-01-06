import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latihan3_11pplg/Event/calculator_event.dart';
import 'package:latihan3_11pplg/State/calculator_state.dart';

class CalculatorBloc extends Bloc<CalculatorEvent, CalculatorState>{
  CalculatorBloc(): super(CalculatorState()){
    on<AddEvent>((event, emit){
      emit(CalculatorState(result: event.a + event.b));
    });

    on<SubtractEvent>((event, emit){
      emit(CalculatorState(result: event.a - event.b));
    });

    on<MultiplyEvent>((event, emit){
      emit(CalculatorState(result: event.a * event.b));
    });

    on<DivideEvent>((event, emit){
      emit(CalculatorState(result: event.a / event.b));
    });

    on<ResetEvent>((event, emit){
      emit(CalculatorState(result : 0));
    });
  }
}