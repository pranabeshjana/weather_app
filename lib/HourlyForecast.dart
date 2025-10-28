import 'package:flutter/material.dart';

class HourlyForecastItem extends StatelessWidget {
  final IconData icon;
  final String time;
  final String temp;
  const HourlyForecastItem(
    {
    super.key, 
    required this.icon, 
    required this.time, 
     required this.temp}
    );

  @override
  Widget build(BuildContext context) {
    return Card(
               
                    
                    child: Container(
                      width: 100,
                      
                      child:  Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text(
                            time  ,
                            style:  const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold
                            ),),
                            const SizedBox(height: 8,),
                            Icon(icon,size: 40,),
                              const SizedBox(height:6,),
                              Text(temp,style: TextStyle(fontSize: 10),),
                          ],
                        ),
                      ),
                    ),
                  );
  }
}