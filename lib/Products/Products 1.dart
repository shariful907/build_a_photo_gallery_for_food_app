import 'package:build_a_photo_gallery/const/TextStyle.dart';
import 'package:flutter/material.dart';


class products_1 extends StatefulWidget {
  const products_1({super.key});

  @override
  State<products_1> createState() => _products_1State();
}

class _products_1State extends State<products_1> {

  double slidervalue = 1;
  int portion = 1;

  double basePrice = 9.99;

  void _incress (){
    setState(() {
      if (portion<5){
        portion ++;
      }
    });
  }

  void _decress(){
    setState(() {
      if (portion>1){
        portion -- ;
      }
    });
  }
  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Column(mainAxisAlignment: MainAxisAlignment.start,

              children: [

                ///Top Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.arrow_back_rounded),
                    IconButton(
                        icon: Icon(Icons.search),
                      onPressed: (){
                          showSearch(
                              context: context,
                              delegate: FoodSearch(),
                          );
                      },
                    )
                  ],
                ),

                SizedBox(height: 5,),

                ///Burger Image

                Center(
                  child: Hero(
                      tag: "Burger",
                      child: Image.asset(
                          "asset/Images/Product_1.png",
                      height: 354,
                      width: MediaQuery.sizeOf(context).width,)
                  ),
                ),
                
                SizedBox(height: 5,),

                Container(
                  alignment: Alignment.topLeft,
                  child: Text("Cheeseburger Wendy's Burger",
                    style: AppTextStyle.productHeadText25,
                  ),
                ),

                SizedBox(height: 5,),

                /// Rating and Time
                
                Row(
                  children: [
                    //SizedBox(height: 10,),
                    Icon(Icons.star, color: Colors.orange, size: 20,),
                    SizedBox(width: 5,),
                    Text("4.9",style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
                    SizedBox(width: 10,),
                    Text("-",style: TextStyle(fontSize:20),),
                    SizedBox(width: 10,),
                    Text("26 mins",style: AppTextStyle.timeleftText15,),
                  ],
                ),
                
                SizedBox(height: 10,),
                
                Flexible(
                  child: Container(
                    child: Text("The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection, it's topped with melted American cheese, crispy lettuce, ripe tomato, and crunchy pickles.",
                    style: AppTextStyle.discriptionText16,textAlign: TextAlign.justify,),
                  ),
                ),

                SizedBox(height: 20,),


                //Spicy and Portion Part
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        // The first child
                          height: 100,
                          child: Column(
                            children: [
                              Container(
                                alignment: Alignment.topLeft,
                                child: Text("Spicy",style: AppTextStyle.spicyText14,)
                              ),


                              Slider(
                                    value: slidervalue,
                                    min: 0,
                                    max: 4,
                                    divisions: 2,
                                    activeColor: Colors.red,
                                    inactiveColor: Colors.grey,
                                    onChanged: (newvalue){
                                    setState(() {
                                      slidervalue = newvalue;
                                    });
                                  }
                                ),

                              Container(
                                child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(child: Text("Mid",style: AppTextStyle.mildText12,)),
                                        Container(child: Text("Hot",style: AppTextStyle.hotText12,))
                                      ],
                                ),

                              ),
                            ],
                          )
                      ),
                    ),


                    SizedBox(width: 30,),
                    Expanded(
                      // The second child
                      child: Container(
                        height: 100,
                        child: Column(
                          children: [
                            Container(
                              alignment: Alignment.topLeft,
                              child: Text("Portion",style: AppTextStyle.portionText14,),),

                            SizedBox(height: 5,),

                            Container(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [

                                    Container(
                                      height: 40,
                                      width: 40,
                                      child: TextButton(
                                        onPressed: (){
                                          setState(() {
                                            _decress();
                                          });
                                        },
                                          child: Text("-",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),textAlign: TextAlign.center,),
                                        style: IconButton.styleFrom(
                                          backgroundColor: Colors.red,
                                          foregroundColor: Colors.white,
                                          padding: EdgeInsets.all(3),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(8 )
                                          )
                                        ),
                                      ),
                                    ),


                                    Container(child: Text('$portion',style: AppTextStyle.portionCountText18,),),


                                    Container(
                                      height: 40,
                                      width: 40,
                                      child: TextButton(
                                        onPressed: (){
                                          setState(() {
                                            _incress();
                                          });
                                        },
                                        child: Text("+",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),textAlign: TextAlign.center,),
                                        style: IconButton.styleFrom(
                                            backgroundColor: Colors.red,
                                            foregroundColor: Colors.white,
                                            padding: EdgeInsets.all(3),
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(8 )
                                            )
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                            ),
                          ],
                        )
                      ),
                    ),
                  ],
                ),


                //Price and Order Now Button
                Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        //Price Button
                        Container(
                          height: 70,
                          width: 104,
                          alignment: Alignment.center,
                          child: Text("\$${(basePrice * portion).toStringAsFixed(2)}",style: AppTextStyle.PriceTextW600white22,),
                          decoration: BoxDecoration(
                            color: Color(0xffEF2A39),
                            borderRadius: BorderRadius.circular(10)
                          ),
                        ),

                        // SizedBox(width: 20,),

                        //Order Now Button
                        Container(
                          height: 70,
                          width: 240,
                          child: TextButton(
                              onPressed: (){},
                              child: Text("Order Now",style: AppTextStyle.OrderNowTextW600white18,),
                            style: IconButton.styleFrom(
                                backgroundColor: Color(0xff3C2F2F),
                                foregroundColor: Color(0xffffffff),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)
                                )
                              ),
                          ),
                        ) 
                          
                      ],
                    )
                )


              ],
            ),
          )
      ),

    );
  }
}




//Search bar

class FoodSearch extends SearchDelegate{
  List foods = [
    "Burger",
    "Pizza",
    "Noodles",
    "Fries",
  ];

  //Clear Button
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(onPressed: (){
        query = "";
      },
          icon: Icon(Icons.clear))
    ];
  }


  //Back Button
  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
        onPressed: (){
          close(context, null);
        },
        icon: Icon(Icons.arrow_back_rounded)
    );
  }


  //Search Result
  @override
  Widget buildResults(BuildContext context) {
    final results = foods
    .where((food)=>food.toLowerCase().contains(query.toLowerCase()))
    .toList();

    return ListView.builder(
      itemCount: results.length,
        itemBuilder: (context, index){

        return ListTile(
          title: Text(results[index]),
        );
    },
    );
  }


  //Suggetions while Typing
  @override
  Widget buildSuggestions(BuildContext context) {

    final suggestions = foods
    .where((food)=>food.toLowerCase().contains(query.toLowerCase()))
    .toList();

    return ListView.builder(
      itemCount: suggestions.length,
        itemBuilder: (context, index){

          return ListTile(
            title: Text(suggestions[index]),
            onTap: (){
              query = suggestions[index];
              showResults(context);
            },
          );
        }
    );

  }
}
