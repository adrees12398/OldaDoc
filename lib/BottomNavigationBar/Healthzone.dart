import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart';
import 'package:oladoc/ApiIntegrationHealthScreen/ApiServices.dart';
import 'package:oladoc/Colors/AppColors.dart';
import 'package:oladoc/Colors/AppTextStyle.dart';
import 'package:oladoc/widgets/ListView.dart';
import '../ApiIntegrationHealthScreen/ModelClass.dart';

class HealthZone extends StatefulWidget {
  const HealthZone({super.key});

  @override
  State<HealthZone> createState() => _HealthZoneState();
}

class _HealthZoneState extends State<HealthZone> {
  //main list bna raha jo main future main data ayi ga leken isay baat main init kro ga
  // late Future<List<Article>> data;
    late  Future<List<Article>> data;
    // yaha main apiService ka object bna raha taky api k liye used krsaku
  // final ApiServices apiServices = ApiServices();
    final ApiServices apiServices = ApiServices();

    // yaha main isay init kro ga
  //  @override
  // void initState() {
  //   super.initState();
  //   data = apiServices.fetchHeadlines();
  // }
    @override
  void initState() {
      data = apiServices.fetchHeadlines();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryBlue,
        statusBarBrightness: Brightness.light,
      ),
    );
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            // TopBar
            Container(
              height: 60,
              padding: EdgeInsets.all(10),
              color: AppColors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Trending on oladoc", style: AppTextStyle.heading3),
                  ElevatedButton.icon(
                    onPressed: () {
                      myShowModelBottomSheet(context);
                    },
                    label: Text(
                      "category",
                      style: TextStyle(color: Colors.black),
                    ),
                    icon: Icon(Icons.category, color: Colors.black),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.heathZone,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 4),
            ListViewApp(),
            MyListView(),
          ],
        ),
      ),
    );
  }

  Widget MyListView() {
    return Expanded(
      // ✅ height issue solved
      // futurebuilder ik flutter widget hn jo async task i liye used huta ui per
       child: FutureBuilder<List<Article>>(
        //YAHA PER MAINY API KA FUTURE DIYA HN
        future: data,

        builder: (BuildContext context, AsyncSnapshot<List<Article>> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Videos are Empty"));
          }
          final data = snapshot.data!;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final artical = data[index];
              return Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
                margin: EdgeInsets.all(0),
                color: AppColors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     //image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(0),
                child: Builder(
                  builder: (_) {
                    if (artical.localImagePath != null &&
                        artical.localImagePath!.isNotEmpty &&
                        File(artical.localImagePath!).existsSync()) {
                      // ✅ Local image agar save hai aur file exist karti hai
                      return Image.file(
                        File(artical.localImagePath!),
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) {
                          return Image.asset(
                            'assets/images/logod.png',
                            height: 180,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          );
                        },
                      );
                    } else if (artical.urlToImage != null &&
                        artical.urlToImage!.isNotEmpty) {
                      // ✅ Online image agar URL available hai
                      return Image.network(
                        artical.urlToImage!,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) {
                          return Image.asset(
                            'assets/images/logod.png',
                            height: 180,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          );
                        },
                      );
                    } else {
                      // ✅ Fallback image
                      return Image.asset(
                        'assets/images/logod.png',
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      );
                    }
                  },
                )
                    ),
                    Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  artical.title ?? "no title",
                                  style: AppTextStyle.heading3,
                                ),
                              ),
                              Icon(Icons.share, size: 20, color: AppColors.black), // ✅ size fixed
                            ],
                          ),
                          SizedBox(height: 6),
                          Text(
                            "${artical.publishedAt} • ${artical.source}",
                            style: AppTextStyle.hintText,
                          ),
                        ],
                      ),
                    ),
                    //
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  void myShowModelBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(""),
                backgroundColor: AppColors.grey,
              ),
              title: Text("Brain Tumor"),
              trailing: ElevatedButton(
                onPressed: () {},
                child: Text("Follow+", style: AppTextStyle.heading3),
              ),
            ),
            ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(""),
                backgroundColor: AppColors.grey,
              ),
              title: Text("Brain Tumor"),
              trailing: ElevatedButton(
                onPressed: () {},
                child: Text("Follow+", style: AppTextStyle.heading3),
              ),
            ),
            ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(""),
                backgroundColor: AppColors.grey,
              ),
              title: Text("Brain Tumor"),
              trailing: ElevatedButton(
                onPressed: () {},
                child: Text("Follow+", style: AppTextStyle.heading3),
              ),
            ),
            ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(""),
                backgroundColor: AppColors.grey,
              ),
              title: Text("Brain Tumor"),
              trailing: ElevatedButton(
                onPressed: () {},
                child: Text("Follow+", style: AppTextStyle.heading3),
              ),
            ),
            ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(""),
                backgroundColor: AppColors.grey,
              ),
              title: Text("Brain Tumor"),
              trailing: ElevatedButton(
                onPressed: () {},
                child: Text("Follow+", style: AppTextStyle.heading3),
              ),
            ),
            ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(""),
                backgroundColor: AppColors.grey,
              ),
              title: Text("Brain Tumor"),
              trailing: ElevatedButton(
                onPressed: () {},
                child: Text("Follow+", style: AppTextStyle.heading3),
              ),
            ),
          ],
        );
      },
    );
  }
}


