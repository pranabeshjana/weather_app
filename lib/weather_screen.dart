import 'dart:convert';
import 'dart:ui';
import 'package:intl/intl.dart';

import 'package:flutter/material.dart';
import 'package:weather_app/HourlyForecast.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/secrets.dart';

 


class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController citycontroll=TextEditingController();
  late Future<Map<String, dynamic>> weather;
   String city = "Moyna";
  double temp = 0;
  @override
  void initState() {
    super.initState();
    weather = getCurrentWeather();
  }
 
  Future<Map<String, dynamic>> getCurrentWeather() async {
    try {
     
      //http.get() makes a network request to the OpenWeatherMap API.
      final res = await http.get(
        Uri.parse(
          "https://api.openweathermap.org/data/2.5/forecast?q=$city&APPID=$openWeatherApiKey",
        ),
      );

      final data =jsonDecode (res.body);
      if (data['cod'] != '200') {
        throw 'An unexpected error';
      }
      return data;
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Color.fromARGB(255, 13, 14, 14),
      appBar: AppBar(
        // backgroundColor: Color.fromARGB(255, 13, 14, 14),
        centerTitle: true,
        title: const Text(
          'Weather App',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {
             setState(() {
              city='moyna';
               weather=getCurrentWeather();

             });
            },
            icon: const Icon(Icons.refresh),
          ),  
        ],
      ),
      body: SingleChildScrollView(
        child: FutureBuilder(
          future: weather,

          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return SizedBox(
                height: MediaQuery.of(context).size.height,
                child: const Center(
                  child: CircularProgressIndicator.adaptive(),
                ),
              );
            }

            if (snapshot.hasError) {
              return Text(snapshot.error.toString());
            }

            final data = snapshot.data!;
            final currentWeatherData = data['list'][0];
            final currentTemp = currentWeatherData['main']['temp'];
            final currentSky = currentWeatherData['weather'][0]['main'];
            final currentPressure = currentWeatherData['main']['pressure'];
            final currentWindspeed = currentWeatherData['wind']['speed'];
            final currentHumidity = currentWeatherData['main']['humidity'];
            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //main card
                  SizedBox(
                    width: double.infinity,
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 10,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),

                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              children: [
                                const SizedBox(height: 10),
                                Text(
                                  "$currentTemp K",
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 19),
                                Icon(
                                  currentSky == 'Clouds' || currentSky == 'Rain'
                                      ? Icons.cloud
                                      : Icons.sunny,
                                  size: 64,
                                ),
                                const SizedBox(height: 19),
                                Text(
                                  currentSky,
                                  style: TextStyle(fontSize: 20),
                                ),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // to maintain a gap between two placeholder
                  const SizedBox(height: 20),
                  const Text(
                    "Hourly Forecast",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),

                  //weather forecast card
                     SizedBox(
                  height: 120,
                  child: ListView.builder(
                    itemCount: 5,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final hourlyForecast = data['list'][index + 1];
                      final hourlySky =
                          data['list'][index + 1]['weather'][0]['main'];
                      final hourlyTemp =
                          hourlyForecast['main']['temp'].toString();
                      final time = DateTime.parse(hourlyForecast['dt_txt']);
                      return HourlyForecastItem(
                        time: DateFormat.j().format(time),
                        temp: hourlyTemp,
                        icon: hourlySky == 'Clouds' || hourlySky == 'Rain'
                            ? Icons.cloud
                            : Icons.sunny,
                      );
                    },
                  ),
                ),

                  const SizedBox(height: 20),
                  //additional information
                  const Text(
                    "Additional Information",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: Row(
                      children: [
                        ClipRRect(
                          child:SizedBox(
                            width: 110,
                            child: Column(
                              children: [
                                Icon(Icons.water_drop, size: 50),
                                const SizedBox(height: 5),
                                Text("Humidity"),
                                const SizedBox(height: 5),
                                Text(
                                  "$currentHumidity",
                                  style: TextStyle(fontSize: 19),
                                ),
                              ],
                            ),
                          ),
                        ),

                        ClipRRect(
                          child: SizedBox(
                            width: 110,
                            child: Column(
                              children: [
                                Icon(Icons.air, size: 50),
                                const SizedBox(height: 5),
                                Text("Wind speed"),
                                const SizedBox(height: 5),
                                Text(
                                  "$currentWindspeed",
                                  style: TextStyle(fontSize: 19),
                                ),
                              ],
                            ),
                          ),
                        ),
                        ClipRRect(
                          child: SizedBox(
                            width: 110,
                            child: Column(
                              children: [
                                Icon(Icons.beach_access, size: 50),
                                const SizedBox(height: 5),
                                Text("Pressure"),
                                const SizedBox(height: 5),
                                Text(
                                  "$currentPressure",
                                  style: TextStyle(fontSize: 19),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),



                  Padding(
  padding: const EdgeInsets.all(16.0),
  child: Row(
    children: [
      Expanded(
        child: TextField(
          controller: citycontroll,
          decoration: InputDecoration(
            hintText: "Enter city name",
            border: OutlineInputBorder(),
            suffixIcon: IconButton(
              icon: Icon(Icons.search),
              onPressed: () {
                setState(() {
                  city = citycontroll.text;
                 weather = getCurrentWeather();
                  
                });
              },
            ),
          ),
        ),
      ),
    ],
  ),
),

                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// class HourlyForecastItem extends StatelessWidget {
//   const HourlyForecastItem({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
               
                    
//                     child: Container(
//                       width: 100,
                      
//                       child: const Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Column(
//                           children: [
//                             Text("03:00",
//                             style: TextStyle(
//                               fontSize: 19,
//                               fontWeight: FontWeight.bold
//                             ),),
//                             const SizedBox(height: 8,),
//                             Icon(Icons.cloud,size: 40,),
//                               const SizedBox(height: 8,),
//                               Text("301.77"),
//                           ],
//                         ),
//                       ),
//                     ),
//                   );
//   }
// }