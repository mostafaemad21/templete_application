import 'package:flutter/material.dart';
import 'Place.dart';
import 'PlaceDetailPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedContinent = 'القاهرة';

  List<Place> getFilteredPlaces() {
    return places.where((p) => p.city == selectedContinent).toList();
  }

  @override
  Widget build(BuildContext context) {
    List<Place> filteredPlaces = getFilteredPlaces();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'مرحبا، مصطفى',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'تقدر تحدد مكان رحلتك المفضلة',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),

                  const CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage('assets/imgs/istockphoto-1223671392-612x612.jpg'),
                  )
                ],
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: const [
                          Icon(Icons.search, color: Colors.grey),
                          SizedBox(width: 10),
                          Text('بحث', style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.tune, color: Colors.white),
                  ),
                ],
              ),

              const SizedBox(height: 25),
              const Text(
                'اختار مدينتك المفضلة',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 15),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildCityChip('القاهرة'),
                    _buildCityChip('الإسكندرية'),
                    _buildCityChip('الأقصر'),
                    _buildCityChip('أسوان'),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: filteredPlaces.isEmpty
                    ? const Center(
                        child: Text('No places found', style: TextStyle(color: Colors.grey)),
                      )
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: filteredPlaces.length,
                        itemBuilder: (context, index) {
                          return _buildPlaceCard(filteredPlaces[index]);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // SECTION — Widgets

  Widget _buildCityChip(String city) {
    bool selected = selectedContinent == city;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedContinent = city;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.black : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          city,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceCard(Place place) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PlaceDetailPage(place: place)),
        );
      },
      child: Container(
        width: 280,
        margin: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(place.image),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text('${place.city}, ${place.governorate}',
                  style: const TextStyle(color: Colors.white70)),
              Text(place.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
