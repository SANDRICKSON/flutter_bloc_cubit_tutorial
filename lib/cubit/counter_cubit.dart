import 'package:flutter_bloc/flutter_bloc.dart';


class CounterCubit extends Cubit<int>{
  //<int> მითითებით ჩემი state მხოლოდ მთელ რიცხვებს შეინახავს, როცა <>-ში ტიპი არაა განსაზღვრული მაშინ dynamic არის ტიპი

  CounterCubit():super(0);  // ეს მშობელს ეუბნება საწყის მნიშვნელობას, ეს არის სავალდებულო არგუმენტი

void increment(){
  print("Before - $state"); // ინახავს სტეიტს
  emit(state + 1); //emit არის ქივორდი რომელიც ანახლებს სტეიტს
  print("After - $state");
}


void decrease(){
  print("Before - $state");
  if(state ==0){
    return;//ეს შეწყვეტს ფუნქციის გამოძახებას
  }
  emit(state - 1);
  print("After - $state");
}
}