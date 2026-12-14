import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AquaDay',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        scaffoldBackgroundColor: const Color(0xFFEAF4FF),
      ),
      home: const WaterTrackerPage(),
    );
  }
}

class WaterTrackerPage extends StatefulWidget {
  const WaterTrackerPage({super.key});

  @override
  State<WaterTrackerPage> createState() => _WaterTrackerPageState();
}

class _WaterTrackerPageState extends State<WaterTrackerPage> {
  // Сколько стаканов выпито
  int glasses = 0;

  // Цель на день
  final int goal = 8;

  // Добавляем один стакан
  void addGlass() {
    if (glasses < 20) {
      setState(() {
        glasses = glasses + 1;
      });
    }
  }

  // Убираем один стакан (кнопка «−»)
  void removeGlass() {
    if (glasses > 0) {
      setState(() {
        glasses = glasses - 1;
      });
    }
  }

  // Сбрасываем счётчик
  void resetDay() {
    setState(() {
      glasses = 0;
    });
  }

  // Текст, который зависит от количества стаканов
  String get message {
    if (glasses == 0) {
      return 'Начни день со стакана воды 💧';
    } else if (glasses < goal) {
      return 'Осталось ${goal - glasses} стаканов до цели';
    } else if (glasses == goal) {
      return 'Цель выполнена! Ты молодец 🎉';
    } else {
      return 'Ты выпил больше цели. Отличная работа!';
    }
  }

  @override
  Widget build(BuildContext context) {
    // Считаем прогресс для полоски
    double progress = glasses / goal;
    if (progress > 1.0) {
      progress = 1.0;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('AquaDay — трекер воды'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.water_drop,
                  size: 72,
                  color: Colors.blue,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Мой водный баланс',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0D47A1),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Пей воду и отмечай каждый стакан',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withAlpha(38),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        '$glasses',
                        style: const TextStyle(
                          fontSize: 72,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      Text(
                        'из $goal стаканов',
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 14,
                          backgroundColor: Colors.blue.shade100,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Colors.blue,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Рисуем 8 капель: выпитые стаканы становятся синими
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: List.generate(goal, (index) {
                          return Icon(
                            Icons.water_drop,
                            size: 32,
                            color: index < glasses
                                ? Colors.blue
                                : Colors.blue.shade100,
                          );
                        }),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF0D47A1),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Кнопки «−» и «+»
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: removeGlass,
                        icon: const Icon(Icons.remove),
                        label: const Text('Убрать'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.blue,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: const BorderSide(color: Colors.blue),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: addGlass,
                        icon: const Icon(Icons.add),
                        label: const Text('Добавить'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: resetDay,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Сбросить день'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
