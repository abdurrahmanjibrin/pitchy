import '../models/academy_models.dart';

class AcademySeedData {
  static List<LearningUnit> get units => const [
        LearningUnit(
          id: 'unit_1',
          title: 'UNIT 1 — PITCHING FUNDAMENTALS',
          description: 'Memahami dasar-dasar pitching, tujuannya, dan elemen utama yang membuat audiens tertarik.',
          orderIndex: 1,
          isLocked: false,
        ),
        LearningUnit(
          id: 'unit_2',
          title: 'UNIT 2 — BUILD YOUR MESSAGE',
          description: 'Menyusun struktur pesan dari Opening Hook, Problem, Solution, UVP, hingga Call to Action.',
          orderIndex: 2,
          isLocked: false,
        ),
        LearningUnit(
          id: 'unit_3',
          title: 'UNIT 3 — KNOW YOUR AUDIENCE',
          description: 'Menyesuaikan gaya bahasa dan argumen untuk Investor, Dosen Penguji, maupun Calon Konsumen.',
          orderIndex: 3,
          isLocked: false,
        ),
        LearningUnit(
          id: 'unit_4',
          title: 'UNIT 4 — SPEAK WITH CONFIDENCE',
          description: 'Mengatur kecepatan bicara (WPM), mengurangi kata pengisi, serta melatih intonasi dan jeda.',
          orderIndex: 4,
          isLocked: false,
        ),
        LearningUnit(
          id: 'unit_5',
          title: 'UNIT 5 — BODY LANGUAGE',
          description: 'Menguasai postur ekspansif, gestur tangan di Strike Zone, kuda-kuda, dan orientasi kepala.',
          orderIndex: 5,
          isLocked: false,
        ),
        LearningUnit(
          id: 'unit_6',
          title: 'UNIT 6 — PERSUASIVE PITCHING',
          description: 'Teknik storytelling, membangun argumen kuat, bahasa persuasif, dan menangani pertanyaan sulit.',
          orderIndex: 6,
          isLocked: false,
        ),
        LearningUnit(
          id: 'unit_7',
          title: 'UNIT 7 — SPONTANEOUS PITCHING',
          description: 'Latihan berpikir cepat dengan kata wajib acak, tema mendadak, dan skenario audiens.',
          orderIndex: 7,
          isLocked: false,
        ),
        LearningUnit(
          id: 'unit_8',
          title: 'UNIT 8 — FINAL PITCH CHALLENGE',
          description: 'Simulasi pitching penuh dengan adaptasi audiens dan evaluasi komprehensif 3 Pilar AI.',
          orderIndex: 8,
          isLocked: false,
        ),
      ];

