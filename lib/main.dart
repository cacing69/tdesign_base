import 'package:flutter/material.dart';
import 'package:tdesign_base/router.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    TDThemeData theme = TDThemeData.defaultData();

    // var delegate = IntlResourceDelegate(context);

    return MaterialApp.router(
      locale: Locale("en"),
      title: 'Flutter Demo',
      // theme: ThemeData(
      //   // This is the theme of your application.
      //   //
      //   // TRY THIS: Try running your application with "flutter run". You'll see
      //   // the application has a purple toolbar. Then, without quitting the app,
      //   // try changing the seedColor in the colorScheme below to Colors.green
      //   // and then invoke "hot reload" (save your changes or press the "hot
      //   // reload" button in a Flutter-supported IDE, or press "r" if you used
      //   // the command line to start the app).
      //   //
      //   // Notice that the counter didn't reset back to zero; the application
      //   // state is not lost during the reload. To reset the state, use hot
      //   // restart instead.
      //   //
      //   // This works for code too, not just values: Most code changes can be
      //   // tested with just a hot reload.
      //   colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      // ),
      theme: ThemeData(
        extensions: [theme],
        colorScheme: ColorScheme.light(primary: theme.brandNormalColor),
      ),
      routerConfig: router,
    );
  }
}

// / Internationalization resource delegate
class EnglishResourceDelegate extends TDResourceDelegate {
  EnglishResourceDelegate(this.context);

  BuildContext context;

  /// Update context whenever it changes
  void updateContext(BuildContext context) {
    this.context = context;
  }

  @override
  String get cancel => "Cancel";

  @override
  String get confirm => "Confirm";

  @override
  String get april => "April";

  @override
  String get august => "August";

  @override
  String get back => "Back";

  @override
  String get badgeZero => "0";

  @override
  String get cascadeLabel => "cascadeLabel";

  @override
  String get close => "Close";

  @override
  String get completeRefresh => "Refresh complete";

  @override
  String get dateLabel => "";

  @override
  String get days => "Days";

  @override
  String get december => "December";

  @override
  String get end => "End";

  @override
  String get february => "February";

  @override
  String get friday => "Friday";

  @override
  String get hours => "Hours";

  @override
  String get january => "January";

  @override
  String get july => "July";

  @override
  String get june => "June";

  @override
  String get knew => "Known";

  @override
  String get loading => "Loading...";

  @override
  String get loadingWithPoint => "Loading...";

  @override
  String get march => "March";

  @override
  String get may => "May";

  @override
  String get milliseconds => "ms";

  @override
  String get minutes => "Minutes";

  @override
  String get monday => "Monday";

  @override
  String get monthLabel => "";

  @override
  String get notRated => "Not rated";

  @override
  String get november => "November";

  @override
  String get october => "October";

  @override
  String get open => "Open";

  @override
  String get other => "Other";

  @override
  String get pullToRefresh => "Pull to refresh";

  @override
  String get refreshing => "Refreshing...";

  @override
  String get releaseRefresh => "Release to refresh";

  @override
  String get reset => "Reset";

  @override
  String get saturday => "Saturday";

  @override
  String get seconds => "Seconds";

  @override
  String get september => "September";

  @override
  String get start => "Start";

  @override
  String get sunday => "Sunday";

  @override
  String get thursday => "Thursday";

  @override
  String get time => "Time";

  @override
  String get top => "Top";

  @override
  String get tuesday => "Tuesday";

  @override
  String get wednesday => "Wednesday";

  @override
  String get weeksLabel => "";

  @override
  String get year => "Year";

  @override
  String get yearLabel => "";
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    // setState(() {
    //   // This call to setState tells the Flutter framework that something has
    //   // changed in this State, which causes it to rerun the build method below
    //   // so that the display can reflect the updated values. If we changed
    //   // _counter without calling setState(), then the build method would not be
    //   // called again, and so nothing would appear to happen.
    //   _counter++;
    // });
    TDPicker.showDatePicker(
      context,
      title: 'Select Date',
      onConfirm: (selected) {
        // setState(() {
        //   selected_1 =
        //       '${selected['year'].toString().padLeft(4, '0')}-${selected['month'].toString().padLeft(2, '0')}-${selected['day'].toString().padLeft(2, '0')}';
        // });
        Navigator.of(context).pop();
      },
      dateStart: [1999, 01, 01],
      dateEnd: [2023, 12, 31],
      initialDate: [2012, 1, 1],
    );
  }

  @override
  Widget build(BuildContext context) {
    var delegate = EnglishResourceDelegate(context);

    TDTheme.setResourceBuilder(
      (context) => delegate..updateContext(context),
      needAlwaysBuild: true, // supaya update context setiap build
    );
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            SizedBox(height: 10),
            TDButton(
              text: 'Check',
              size: TDButtonSize.medium,
              type: TDButtonType.fill,
              shape: TDButtonShape.rectangle,
              theme: TDButtonTheme.light,
              onTap: () {
                // TDToast.showText('Check', context: context);
                TDMessage.showMessage(
                  context: context,
                  content: "Lorem ipsum dolor sit amet",
                  visible: true,
                  icon: true,
                  theme: MessageTheme.info,
                  duration: 3000,
                  closeBtn: true,
                  link: MessageLink(
                    name: '按钮',
                    uri: Uri.parse('www.example.com'),
                  ),
                  onCloseBtnClick: () {
                    // print('Close button clicked!');
                    TDToast.showText('onCloseBtnClick', context: context);
                  },
                  onDurationEnd: () {
                    debugPrint('message end');
                  },
                );
              },
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
