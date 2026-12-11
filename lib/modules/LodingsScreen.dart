import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_system/layout/MainLayout.dart';
import 'package:inventory_system/shared/Cubit/Cubit.dart';
import 'package:inventory_system/shared/Cubit/states.dart';

class Lodingsscreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit,AppStates>(
        builder: (BuildContext context,AppStates ststes){
          return Scaffold(
            body: SafeArea(
                child:Padding(
                    padding: EdgeInsets.all(20),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.grid_view,
                          size: 160
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Expanded(
                          child: Text(
                            'Inventory System',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                        CircularProgressIndicator(),
                        SizedBox(height: 80,),

                      ],
                    ),
                  ),
                ),
            ),
          );
        },
        listener: (context,states){
          if (states is AppOpenState){
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_)=>MainLayout())
            );
          }
        }
    );
  }

}