  static List<LearningLesson> get lessons => const [
        // UNIT 1
        LearningLesson(
          id: 'u1_l1',
          unitId: 'unit_1',
          title: 'What is Pitching?',
          description: 'Mengenal definisi pitching dan bedanya dengan presentasi biasa.',
          learningObjective: 'Memahami konsep dasar pitching sebagai penyampaian ide singkat yang mendorong aksi.',
          microLearningContent:
              'Pitching adalah penyampaian ide, produk, atau gagasan secara singkat, padat, dan persuasif dengan tujuan meyakinkan audiens agar mengambil keputusan tertentu.\n\n'
              'Berbeda dengan presentasi laporan biasa yang hanya memaparkan data, pitching berfokus pada:\n'
              '1. Masalah nyata yang dirasakan audiens.\n'
              '2. Solusi konkret yang kamu tawarkan.\n'
              '3. Nilai unik dan ajakan bertindak (Call to Action).',
          orderIndex: 1,
          estimatedDuration: 4,
          xpReward: 25,
        ),
        LearningLesson(
          id: 'u1_l2',
          unitId: 'unit_1',
          title: 'Purpose of Pitching',
          description: 'Menentukan tujuan utama sebelum mulai berbicara.',
          learningObjective: 'Mampu merumuskan satu tujuan jelas dalam setiap sesi pitching.',
          microLearningContent:
              'Setiap pitch harus memiliki satu tujuan utama (Goal). Apakah kamu ingin mendapatkan pendanaan investor, persetujuan dosen pembimbing, atau menarik pengguna pertama?\n\n'
              'Tanpa tujuan yang jelas, audiens akan bingung apa yang harus mereka lakukan setelah mendengar presentasimu.',
          orderIndex: 2,
          estimatedDuration: 4,
          xpReward: 25,
        ),
        LearningLesson(
          id: 'u1_l3',
          unitId: 'unit_1',
          title: 'Elements of a Good Pitch',
          description: '5 elemen wajib dalam pitching yang efektif.',
          learningObjective: 'Mengidentifikasi 5 elemen kunci: Hook, Problem, Solution, Value, dan CTA.',
          microLearningContent:
              'Sebuah pitch yang kuat selalu memuat 5 elemen inti:\n'
              '• Hook: Kalimat pembuka yang mencuri perhatian dalam 5 detik pertama.\n'
              '• Problem: Masalah spesifik yang relevan.\n'
              '• Solution: Cara kerja solusi yang ditawarkan.\n'
              '• Value: Mengapa solusi ini lebih baik.\n'
              '• CTA (Call to Action): Ajakan langkah berikutnya.',
          orderIndex: 3,
          estimatedDuration: 5,
          xpReward: 30,
        ),
        LearningLesson(
          id: 'u1_l4',
          unitId: 'unit_1',
          title: 'Mini Pitch Challenge',
          description: 'Praktik langsung memperkenalkan ide dalam 45 detik.',
          learningObjective: 'Mempraktikkan pitch singkat 45 detik dengan struktur Problem-Solution-CTA.',
          microLearningContent:
              'Saatnya menggabungkan semua yang sudah kamu pelajari di Unit 1!\n\n'
              'Dalam tantangan mini ini, kamu akan memperkenalkan ide aplikasi atau proyek kampus secara singkat dalam 45 detik. Pastikan masalah, solusi, dan ajakanmu terdengar jelas.',
          orderIndex: 4,
          estimatedDuration: 5,
          xpReward: 40,
        ),

        // UNIT 2
        LearningLesson(
          id: 'u2_l1',
          unitId: 'unit_2',
          title: 'Opening Hook',
          description: 'Teknik membuka pitch agar audiens langsung fokus.',
          learningObjective: 'Membuat kalimat pembuka yang menarik perhatian audiens di 5 detik awal.',
          microLearningContent:
              'Audiens menentukan apakah mereka akan mendengarkanmu dalam 5–10 detik pertama. Hindari pembukaan klise seperti "Selamat pagi, saya akan mempresentasikan...".\n\n'
              'Gunakan pertanyaan retoris, fakta mengejutkan, atau cerita singkat yang dekat dengan pengalaman audiens.',
          orderIndex: 1,
          estimatedDuration: 4,
          xpReward: 25,
        ),
        LearningLesson(
          id: 'u2_l2',
          unitId: 'unit_2',
          title: 'Problem & Solution',
          description: 'Menjelaskan masalah nyata dan solusi yang relevan.',
          learningObjective: 'Menyambungkan masalah spesifik dengan solusi yang tepat sasaran.',
          microLearningContent:
              'Solusi yang hebat tidak akan bernilai jika masalahnya tidak jelas. Jelaskan siapa yang mengalami masalah tersebut dan seberapa besar dampaknya, lalu tunjukkan bagaimana solusimu menyelesaikannya secara langsung.',
          orderIndex: 2,
          estimatedDuration: 4,
          xpReward: 25,
        ),
        LearningLesson(
          id: 'u2_l3',
          unitId: 'unit_2',
          title: 'UVP & Call to Action',
          description: 'Menonjolkan keunikan produk dan menutup dengan ajakan.',
          learningObjective: 'Merumuskan Unique Value Proposition dan Call to Action yang tegas.',
          microLearningContent:
              'Unique Value Proposition (UVP) menjawab pertanyaan: "Mengapa harus memilih solusimu dibanding yang lain?"\n\n'
              'Akhiri pitch dengan Call to Action (CTA) yang spesifik, misalnya mengajak audiens mencoba demo atau berdiskusi lebih lanjut.',
          orderIndex: 3,
          estimatedDuration: 5,
          xpReward: 30,
        ),

        // UNIT 3
        LearningLesson(
          id: 'u3_l1',
          unitId: 'unit_3',
          title: 'Understanding Your Audience',
          description: 'Mengenali profil dan kebutuhan audiens sebelum berbicara.',
          learningObjective: 'Menyesuaikan pesan pitching berdasarkan latar belakang audiens.',
          microLearningContent:
              'Satu pesan yang sama tidak cocok untuk semua orang. Investor fokus pada potensi pasar & profit, Dosen Penguji fokus pada metodologi & dampak ilmiah, sedangkan Konsumen fokus pada manfaat praktis.',
          orderIndex: 1,
          estimatedDuration: 4,
          xpReward: 30,
        ),
        LearningLesson(
          id: 'u3_l2',
          unitId: 'unit_3',
          title: 'Audience Adaptation Challenge',
          description: 'Praktik pitch disesuaikan dengan profil audiens tertentu.',
          learningObjective: 'Menyampaikan argumen yang relevan untuk dosen penguji atau investor.',
          microLearningContent:
              'Pada latihan ini, kamu akan mempraktikkan penyesuaian bahasa dan fokus argumen sesuai target audiens yang ditentukan.',
          orderIndex: 2,
          estimatedDuration: 5,
          xpReward: 40,
        ),

        // UNIT 4
        LearningLesson(
          id: 'u4_l1',
          unitId: 'unit_4',
          title: 'Speaking Pace & Filler Words',
          description: 'Mengatur tempo 100–160 WPM dan mengurangi kata pengisi.',
          learningObjective: 'Menjaga tempo bicara ideal dan meminimalkan kata pengisi (eee, emm, anu).',
          microLearningContent:
              'Kecepatan bicara ideal saat pitching adalah 100–160 kata per menit (WPM). Terlalu cepat membuat audiens lelah, terlalu lambat membuat bosan.\n\n'
              'Gantikan kata pengisi seperti "eee", "emm", atau "anu" dengan jeda hening sejenak (pause) agar kamu terdengar lebih tenang dan berwibawa.',
          orderIndex: 1,
          estimatedDuration: 5,
          xpReward: 35,
        ),

        // UNIT 5
        LearningLesson(
          id: 'u5_l1',
          unitId: 'unit_5',
          title: 'Posture & Strike Zone',
          description: 'Menggunakan postur terbuka dan gestur tangan di area dada–pinggang.',
          learningObjective: 'Mempraktikkan postur ekspansif dan gestur tangan di Strike Zone.',
          microLearningContent:
              'Riset komunikasi menunjukkan bahwa postur dada terbuka dan bahu tegap menurunkan hormon kortisol dan meningkatkan kepercayaan diri.\n\n'
              'Jaga agar kedua tanganmu terlihat dan bergerak alami di area "Strike Zone" (antara dada dan pinggang) untuk memperkuat penekanan poin penting.',
          orderIndex: 1,
          estimatedDuration: 5,
          xpReward: 35,
        ),

        // UNIT 6
        LearningLesson(
          id: 'u6_l1',
          unitId: 'unit_6',
          title: 'Storytelling & Persuasion',
          description: 'Membangun alur cerita yang menggugah emosi dan logika.',
          learningObjective: 'Menggunakan teknik storytelling untuk membuat pitch lebih persuasif.',
          microLearningContent:
              'Fakta memberi tahu, tetapi cerita menjual (Facts tell, stories sell). Awali dengan kisah nyata pengguna yang mengalami masalah, lalu tunjukkan perubahan positif setelah menggunakan solusimu.',
          orderIndex: 1,
          estimatedDuration: 5,
          xpReward: 35,
        ),

        // UNIT 7
        LearningLesson(
          id: 'u7_l1',
          unitId: 'unit_7',
          title: 'Quick Thinking Exercises',
          description: 'Berpikir cepat dan merangkai argumen spontan.',
          learningObjective: 'Mampu merangkai pitch terstruktur meskipun diberi topik mendadak.',
          microLearningContent:
              'Saat menghadapi pertanyaan mendadak atau topik acak, gunakan kerangka cepat PREP: Point (Poin utama) -> Reason (Alasan) -> Example (Contoh) -> Point (Penegasan ulang).',
          orderIndex: 1,
          estimatedDuration: 5,
          xpReward: 40,
        ),

        // UNIT 8
        LearningLesson(
          id: 'u8_l1',
          unitId: 'unit_8',
          title: 'Full Pitch Simulation',
          description: 'Simulasi pitching lengkap dengan evaluasi 3 Pilar AI.',
          learningObjective: 'Menyampaikan pitch lengkap berdurasi 90 detik dengan vokal, konten, dan bahasa tubuh optimal.',
          microLearningContent:
              'Ini adalah ujian akhir PITCHY Academy! Gabungkan struktur pesan yang tajam, tempo bicara ideal, bahasa tubuh terbuka, dan penyesuaian audiens dalam satu simulasi penuh.',
          orderIndex: 1,
          estimatedDuration: 7,
          xpReward: 60,
        ),
      ];

