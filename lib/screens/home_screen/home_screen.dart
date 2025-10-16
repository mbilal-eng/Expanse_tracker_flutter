import 'package:expanse_tracker/constant/app_colors.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopAppBar(),
              SizedBox(height: 16),
              _buildInfoCard(context),
              SizedBox(height: 16),
              _buildIncomeSection(),
              SizedBox(height: 16),
              _buildExpanseSection(),
              SizedBox(height: 20),

            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopAppBar() {
    return Row(
      children: [
        Image.asset("assets/images/emoji.png", height: 40, width: 40),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hello, Ben",
              style: TextStyle(
                color: AppColors.kBlackColor,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              "Let's manage Your Budget",
              style: TextStyle(
                color: AppColors.kGreyColor,
                fontWeight: FontWeight.w300,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoCard(BuildContext context){
    return Container(
      padding: EdgeInsets.all(14.0),
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.2,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.kPrimaryGreen,
      ),
      child: Column(
        children: [
          // Top Side
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Available Balance",
                    style: TextStyle(
                      color: AppColors.kWhiteColor,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    "\$80000",
                    style: TextStyle(
                      color: AppColors.kWhiteColor,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: AppColors.kWhiteColor,
                ),
                child: Row(
                  children: [
                    Icon(Icons.calendar_today, size: 18),
                    SizedBox(width: 5),
                    Text(
                      "Oct 10 2025",
                      style: TextStyle(
                        color: AppColors.kBlackColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Spacer(),
          // Bottom Side
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Income
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Income",
                    style: TextStyle(
                      color: AppColors.kWhiteColor,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    "\$120000",
                    style: TextStyle(
                      color: AppColors.kWhiteColor,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              // Expanse
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Expanse",
                    style: TextStyle(
                      color: AppColors.kWhiteColor,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    "\$40000",
                    style: TextStyle(
                      color: AppColors.kWhiteColor,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCustomListTile(IconData icon, String title){
    return ListTile(
      shape: Border.all(
        width: 1,
        color: AppColors.kGreyColor.withAlpha(80),
      ),
      leading: Container(
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: AppColors.kGreyColor.withAlpha(30),
        ),
        child: Icon(icon),
      ),
      title: Text(title, style: TextStyle(fontSize: 18,fontWeight: FontWeight.w700),),
      trailing: Icon(Icons.add),
    );
  }

  Widget _buildIncomeSection(){
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Income",style: TextStyle(color: AppColors.kBlackColor,fontSize: 22,fontWeight: FontWeight.w700),),
        SizedBox(height: 8),
        _buildCustomListTile(Icons.wallet, "Deposits"),
        SizedBox(height: 8),
        _buildCustomListTile(Icons.savings, "Savings"),
        SizedBox(height: 8),
        _buildCustomListTile(Icons.monetization_on_outlined, "Salary"),
      ],
    );
  }

  Widget _buildExpanseSection(){
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Expanse",style: TextStyle(color: AppColors.kBlackColor,fontSize: 22,fontWeight: FontWeight.w700),),
        SizedBox(height: 8),
        _buildCustomListTile(Icons.file_present, "Utilities"),
        SizedBox(height: 8),
        _buildCustomListTile(Icons.shopping_cart, "Grocery"),
        SizedBox(height: 8),
        _buildCustomListTile(Icons.home_outlined, "Rent"),
        SizedBox(height: 8),
        _buildCustomListTile(Icons.fireplace, "Fuel"),
        SizedBox(height: 8),
        _buildCustomListTile(Icons.car_repair, "Travel"),
      ],
    );
  }
}
