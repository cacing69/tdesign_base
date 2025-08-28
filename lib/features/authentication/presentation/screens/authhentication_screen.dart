import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:tdesign_base/router.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';

class AuthhenticationScreen extends HookWidget {
  const AuthhenticationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Gunakan useTabController untuk mengelola TabController
    final TabController tabController = useTabController(initialLength: 2);

    final TextEditingController usernameController = useTextEditingController();
    final TextEditingController passwordController = useTextEditingController();

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: TDNavBar(
          title: 'Authentication',
          useDefaultBack: false,
          rightBarItems: [TDNavBarItem(icon: Icons.more_vert)],
        ),
      ),
      body: Column(
        children: [
          TDTabBar(
            // onTap: (e) {
            //   debugPrint("Tab yang dipilih: $e");
            // },
            tabs: const [
              TDTab(text: "Login"),
              TDTab(text: "Register"),
            ],
            outlineType: TDTabBarOutlineType.card,
            controller: tabController,
            backgroundColor: Colors.white,
            showIndicator: true,
          ),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: [
                      Gap(50),
                      TDInput(
                        leftLabel: 'Username',
                        // type: TDInputType.cardStyle,
                        // cardStyle: TDCardStyle.topTextWithBlueBorder,
                        // width: MediaQuery.of(context).size.width - 32,
                        cardStyleTopText: 'Username',
                        controller: usernameController,
                        hintText: 'Type your username',
                        rightBtn: Icon(
                          TDIcons.error_circle_filled,
                          color: TDTheme.of(context).fontGyColor3,
                        ),
                        onBtnTap: () {
                          TDToast.showText('点击右侧按钮', context: context);
                        },
                        onChanged: (text) {
                          // setState(() {});
                        },
                        onClearTap: () {
                          usernameController.clear();
                          // setState(() {});
                        },
                      ),
                      Gap(10),
                      TDInput(
                        obscureText: true,
                        leftLabel: 'Password',
                        additionInfo: '错误提示说明',
                        additionInfoColor: TDTheme.of(context).errorColor6,
                        // type: TDInputType.twoLine,
                        cardStyle: TDCardStyle.topText,
                        // width: MediaQuery.of(context).size.width - 32,
                        // cardStyleTopText: 'Username',
                        controller: passwordController,
                        hintText: 'Type your password',
                        rightBtn: Icon(
                          TDIcons.error_circle_filled,
                          color: TDTheme.of(context).fontGyColor3,
                        ),
                        onBtnTap: () {
                          TDToast.showText('点击右侧按钮', context: context);
                        },
                        onChanged: (text) {
                          // setState(() {});
                        },
                        onClearTap: () {
                          passwordController.clear();
                          // setState(() {});
                        },
                      ),
                      Gap(10),
                      // TDInput(
                      //   // labelWidget: Text("OK"),
                      //   obscureText: true,
                      //   type: TDInputType.cardStyle,
                      //   cardStyle: TDCardStyle.topText,
                      //   // width: MediaQuery.of(context).size.width - 32,
                      //   cardStyleTopText: 'Password',
                      //   controller: passwordController,
                      //   hintText: 'Type a password',
                      //   rightBtn: Icon(
                      //     TDIcons.error_circle_filled,
                      //     color: TDTheme.of(context).fontGyColor3,
                      //   ),
                      //   onBtnTap: () {
                      //     TDToast.showText('点击右侧按钮', context: context);
                      //   },
                      //   onChanged: (text) {
                      //     // setState(() {});
                      //   },
                      //   onClearTap: () {
                      //     usernameController.clear();
                      //     // setState(() {});
                      //   },
                      // ),
                      Gap(10),
                      TDButton(
                        text: 'Login',
                        size: TDButtonSize.medium,
                        type: TDButtonType.fill,
                        shape: TDButtonShape.rectangle,
                        theme: TDButtonTheme.primary,
                        isBlock: true,
                        onTap: () {
                          context.goNamed(RouteName.home.name);
                          // TDToast.showText('Check', context: context)
                          // TDToast.showText('Check', context: context);
                          // TDMessage.showMessage(
                          //   context: context,
                          //   content: "Lorem ipsum dolor sit amet",
                          //   visible: true,
                          //   icon: true,
                          //   theme: MessageTheme.info,
                          //   duration: 3000,
                          //   closeBtn: true,
                          //   link: MessageLink(
                          //     name: '按钮',
                          //     uri: Uri.parse('www.example.com'),
                          //   ),
                          //   onCloseBtnClick: () {
                          //     // print('Close button clicked!');
                          //     TDToast.showText(
                          //       'onCloseBtnClick',
                          //       context: context,
                          //     );
                          //   },
                          //   onDurationEnd: () {
                          //     debugPrint('message end');
                          //   },
                          // );
                        },
                      ),
                    ],
                  ),
                ),
                Column(children: [Gap(50), Text("Register")]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