  static List<LessonQuestion> get questions {
    final List<LessonQuestion> list = [];

    void addQuestionsForLesson(String lessonId, List<LessonQuestion> qs) {
      list.addAll(qs);
    }

    // U1 L1: What is Pitching?
    addQuestionsForLesson('u1_l1', [
      const LessonQuestion(
        id: 'u1_l1_q1',
        lessonId: 'u1_l1',
        questionType: 'multiple_choice',
        questionText: 'Apa fokus utama dari sebuah pitching dibandingkan presentasi laporan biasa?',
        explanation: 'Pitching berfokus pada penyampaian ide secara singkat dan persuasif untuk meyakinkan audiens mengambil keputusan atau tindakan.',
        correctAnswer: 'Meyakinkan audiens dan mendorong aksi nyata',
        orderIndex: 1,
        options: [
          QuestionOption(id: 'u1_l1_q1_o1', questionId: 'u1_l1_q1', optionText: 'Membacakan seluruh data laporan secara rinci', isCorrect: false),
          QuestionOption(id: 'u1_l1_q1_o2', questionId: 'u1_l1_q1', optionText: 'Meyakinkan audiens dan mendorong aksi nyata', isCorrect: true),
          QuestionOption(id: 'u1_l1_q1_o3', questionId: 'u1_l1_q1', optionText: 'Menampilkan animasi slide sebanyak mungkin', isCorrect: false),
          QuestionOption(id: 'u1_l1_q1_o4', questionId: 'u1_l1_q1', optionText: 'Berbicara selama mungkin tanpa jeda', isCorrect: false),
        ],
      ),
      const LessonQuestion(
        id: 'u1_l1_q2',
        lessonId: 'u1_l1',
        questionType: 'fill_blank_select',
        questionText: 'Sebuah pitch yang baik harus menjelaskan masalah nyata dan menawarkan ____ yang relevan.',
        explanation: 'Masalah harus selalu dijawab dengan solusi konkret yang relevan bagi audiens.',
        correctAnswer: 'Solusi',
        orderIndex: 2,
        options: [
          QuestionOption(id: 'u1_l1_q2_o1', questionId: 'u1_l1_q2', optionText: 'Solusi', isCorrect: true),
          QuestionOption(id: 'u1_l1_q2_o2', questionId: 'u1_l1_q2', optionText: 'Dekorasi', isCorrect: false),
          QuestionOption(id: 'u1_l1_q2_o3', questionId: 'u1_l1_q2', optionText: 'Hiburan', isCorrect: false),
        ],
      ),
      const LessonQuestion(
        id: 'u1_l1_q3',
        lessonId: 'u1_l1',
        questionType: 'fill_blank_typing',
        questionText: 'CTA merupakan singkatan dari Call to ____.',
        explanation: 'Call to Action (CTA) adalah ajakan spesifik kepada audiens di akhir pitch.',
        correctAnswer: 'Action',
        acceptedAnswers: ['action', 'aksi'],
        orderIndex: 3,
      ),
      const LessonQuestion(
        id: 'u1_l1_q4',
        lessonId: 'u1_l1',
        questionType: 'multiple_choice',
        questionText: 'Manakah yang BUKAN merupakan ciri pitch yang efektif?',
        explanation: 'Pitch yang efektif harus singkat, jelas, dan fokus pada nilai utama, bukan bertele-tele.',
        correctAnswer: 'Bertele-tele tanpa tujuan jelas',
        orderIndex: 4,
        options: [
          QuestionOption(id: 'u1_l1_q4_o1', questionId: 'u1_l1_q4', optionText: 'Singkat dan padat', isCorrect: false),
          QuestionOption(id: 'u1_l1_q4_o2', questionId: 'u1_l1_q4', optionText: 'Bertele-tele tanpa tujuan jelas', isCorrect: true),
          QuestionOption(id: 'u1_l1_q4_o3', questionId: 'u1_l1_q4', optionText: 'Menjawab masalah audiens', isCorrect: false),
        ],
      ),
    ]);

    // Default 3-question template for remaining lessons so every lesson is playable end-to-end
    final otherLessons = lessons.where((l) => l.id != 'u1_l1').toList();
    for (final l in otherLessons) {
      addQuestionsForLesson(l.id, [
        LessonQuestion(
          id: '${l.id}_q1',
          lessonId: l.id,
          questionType: 'multiple_choice',
          questionText: 'Mengapa topik "${l.title}" penting dalam sebuah pitching?',
          explanation: l.learningObjective,
          correctAnswer: 'Membantu audiens memahami pesan utama dan meningkatkan persuasi',
          orderIndex: 1,
          options: [
            QuestionOption(id: '${l.id}_q1_o1', questionId: '${l.id}_q1', optionText: 'Membantu audiens memahami pesan utama dan meningkatkan persuasi', isCorrect: true),
            QuestionOption(id: '${l.id}_q1_o2', questionId: '${l.id}_q1', optionText: 'Hanya untuk memperpanjang durasi bicara', isCorrect: false),
            QuestionOption(id: '${l.id}_q1_o3', questionId: '${l.id}_q1', optionText: 'Agar pembicara tidak perlu berlatih', isCorrect: false),
          ],
        ),
        LessonQuestion(
          id: '${l.id}_q2',
          lessonId: l.id,
          questionType: 'fill_blank_select',
          questionText: 'Dalam menyampaikan "${l.title}", pembicara perlu menjaga kejelasan ____ agar audiens tetap fokus.',
          explanation: 'Pesan yang terstruktur dan jelas membuat audiens mudah mengikuti alur pitching.',
          correctAnswer: 'Pesan',
          orderIndex: 2,
          options: [
            QuestionOption(id: '${l.id}_q2_o1', questionId: '${l.id}_q2', optionText: 'Pesan', isCorrect: true),
            QuestionOption(id: '${l.id}_q2_o2', questionId: '${l.id}_q2', optionText: 'Warna baju', isCorrect: false),
            QuestionOption(id: '${l.id}_q2_o3', questionId: '${l.id}_q2', optionText: 'Suara bising', isCorrect: false),
          ],
        ),
        LessonQuestion(
          id: '${l.id}_q3',
          lessonId: l.id,
          questionType: 'fill_blank_typing',
          questionText: 'Kecepatan bicara ideal saat pitching berada di rentang 100–160 ____ per menit.',
          explanation: 'WPM (Words Per Minute / Kata Per Menit) adalah satuan pengukur kecepatan berbicara.',
          correctAnswer: 'kata',
          acceptedAnswers: ['kata', 'wpm', 'words'],
          orderIndex: 3,
        ),
      ]);
    }

    return list;
  }

