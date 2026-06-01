import 'package:antway/screens/store.dart';
import 'package:antway/services/ProfileService.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:solar_icons/solar_icons.dart';

class ProgressProfileBar extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _ProgressProfileBarState();
}

class _ProgressProfileBarState extends State {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            child: CircleAvatar(
              radius: 22,
              backgroundImage: const NetworkImage("https://i.pinimg.com/236x/14/cf/8d/14cf8d9576e01f87a886162c2dfdd3bc.jpg"),
              backgroundColor: Colors.transparent,
            ),
          ),
          Container(
            child: Consumer<ProfileService>(
              builder: (context, profile, child) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/coin.png",
                          width: 20,
                        ),
                        const SizedBox(width: 4,),
                        Text(
                          profile.coins.toString(),
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Colors.black
                          ),
                        )
                      ],
                    ),
                    const SizedBox(width: 14,),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/gem.png",
                          width: 20,
                        ),
                        const SizedBox(width: 4,),
                        Text(
                          profile.gems.toString(),
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Colors.black
                          ),
                        )
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const StorePage()),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F1F1),
                borderRadius: BorderRadius.circular(999)
              ),
              child: const Center(
                child: Icon(
                    SolarIconsBold.shop,
                    size: 25,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}