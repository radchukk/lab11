import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    // Ініціалізуємо Provider для доступу до моделі з усього додатку
    ChangeNotifierProvider(
      create: (context) => BorderRadiusModel(),
      child: const MyApp(),
    ),
  );
}

// --- MODEL ---
class BorderRadiusModel with ChangeNotifier {
  double _topLeft = 0.0;
  double _topRight = 0.0;
  double _bottomLeft = 0.0;
  double _bottomRight = 0.0;

  double get topLeft => _topLeft;
  double get topRight => _topRight;
  double get bottomLeft => _bottomLeft;
  double get bottomRight => _bottomRight;

  void setTopLeft(double value) {
    _topLeft = value;
    notifyListeners(); // Сповіщаємо слухачів про оновлення UI
  }

  void setTopRight(double value) {
    _topRight = value;
    notifyListeners();
  }

  void setBottomLeft(double value) {
    _bottomLeft = value;
    notifyListeners();
  }

  void setBottomRight(double value) {
    _bottomRight = value;
    notifyListeners();
  }
}

// --- MAIN APP ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 11 Provider',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lab 11: Provider"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple[100],
      ),
      body: const Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlueContainerWidget(),
            SizedBox(height: 50),
            SlidersSectionWidget(),
          ],
        ),
      ),
    );
  }
}

// --- CONTAINER WIDGET ---
class BlueContainerWidget extends StatelessWidget {
  const BlueContainerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // watch - підписуємось на зміни моделі (перемальовуємо віджет при змінах)
    final model = context.watch<BorderRadiusModel>();

    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(model.topLeft),
          topRight: Radius.circular(model.topRight),
          bottomLeft: Radius.circular(model.bottomLeft),
          bottomRight: Radius.circular(model.bottomRight),
        ),
      ),
    );
  }
}

// --- SLIDERS WIDGET ---
class SlidersSectionWidget extends StatelessWidget {
  const SlidersSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<BorderRadiusModel>();

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildControl(
                label: "TL",
                value: model.topLeft,
                // read - використовуємо для виклику функцій (без підписки на зміни)
                onChanged: (val) => context.read<BorderRadiusModel>().setTopLeft(val),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _buildControl(
                label: "TR",
                value: model.topRight,
                onChanged: (val) => context.read<BorderRadiusModel>().setTopRight(val),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: _buildControl(
                label: "BL",
                value: model.bottomLeft,
                onChanged: (val) => context.read<BorderRadiusModel>().setBottomLeft(val),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _buildControl(
                label: "BR",
                value: model.bottomRight,
                onChanged: (val) => context.read<BorderRadiusModel>().setBottomRight(val),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildControl({
    required String label,
    required double value,
    required Function(double) onChanged,
  }) {
    return Column(
      children: [
        Text(
          "$label: ${value.toStringAsFixed(2)}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Slider(
          value: value,
          min: 0,
          max: 75,
          activeColor: Colors.deepPurple,
          thumbColor: Colors.deepPurple,
          onChanged: onChanged,
        ),
      ],
    );
  }
}