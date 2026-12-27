import 'package:flutter/material.dart';
import 'package:hoho_skin/app.dart';

void main() => runApp(const PhoneFrame(child: HohoApp()));

class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.child});
  final Widget child;

  static const _screen = Size(390, 844);

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.ltr,
        child: ColoredBox(
          color: const Color(0xFFE6DCCB),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: FittedBox(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(58),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(46),
                    child: SizedBox.fromSize(
                      size: _screen,
                      child: Stack(
                        children: [
                          MediaQuery(
                            data: const MediaQueryData(
                              size: _screen,
                              devicePixelRatio: 3,
                              padding: EdgeInsets.only(top: 47, bottom: 34),
                              viewPadding: EdgeInsets.only(top: 47, bottom: 34),
                            ),
                            child: child,
                          ),
                          Positioned(
                            top: 10,
                            left: 135,
                            child: Container(
                              width: 120,
                              height: 34,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
}