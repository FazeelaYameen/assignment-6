

import 'dart:io';
void main(){
  print("Welcome to Buy instead of borrow Market Place");
  Map<String,double>price={
    "camera":50000,
    "laptop":60000,
    "smart watch":25000
  };
  Map<String,double>rent={
    "camera":5000,
    "laptop":10000,
    "smart watch":8000
  };
  stdout.write("Enter item name (camera ,laptop,smart watch)");
  String item=stdin.readLineSync()!.toLowerCase();
  if(price[item]==null){
    print("invalid Selection");
    return;
  }
  stdout.write("For how many days you want to borrow");
  int days=int.parse(stdin.readLineSync()!);
  double totalrent=rent[item]!*days;
  print("summary is here");
  print("you selected item:$item");
  print("Rent per day:${rent[item]}");
  print("Days:$days");
  print("TotalRent:$totalrent");
  print("---Borrow Vs Buying Comparison ---");
  double itemprice=price[item]!;
  if(totalrent>itemprice){
  print("For you Buying is Cheaper than renting for $days days");
  }else if(totalrent<itemprice){
    print("For You Renting is a good option");
  }else{
    print("Now its your choice to Borrow or Buy,but Long term use=BUY,short term use=BORROW");

  }

}

