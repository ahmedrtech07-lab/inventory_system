
import 'package:flutter/material.dart';
import 'package:inventory_system/shared/Cubit/Cubit.dart';
import 'package:inventory_system/shared/compoments/Components.dart';

class Addcategory extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    AppCubit cubit=AppCubit.get(context);
    var Category=TextEditingController();

    GlobalKey<FormState> formKey=GlobalKey<FormState>();
    String Category_name='';

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          CreateTextFormField(cubit, Category, TextInputAction.done,(String value){}, (String value){}, "Enter Category name", Icons.category_outlined, null,(String? value){
            if(value==null||value.trim().isEmpty){
              return 'Category Name must not be empty';
            }
            return null;
          }),
          SizedBox(height: 22,),
          CreateAddButton(48, (){
            if(formKey.currentState!.validate()){

              Category_name=Category.text.trim();
              cubit.AddCategories(categoirs_name: Category_name);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Category Added Successfully',
                  ),
                ),
              );
            }
          }, 'Add Category', 22.0, double.infinity,Icons.add,Color(0xFF2563EB)
          ),



        ],
      ),
    );
  }

}