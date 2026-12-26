import 'package:digital_wallet/features/send_money/send_money.dart';
import 'package:flutter/material.dart';
import 'package:digital_wallet/constants/AppColors.dart';

class BalanceHeader extends StatelessWidget {
  // final VoidCallback onNavigate;
  const BalanceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Received in this feed',
            style: TextStyle(color: AppColors.surface, fontSize: 25),
          ),
          const Text.rich(
            TextSpan(
              text: '1,483.75',
              style: TextStyle(
                color: AppColors.surface,
                fontSize: 40,
                fontWeight: FontWeight.w700,
              ),
              children: [
                TextSpan(
                  text: ' EGP',
                  style: TextStyle(
                    color: AppColors.mutedOnGreen,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) =>  SendMoney(),
                ),
              );
            },
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              backgroundColor: Colors.white,
              foregroundColor: Colors.green,
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text('Send money',style: TextStyle(color:Colors.black),),
          ),
        ],
      ),
    );
  }
}
