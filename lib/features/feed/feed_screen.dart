import 'package:digital_wallet/features/feed/viewModel/feed_view_model.dart';
import 'package:digital_wallet/features/feed/widgets/BalanceHeader.dart';
import 'package:digital_wallet/features/feed/widgets/ListViewWidget.dart';
import 'package:digital_wallet/features/feed/widgets/ToggleTransactionButton.dart';
import 'package:digital_wallet/features/feed/widgets/TransactionBadge.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';



class FeedScreen extends StatefulWidget {
  final FeedViewModel feedViewModel;

  const FeedScreen({super.key,
    required this.feedViewModel
  });
  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {


  bool _isPaused = false;
  @override
  void initState() {
    super.initState();
    widget.feedViewModel.loadFeeds();
  }
  void _togglePause() {
    setState(() {
      _isPaused = !_isPaused;
      if(_isPaused == false){
        widget.feedViewModel.reconnect();
      }else{
        widget.feedViewModel.pause();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,

      child: Scaffold(
        backgroundColor: const Color(0xFF0F2E25),
        body: SafeArea(
          bottom: false,
          child:
          Column(
              children: [
                Padding(
                padding: EdgeInsets.all(20),
                child:
                BalanceHeader(),
              ),
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Color(0xFFF4F6F5),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(20),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border(),
                              borderRadius: BorderRadius.vertical(),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  "Transactions",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TransactionBadge(paused: _isPaused),
                                Spacer(),
                                ToggleTransactionButton(
                                  active: _isPaused,
                                  voidCallback: _togglePause,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: ListviewWidget(feedViewModel:widget.feedViewModel)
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




