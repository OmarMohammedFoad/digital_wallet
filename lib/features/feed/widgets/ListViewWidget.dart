import 'package:digital_wallet/constants/AppColors.dart';
import 'package:digital_wallet/features/feed/model/FeedModel.dart';
import 'package:digital_wallet/features/feed/viewModel/feed_view_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:digital_wallet/constants/items.dart';
import 'package:flutter/material.dart';

class ListviewWidget extends StatelessWidget {
 final FeedViewModel feedViewModel;
 const  ListviewWidget({
    super.key,
    required this.feedViewModel
});
 @override
  Widget build(BuildContext context) {

    return  ListenableBuilder(listenable: feedViewModel, builder: (context,_){
      if(feedViewModel.isLoading){
        return const Center(child: CupertinoActivityIndicator(),);
      }
      if (feedViewModel.errorMessage != null){
        return Center(child:
          Text(feedViewModel.errorMessage.toString(),style: TextStyle(color: Colors.red),),
          );
      }
      return  ListView.separated(

        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        itemCount: feedViewModel.feeds.length,
        separatorBuilder: (context, index) =>
        const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final item = feedViewModel.feeds[index];
          return Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.reference,
                        style: const TextStyle(
                          color: AppColors.ink,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.date??"",
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  item.amount,
                  style: const TextStyle(
                    color: AppColors.positive,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        },
      );
    });
  }
}