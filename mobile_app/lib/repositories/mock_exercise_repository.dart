import 'package:flutter/material.dart';
import '../models/exercise.dart';

class MockExerciseRepository extends ChangeNotifier {
  final List<Exercise> _exercises = const [
    Exercise(
      id: 'ex-01',
      title: 'Cone Slalom & Quick Touch Dribble',
      titleAr: 'المراوغة بين الأقماع واللمس السريع',
      titleTr: 'Kuka Slalom ve Hızlı Temaslı Top Sürme',
      category: 'Dribbling',
      categoryAr: 'المراوغة',
      categoryTr: 'Top Sürme',
      duration: '15 mins',
      durationAr: '15 دقيقة',
      durationTr: '15 dk',
      difficulty: 'Intermediate',
      difficultyAr: 'متوسط',
      difficultyTr: 'Orta',
      xpReward: 150,
      isCompleted: false,
      instructions: [
        'Set up 5 cones spaced 1 meter apart in a straight line.',
        'Use the inside and outside of your dominant foot to weave through.',
        'Maintain a low center of gravity and keep head up between touches.',
        'Sprint 5 meters after clearing the final cone.',
      ],
      instructionsAr: [
        'قم بإعداد 5 أقماع على مسافة 1 متر بين كل قمع بخط مستقيم.',
        'استخدم الجزء الداخلي والخارجي من قدمك الرئيسية للمرور بين الأقماع.',
        'حافظ على انخفاض مركز الثقل وارفع رأسك بين اللمسات.',
        'انطلق بسرعة 5 أمتار بعد تجاوز القمع الأخير.',
      ],
      instructionsTr: [
        'Düz bir hat üzerinde 1 metre arayla 5 kuka yerleştirin.',
        'Baskın ayağınızın içi ve dışıyla kukaların arasından geçin.',
        'Alçak ağırlık merkezinizi koruyun ve temaslar arasında başınızı dik tutun.',
        'Son kukayı geçtikten sonra 5 metre depar atın.',
      ],
      focusAreas: ['Ball Control', 'Agility', 'First Touch', 'Close Control'],
      focusAreasAr: [
        'التحكم بالكرة',
        'الرشاقة',
        'اللمسة الأولى',
        'التحكم الدقيق',
      ],
      focusAreasTr: ['Top Kontrolü', 'Çeviklik', 'İlk Temas', 'Yakın Kontrol'],
    ),
    Exercise(
      id: 'ex-02',
      title: 'Wall Pass & Turn Technique',
      titleAr: 'تمريرة الجدار وتقنية الدوران',
      titleTr: 'Duvar Pası ve Dönüş Tekniği',
      category: 'Passing',
      categoryAr: 'التمرير',
      categoryTr: 'Pas',
      duration: '12 mins',
      durationAr: '12 دقيقة',
      durationTr: '12 dk',
      difficulty: 'Beginner',
      difficultyAr: 'مبتدئ',
      difficultyTr: 'Başlangıç',
      xpReward: 100,
      isCompleted: true,
      instructions: [
        'Stand 3 meters away from a solid rebound wall.',
        'Pass firmly with your inside foot into the lower third of the wall.',
        'Control the rebound with your back foot and turn 180 degrees.',
        'Repeat 20 repetitions on each foot.',
      ],
      instructionsAr: [
        'قف على بعد 3 أمتار من جدار صلب.',
        'مرر بقوة بداخل القدم نحو الثلث السفلي من الجدار.',
        'استلم الكرة المرتدة بقدمك الخلفية ودر 180 درجة.',
        'كرر 20 تكرارًا لكل قدم.',
      ],
      instructionsTr: [
        'Düzgün bir rebound duvarından 3 metre uzakta durun.',
        'Ayağınızın içiyle duvarın alt üçte birine sert bir pas atın.',
        'Gelen topu arka ayağınızla kontrol edip 180 derece dönün.',
        'Her iki ayakla 20 tekrar yapın.',
      ],
      focusAreas: ['Passing Accuracy', 'Receiving Body Shape', 'Ambidexterity'],
      focusAreasAr: [
        'دقة التمرير',
        'وضع الجسم عند الاستلام',
        'استخدام القدمين',
      ],
      focusAreasTr: [
        'Pas İsabeti',
        'Top Alma Vücut Pozisyonu',
        'İki Ayağı Kullanma',
      ],
    ),
    Exercise(
      id: 'ex-03',
      title: 'Precision Corner Shot Drill',
      titleAr: 'تدريب التسديد الدقيق على الزوايا',
      titleTr: 'Hassas Köşe Şut Antrenmanı',
      category: 'Shooting',
      categoryAr: 'التسديد',
      categoryTr: 'Şut',
      duration: '20 mins',
      durationAr: '20 دقيقة',
      durationTr: '20 dk',
      difficulty: 'Advanced',
      difficultyAr: 'متقدم',
      difficultyTr: 'İleri',
      xpReward: 250,
      isCompleted: false,
      instructions: [
        'Position the ball at the edge of the 16-yard penalty box.',
        'Approach at a 45-degree angle.',
        'Strike through the middle of the ball aiming for the bottom corners.',
        'Follow through with your hips aligned to the target corner.',
      ],
      instructionsAr: [
        'ضع الكرة على حافة منطقة الجزاء.',
        'اقترب بزاوية 45 درجة.',
        'سدد منتصف الكرة مستهدفًا الزوايا السفلية.',
        'تابع التسديد مع توجيه الوركين نحو الزاوية المستهدفة.',
      ],
      instructionsTr: [
        'Topu ceza sahası çizgisinin üzerine koyun.',
        '45 derecelik bir açıyla yaklaşın.',
        'Topun ortasına vurarak alt köşeleri hedefleyin.',
        'Vuruş sonrası kalçalarınızı hedef köşeye doğru takip ettirin.',
      ],
      focusAreas: ['Shot Power', 'Target Selection', 'Body Placement'],
      focusAreasAr: ['قوة التسديد', 'تحديد الهدف', 'وضع الجسد'],
      focusAreasTr: ['Şut Gücü', 'Hedef Seçimi', 'Vücut Pozisyonu'],
    ),
    Exercise(
      id: 'ex-04',
      title: 'High-Intensity Shuttle Sprints',
      titleAr: 'انطلاقات مكوَكية عالية الشدة',
      titleTr: 'Yüksek Şiddetli Mekik Deparları',
      category: 'Fitness',
      categoryAr: 'اللياقة',
      categoryTr: 'Kondisyon',
      duration: '10 mins',
      durationAr: '10 دقيقة',
      durationTr: '10 dk',
      difficulty: 'Advanced',
      difficultyAr: 'متقدم',
      difficultyTr: 'İleri',
      xpReward: 180,
      isCompleted: false,
      instructions: [
        'Mark distances of 5m, 10m, and 15m from a baseline.',
        'Sprint to 5m, touch the ground, and sprint back to baseline.',
        'Immediately repeat to 10m and 15m markers.',
        'Rest 60 seconds between 4 sets.',
      ],
      instructionsAr: [
        'حدد مسافات 5م و10م و15م من خط البداية.',
        'انطلق بسرعة إلى 5م، المس الأرض، وعد إلى خط البداية.',
        'كرر ذلك فورًا إلى علامتي 10م و15م.',
        'استرح 60 ثانية بين 4 مجموعات.',
      ],
      instructionsTr: [
        'Başlangıç çizgisinden 5m, 10m ve 15m mesafeleri işaretleyin.',
        '5m noktasına depar atın, yere dokunun ve başlangıca dönün.',
        'Hemen 10m ve 15m işaretlerine tekrarlayın.',
        '4 set arasında 60 saniye dinlenin.',
      ],
      focusAreas: ['Stamina', 'Acceleration', 'Anaerobic Endurance'],
      focusAreasAr: ['التحمل', 'التسارع', 'التحمل اللاهوائي'],
      focusAreasTr: ['Dayanıklılık', 'Hızlanma', 'Anaerobik Dayanıklılık'],
    ),
  ];

  List<Exercise> get exercises => List.unmodifiable(_exercises);

  Exercise? getById(String id) {
    try {
      return _exercises.firstWhere((e) => e.id == id);
    } catch (_) {
      return _exercises.first;
    }
  }
}
