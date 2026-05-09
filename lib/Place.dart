import 'package:flutter/material.dart';


class Place {
  final String name;
  final String city;
  final String governorate;
  final String image;
  final String description;
  final double rating;
  final int reviews;
  final double lat;  
  final double lng;   

  Place({
    required this.name,
    required this.city,
    required this.governorate,
    required this.image,
    required this.description,
    required this.rating,
    required this.reviews,
    required this.lat,
    required this.lng,
  });
}



List<Place> places = [
  Place(
    name: 'الأهرامات',
    city: 'القاهرة',
    governorate: 'الجيزة',
    rating: 5.0,
    reviews: 143,
    image: 'assets/imgs/الاهرمات.jpeg',
    description: ' اهرامات الجيزة هي مجموعة من الهياكل الضخمة التي بنيت كمقابر للملوك والملكات في مصر القديمة. ',
    lat: 29.9792,
    lng: 31.1342,
  ),
  Place(
    name: 'قلعة قايتباي',
    city: 'الإسكندرية',
    governorate: 'الجيزة',
    rating: 4.9,
    reviews: 256,
    image: 'assets/imgs/قلعة قايتباي بالإسكندرية.jpeg',
    description: 'قلعة قايتباي هي قلعة تاريخية تقع في الإسكندرية، مصر.',
    lat: 31.2135,
    lng: 29.8853,
  ),
  Place(
    name: 'الكرنك',
    city: 'الأقصر',
    governorate: 'الاقصر',
    rating: 4.8,
    reviews: 532,
    image: 'assets/imgs/معبد الكرنك بالاقصر في مصر 🇪🇬.jpeg',
    description: 'مجمع الكرنك هو موقع أثري ضخم في الأقصر، مصر.',
    lat: 25.7188,
    lng: 32.6573,
  ),
  Place(
    name: 'أبو سمبل',
    city: 'أسوان',
    governorate: 'أسوان',
    rating: 4.7,
    reviews: 892,
    image: 'assets/imgs/TWO MASISIVE ROCK TEMPS ABU SIMBEL TEMPLE AND NEFERTARI TEMPLE AND LAKE NASSER_ THE TEMPELS WERE CARVED OUT OF TWIN MOUNTAIN SIDE DURING THE REGN OF PHAROH RAMSES THE II_.jpeg',
    description: 'معبد أبو سمبل هو معبدان صخريان يقعان في أسوان، مصر.',
    lat: 22.3372,
    lng: 31.6258,
  ),
  Place(
    name: 'الغردقة',
    city: 'البحر الأحمر',
    governorate: 'البحر الأحمر',
    rating: 4.9,
    reviews: 445,
    image: 'assets/imgs/الغردقة_ مصر.jpeg',
    description: 'الغردقة هي مدينة سياحية تقع على ساحل البحر الأحمر في مصر.',
    lat: 27.2579,
    lng: 33.8116,
  ),
  
];