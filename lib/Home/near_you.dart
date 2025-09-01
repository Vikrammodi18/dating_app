import 'package:dating_app/core/app_color.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NearYou extends StatelessWidget {
  const NearYou({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: 10,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 20,
        childAspectRatio: 0.7,
      ),
      itemBuilder: (context, index) => InkWell(
        onTap: () {
          context.push('/profileDetails');
        },
        child: Card(
          elevation: 2,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20),
            // side: BorderSide.none,
          ),

          color: Colors.white,
          // elevation: 0.4,
          child: Column(
            children: [
              Expanded(
                //
                child: Image.network(
                  width: double.infinity,
                  fit: BoxFit.cover,
                  "https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fGZlbWFsZSUyMG1vZGVsfGVufDB8fDB8fHww",
                ),
              ),
              SizedBox(height: 8),
              Expanded(
                flex: 1,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Jenny, 23",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_rounded,
                            color: AppColor.cardText,
                            size: 14,
                          ),
                          Text(
                            "Indonesia",
                            style: TextStyle(color: AppColor.cardText),
                          ),
                        ],
                      ),
                      SizedBox(height: 3),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 27,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: Color(0xffFFEDED),
                              ),
                              onPressed: () {},
                              child: Icon(
                                size: 16,
                                Icons.favorite_rounded,
                                color: AppColor.secondaryColor,
                              ),
                            ),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              backgroundColor: Colors.white,
                            ),
                            onPressed: () {},
                            child: Text('👋'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