  static List<SpeakingExercise> get speakingExercises => const [
        SpeakingExercise(
          id: 'ex_u1_l1',
          lessonId: 'u1_l1',
          title: 'Praktik Pitching Pengenalan Ide',
          instruction: 'Perkenalkan satu ide proyek atau aplikasi sederhana yang menyelesaikan masalah sehari-hari di kampus dalam 45 detik.',
          scenario: 'Kamu bertemu dosen atau teman di lorong kampus dan hanya punya 45 detik untuk menjelaskan idemu.',
          preparationDuration: 15,
          targetDuration: 45,
          evaluationRubric: 'Evaluasi kejelasan masalah yang diangkat, solusi yang ditawarkan, dan adanya ajakan (CTA) di akhir.',
        ),
        SpeakingExercise(
          id: 'ex_u1_l4',
          lessonId: 'u1_l4',
          title: 'Mini Pitch Challenge: Aplikasi Pengelolaan Sampah',
          instruction: 'Bayangkan kamu sedang menawarkan aplikasi pengelolaan sampah kepada dosen penguji. Jelaskan permasalahan, solusi, manfaat, dan ajakan pengembangan dalam waktu 45 detik.',
          scenario: 'Dosen Penguji Proyek Akhir / Hibah Kampus',
          preparationDuration: 20,
          targetDuration: 45,
          evaluationRubric: 'Evaluasi 4 aspek: 1) Masalah sampah yang jelas, 2) Solusi aplikasi, 3) Manfaat nyata bagi kampus/masyarakat, 4) Ajakan pengembangan (CTA) kepada dosen.',
        ),
        SpeakingExercise(
          id: 'ex_u3_l2',
          lessonId: 'u3_l2',
          title: 'Audience Adaptation Challenge',
          instruction: 'Jelaskan ide bisnismu kepada seorang Investor Modal Ventura. Fokuskan pada masalah pasar, nilai unik, dan potensi pertumbuhan dalam 60 detik.',
          scenario: 'Investor Modal Ventura (VC)',
          preparationDuration: 20,
          targetDuration: 60,
          evaluationRubric: 'Evaluasi kesesuaian bahasa untuk investor: Problem, Solution, Unique Value Proposition, Market/Business Value, Persuasiveness, dan Call to Action.',
        ),
        SpeakingExercise(
          id: 'ex_u8_l1',
          lessonId: 'u8_l1',
          title: 'Final Pitch Simulation',
          instruction: 'Sampaikan pitching lengkap dari Opening Hook, Problem, Solution, UVP, hingga Call to Action dalam 90 detik dengan intonasi dan bahasa tubuh terbaik.',
          scenario: 'Kompetisi Pitching Nasional / Demo Day',
          preparationDuration: 30,
          targetDuration: 90,
          evaluationRubric: 'Evaluasi menyeluruh: Hook pembuka, kejelasan struktur Problem-Solution-UVP, kelogisan transisi, kekuatan argumen persuasif, dan ketegasan CTA.',
        ),
      ];
}

