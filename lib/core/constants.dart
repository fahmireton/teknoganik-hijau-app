const String kWaUrl = 'https://wa.me/601111992347';

const List<Map<String, dynamic>> kOffices = [
  {
    'name': 'Ibu Pejabat (Melaka)',
    'address': 'SP 245, Jalan Dimensi 1, Taman Dimensi, 78000 Alor Gajah, Melaka.',
    'phones': ['06-556 6554', '+60 11-1199 2347', '+60 13-645 5425'],
  },
  {
    'name': 'Kota Kinabalu, Sabah',
    'address':
        'Lot 16, Lrg Sri Juta 3, Taman Sri Juta Ph 3, Lrg Kepayan 2, Jalan Kepayan Kobusak, Penampang 88200 Kota Kinabalu, Sabah.',
    'phones': ['+60 18-211 7579'],
  },
  {
    'name': 'Kuching, Sarawak',
    'address':
        'Lorong Keranji 1, No. 1341, L 8312, Jalan Keranji, 93350, Tabuan Jaya, Kuching, Sarawak.',
    'phones': ['+60 11-1282 1685'],
  },
];

const List<Map<String, dynamic>> kProducts = [
  {'id': 'combo-attack', 'name': 'Combo Attack Organic Pesticide', 'price': 'RM75.00 – RM170.00', 'variants': true, 'img': 'assets/images/prod-combo-attack.png'},
  {'id': 'pg-microb', 'name': 'PG - Microb PowerGRO', 'price': 'RM35.00 – RM180.00', 'variants': true, 'img': 'assets/images/prod-pg-microb.jpg'},
  {'id': 'power-wetting', 'name': 'Power Attack Organic Wetting Agent', 'price': 'RM50.00 – RM95.00', 'variants': true, 'img': 'assets/images/prod-wetting.jpg'},
  {'id': 'power-pesticide', 'name': 'Power Attack Organic Pesticide', 'price': 'RM50.00 – RM95.00', 'variants': true, 'img': 'assets/images/prod-pesticide.jpg'},
  {'id': 'atoz', 'name': 'Baja AtoZ (1 KG)', 'price': 'RM35.00', 'variants': false, 'img': 'assets/images/prod-atoz.jpg'},
  {'id': 'mistgro', 'name': 'MistGRO Booster (500ML)', 'price': 'RM35.00', 'variants': false, 'img': 'assets/images/prod-mistgro.jpg'},
  {'id': 'combo-mistgro', 'name': 'Combo MistGRO + Baja AtoZ', 'price': 'RM60.00 – RM75.00', 'variants': true, 'img': 'assets/images/prod-combo-mistgro.jpg'},
];

const List<Map<String, dynamic>> kAgents = [
  {
    'state': 'Selangor',
    'agents': [
      {'name': 'Zamaruddin Bin Beran', 'area': 'Dengkil', 'whatsapp': '60126232344', 'email': 'florazazzynursery@gmail.com', 'address': 'No 44-1 Jalan Cybervalley 1b/1, Cybervalley Commercial Center, 43800 Dengkil'},
      {'name': 'Saipul Nizam B. Ibrahim', 'area': 'Hulu Langat', 'whatsapp': '60126439950', 'email': 'alog80@icloud.com', 'address': 'No42 jalan besar bt18, pekan bt18, 43100 Hulu Langat'},
      {'name': 'Rosli Bin Zaini', 'area': 'Batu Arang', 'whatsapp': '60122429934', 'email': 'rosliskpa3@gmail.com', 'address': 'NO 8 Jalan KP 5/8B, Kota Puteri 48100 Batu Arang'},
      {'name': 'Raimee Ahmad', 'area': 'Hulu Langat', 'whatsapp': '60193186161', 'email': 'syrabasri94@gmail.com', 'address': '15 Laman Kesuma Jalan Pinggiran Delima Batu 14, 43100 Hulu Langat'},
      {'name': 'Norhamazi Bin Abu Kassim', 'area': 'Ijok', 'whatsapp': '60104015079', 'email': 'mizikassim90@gmail.com', 'address': 'LOT 1409 LORONG ORKID, BATU 7 IJOK 45600 BESTARI JAYA'},
      {'name': 'Ngadnan b. Hj. Abd Ghani', 'area': 'Banting', 'whatsapp': '60133399660', 'email': 'ngadnandhamdani@gmail.com', 'address': 'No.3, Lot 1884, Jln Aman, Kg. Labohan Dagang, 42700 Banting'},
      {'name': 'Mustafa Kamal Bin Jamel', 'area': 'Sri Kembangan', 'whatsapp': '60177841726', 'address': 'Lot 153 Komplek Pasar Borong Selangor, 43300 Sri Kembangan'},
      {'name': 'Muhammad Aminuddin', 'area': 'Kajang', 'whatsapp': '60123710517', 'email': 'amien0101@yahoo.com', 'address': 'No.6, Jalan Sutera 2/3, Taman Sutera Kajang, 43000 Kajang'},
      {'name': 'Mahrom Bin Maulani', 'area': 'Tanjong Karang', 'whatsapp': '60126171162', 'address': 'Lot 3540 Blok I Sawah, 45500 Tanjong Karang'},
      {'name': 'Khairulazli Bin Miswan', 'area': 'Kuala Kubu Bharu', 'whatsapp': '60194609904', 'email': 'alpharich96@gmail.com', 'address': 'No.60 Jalan Temenggong Felda Sungai Tengi 44010 Kuala Kubu Bharu'},
      {'name': 'Encik Hamid Bin Yahya', 'area': 'Kapar Klang', 'whatsapp': '60123837339', 'address': 'Lot 9294 batu 8 1/2 kampung, perepat, jalan perepat 16, 42200 Kapar Klang'},
      {'name': 'Arehari Agri Enterprise', 'area': 'Rawang', 'whatsapp': '60172602116', 'email': 'atie850926@gmail.com', 'address': 'No 11, Jalan Hijau 1/4, Blok 26, Bandar Tasik Puteri, 48020 Rawang'},
      {'name': 'Niangs Resources Sdn Bhd', 'area': 'Bandar Bukit Puchong', 'whatsapp': '60192889767', 'email': 'niangs.resources@gmail.com', 'address': 'No 49 Jalan Bp 7/2, Bandar Bukit Puchong, 47120 Puchong'},
      {'name': 'Mohd Redzuan Bin Zakaria', 'area': 'Sungai Besar', 'whatsapp': '60193982269', 'email': 'redzuanzweberkat@gmail.com', 'address': 'Lot 10210 Jalan Smka Simpang 5, 45300 Sungai Besar'},
      {'name': 'Ibrahim Yahaya', 'area': 'Petaling Jaya', 'whatsapp': '60193104039', 'email': 'ibrhmyahaya0206@gmail.com', 'address': 'No 4 Jalan Cecawi 6/15, Kota Damansara, 47810 Petaling Jaya'},
      {'name': 'Abdul Kadir Bin Niang', 'area': 'Bandar Bukit Puchong', 'whatsapp': '60192889767', 'address': 'No 49 Jalan Bp 7/2 Bandar Bukit Puchong, 47120 Puchong'},
    ],
  },
  {
    'state': 'Johor',
    'agents': [
      {'name': 'Norli Binti Ahmad', 'area': 'Batu Pahat', 'whatsapp': '60127698036', 'email': 'nourlieahmad68@gmail.com', 'address': 'No 29, Jalan Satu, Taman Simpang Lima, 83020 Batu Pahat'},
      {'name': 'Mohd Haron Bin Hasan', 'area': 'Batu Pahat', 'whatsapp': '60197294878', 'email': 'safiyyah.nbsmart@gmail.com'},
      {'name': 'Kai – Hwaa Cheong Agriculture', 'area': 'Johor Bahru', 'whatsapp': '60146293558', 'email': 'ckaeloh@gmail.com'},
      {'name': 'Chong Weng Kent', 'area': 'Mersing', 'whatsapp': '60109090921', 'email': 'latinzkent119@gmail.com', 'address': 'No 84, Jalan Nakhoda, Mersing Kecil, 86800 Mersing'},
      {'name': 'Bahari Bin Thalib', 'area': 'Labis', 'whatsapp': '601119138960', 'email': 'bahari_thalib@gmail.com', 'address': 'No 1134, Blok 6, Jalan Kenanga 3, Felda Maokil 1, 85300 Labis'},
      {'name': 'Ahmad Bin Rosmin', 'area': 'Segamat', 'whatsapp': '60105046631', 'email': 'ahmadrosmin77@gmail.com'},
      {'name': 'Abd Aziz Bin Sanusi', 'area': 'Skudai', 'whatsapp': '60197112929', 'email': 'azizpro2@yahoo.com', 'address': 'No 2 Jalan Pulai Perdana 9/4, Taman Sri Pulai Perdana, 81110 Skudai'},
      {'name': 'Yusoff bin Othman', 'area': 'Chenor', 'whatsapp': '60199891571', 'email': 'ckaeloh@gmail.com'},
    ],
  },
  {
    'state': 'Pahang',
    'agents': [
      {'name': 'Siti Mariam Binti Sulong', 'area': 'Kuantan', 'whatsapp': '601139008747', 'email': 'sitimariamsulong11@gmail.com'},
      {'name': 'Rosnah Harun', 'area': 'Jerantut', 'whatsapp': '60123003876', 'email': 'rosnahharun210@gmail.com', 'address': 'Kampung Perlok Ulu Cheka, 27030 Jerantut'},
      {'name': 'Ramli Bin Majid', 'area': 'Felda Tembangau', 'address': 'No 238 Felda Tembangau 1, 28200 Bera'},
      {'name': 'Muhammad Faizal Bin Maulud', 'area': 'Maran', 'whatsapp': '60162295542', 'email': 'powergro.barat@gmail.com', 'address': 'No 33 Jalan Tti 2, Taman Teras Indah, 26500 Maran'},
      {'name': 'M. Razi Bin Putih', 'area': 'Chini', 'whatsapp': '60199269962', 'address': 'Kampung Batu Gong Jalan Chini 26600 Pekan'},
      {'name': 'Ibeahim Bin Mat', 'area': 'Triang', 'whatsapp': '60176676675', 'email': 'sabarina.teknoganikhijau@gmail.com', 'address': '257 Felda Sungai Kemahal, 28320 Triang'},
      {'name': 'Farizal Bin Mohamad', 'area': 'Pekan', 'whatsapp': '60148727604', 'email': 'globeresources2u@gmail.com', 'address': 'No 94, Lorong Seri Pandan 7, Taman Seri Pandan, 26680 Pekan'},
      {'name': 'Amh Agro Enterprise', 'area': 'Jerantut', 'whatsapp': '601116860678', 'email': 'nafiez78@gmail.com', 'address': 'No 3, Kedai Lknp, Pekan Mela, Jerantut, 27010 Pahang'},
    ],
  },
  {
    'state': 'Perak',
    'agents': [
      {'name': 'Ngo Kiew Hwa', 'area': 'Ayer Tawar', 'whatsapp': '60108450303', 'email': 'safiyyah.nbsmart@gmail.com', 'address': 'No 18, Lorong Jaya 2/1, Taman Ayer Tawar Jaya 2, 32400 Ayer Tawar'},
      {'name': 'Naraiyanan A/L Balakrishnan', 'area': 'Ipoh', 'whatsapp': '60162081762', 'email': 'stp3003@gmail.com', 'address': 'No 83 Persiaran Pinggir Rapat 7, Taman Saikat, 31350 Ipoh'},
      {'name': 'Marzuki bin Shai Hone', 'area': 'Sungai Sumun', 'whatsapp': '601113225514', 'email': 'marzuki086383@gmail.com'},
      {'name': 'Ibrahim Bin Endot', 'area': 'Parit Buntar', 'whatsapp': '60165555709', 'email': 'princessmaht@gmail.com', 'address': 'Km 12 Kampung Baru Layang-Layang, 32800 Parit Buntar'},
      {'name': 'Hock Heng Company', 'area': 'Pantai Remis', 'whatsapp': '60189501167', 'email': 'gcbeh1520@gmail.com', 'address': '82, Taman Bintang 1, Fasa 1, 34900 Pantai Remis'},
      {'name': 'W&L Sawit Enterprise', 'area': 'Beruas', 'whatsapp': '60104613990', 'email': 'lynn11251988@gmail.com', 'address': 'Lot 6015, Jalan Parit, 32700 Beruas'},
    ],
  },
  {
    'state': 'Pulau Pinang',
    'agents': [
      {'name': 'Tan Hock Soon', 'area': 'Nibong Tebal', 'whatsapp': '60124253953', 'email': 'tanhocksoon6063@gmail.com', 'address': '53 Lebuh Belatuk, Taman Belatuk, 14300 Nibong Tebal'},
      {'name': 'Mohd Hariz Bin Abdul Razak', 'area': 'Kepala Batas', 'whatsapp': '60143053978', 'address': '3595 Jalan Bawah, 13100 Penaga, Pulau Pinang'},
    ],
  },
  {
    'state': 'Kedah',
    'agents': [
      {'name': 'Sharif Bin Jasin', 'area': 'Jitra', 'whatsapp': '60125596247', 'email': 'mr.sharifjasin@gmail.com', 'address': 'Batu 20 1/2 Jalan Kodiang 06000 Jitra'},
      {'name': 'Khairul Azhari Bin Haji Abd Majid', 'area': 'Serdang', 'whatsapp': '60197294878', 'email': 'safiyyah.nbsmart@gmail.com'},
      {'name': 'Hasbullah Bin Saadon', 'area': 'Pokok Sena', 'whatsapp': '60127557327', 'email': 'hasbullahsaadon70@gmail.com', 'address': 'No 45 Kg Nnawa 06400 Pokok Sena'},
      {'name': 'Che Di Bin Basirah', 'area': 'Langkawi', 'whatsapp': '60174040622', 'email': 'myrashafeera95@gmail.com', 'address': 'No 96 Kampung Kuala Temonyong 07000 Langkawi'},
      {'name': 'Azhari Bin Shaaban', 'area': 'Bedong (Daerah Yan)', 'whatsapp': '60194774707', 'email': 'absazhari@gmail.com', 'address': 'F736 Kg Kubang Bemban Bujang 08100 Bedong'},
    ],
  },
  {
    'state': 'Terengganu',
    'agents': [
      {'name': 'Tengku Sabaring Tg Hussin', 'area': 'Setiu', 'whatsapp': '601137598151', 'address': 'Lot 3020 Bukit Kemudu Bandar Permaisuri 22100 Setiu'},
      {'name': 'Mohd Azmi Bin Rahim', 'area': 'Setiu', 'whatsapp': '601139008747', 'address': '180 Felda Kerteh Lima 23300 Ketengah Jaya'},
      {'name': 'Mohd Amer Bin Zakaria Mazli', 'area': 'Cabang Tiga Gerong', 'whatsapp': '601134542255', 'address': 'Lot 1579 Cabang Tiga Gerong Palekbang 16040 Tumpat'},
      {'name': 'Dahari Bin Jusoh', 'area': 'Kuala Berang', 'whatsapp': '60139264282', 'email': 'jusohdahari@gmail.com'},
    ],
  },
  {
    'state': 'Negeri Sembilan',
    'agents': [
      {'name': 'Tuan Hamizi', 'area': 'Rembau', 'whatsapp': '60132179881', 'email': 'myrashafeera95@gmail.com', 'address': 'PT 442 Kg Perigi Jernih 71300 Rembau'},
      {'name': 'Ratna Devi Tina Shuib', 'area': 'Bahau', 'whatsapp': '60193087992', 'email': 'ratnadevi260681@gmail.com', 'address': 'No. 18 Kg. Padang Lalang 72100 Bahau'},
      {'name': 'Mohamad Fozi Bin Md Zain', 'area': 'Jempol', 'whatsapp': '60196611134', 'address': '67-D Batu 36 1/2 Jalan Bahau-Batu Kikir 72100 Bahau'},
      {'name': 'Koperasi Unit Perladangan, Astana Raja', 'area': 'Rembau', 'whatsapp': '60149108526', 'email': 'koopar2023@gmail.com', 'address': 'Lot 1098 Kg Bukit Serajin Astana Raja 71350 Rembau'},
    ],
  },
  {
    'state': 'Melaka',
    'agents': [
      {'name': 'Ng Choon We', 'area': 'Bukit Rambai', 'whatsapp': '60129858567', 'email': 'sitisafura8888@gmail.com'},
      {'name': 'Mohammad Kalam Bin Yunus', 'area': 'Durian Tunggal', 'whatsapp': '60173130044', 'email': 'kalamyunus90@gmail.com', 'address': 'DT 2364 Jalan Bukit Tambun Perdana 76100 Durian Tunggal'},
      {'name': 'Mohamad Bin Balok', 'area': 'Masjid Tanah', 'whatsapp': '60126903385', 'email': 'matbalok@yahoo.com.my', 'address': 'Lot 1076 Jalan Haji Harun Solok Duku 78300 Masjid Tanah'},
      {'name': 'Koperasi Teknoganik Hijau Melaka Berhad', 'area': 'Lendu', 'whatsapp': '601111992347', 'email': 'koperasiteknohijaumelakaberhad@gmail.com', 'address': 'SP 243 Jalan Dimensi 1 Taman Dimensi 78000 Alor Gajah'},
      {'name': 'Koperasi Mukim Air Tawar', 'area': 'Pasir Puteh', 'whatsapp': '60197783831', 'email': 'inputpertaniankomat@gmail.com', 'address': 'SP 243 Jalan Dimensi 1 Taman Dimensi 78000 Alor Gajah'},
    ],
  },
  {
    'state': 'Sabah',
    'agents': [
      {'name': 'Rapilin Idos', 'area': 'Ranau', 'whatsapp': '60178399686', 'email': 'ralphids82@gmail.com'},
      {'name': 'MJF Gemilang Enterprise', 'area': 'Keningau', 'whatsapp': '60148733407', 'email': 'fazran_minin@yahoo.com', 'address': 'Kg. Bayangan Taman Harmoni 89008 Keningau Sabah'},
      {'name': 'Lee Sock Hui', 'area': 'Kota Marudu', 'whatsapp': '60128572918', 'email': '0128672918abc@gmail.com'},
      {'name': 'Aiman Firdaus', 'area': 'Semporna', 'whatsapp': '601133608334', 'email': 'ismaildarkman8345@yahoo.com', 'address': 'No 2916 Kg Pertemuan Tg Kapor Jln Tg Kapor Semporna 91308'},
    ],
  },
  {
    'state': 'Sarawak',
    'agents': [
      {'name': 'Manding Anggat', 'area': 'Kabong', 'whatsapp': '60198886848', 'email': 'mandinganggat56@gmail.com', 'address': 'No. 5 Simpang Engkabang Jalan Nyabor 94650 Kabong'},
      {'name': 'Jemali bin Abang Pawi', 'area': 'Pusa', 'whatsapp': '601129905312', 'email': 'jemali78.jleementerprise@gmail.com', 'address': 'A-146 Kampung Tengah Tuie 94950 Pusa'},
      {'name': 'Cahaya Timegah Sdn. Bhd.', 'area': 'Roban', 'whatsapp': '601129340065', 'email': 'cahaya.timegah@gmail.com', 'address': 'Visca Trading Lot 70 Sg Belachan 95300 Roban'},
      {'name': 'Abg. Hassimsah bin Haji Abg. Zainal', 'area': 'Kuching', 'whatsapp': '60145919600', 'email': 'kedaibajaagrolife@gmail.com', 'address': 'Kedai Baja Agrolife Taman Lee Ling 93050 Kuching'},
      {'name': 'Abdillah Bin Majid', 'area': 'Sri Aman', 'whatsapp': '60198369260', 'email': 'powergrohqkotakinabalusabah@gmail.com', 'address': 'No. 32 Kampung Hilir Bakong 95000 Sri Aman'},
    ],
  },
];

// Product sizes + descriptions (from website)
const List<Map<String, dynamic>> kProductDetails = [
  {
    'id': 'combo-attack',
    'desc': 'Gabungan organic pesticide dan organic wetting agent untuk pencegahan dan kawalan serangga serta penyakit secara menyeluruh dan lebih efektif.',
    'usage': '5mL–10mL + 1L air, sembur 1–2 minggu sekali.',
    'sizes': [
      {'label': '1 Liter', 'price': 75},
      {'label': '4 Liter', 'price': 170},
    ],
  },
  {
    'id': 'pg-microb',
    'desc': 'Gabungan bahan organik daripada tumbuhan, buahan dan hasil laut. 100% Bebas baja haiwan. Mengandungi teknologi mikrobiologi — mampu merangsang penyerapan nutrien dan membaiki keadaan tanah.',
    'usage': '5mL–10mL + 1L air, sembur 1–2 minggu sekali.',
    'sizes': [
      {'label': '500 mL', 'price': 35},
      {'label': '1 Liter', 'price': 50},
      {'label': '4 Liter', 'price': 180},
    ],
  },
  {
    'id': 'power-wetting',
    'desc': 'Gabungan ekstrak lemon dan minyak sayuran. Agen pelekat yang efektif untuk keberkesanan racun perosak secara menyeluruh dan mengurangkan kebergantungan baja kimia.',
    'usage': '5mL–10mL + 1L air, sembur 1–2 minggu sekali.',
    'sizes': [
      {'label': '1 Liter', 'price': 50},
      {'label': '4 Liter', 'price': 95},
    ],
  },
  {
    'id': 'power-pesticide',
    'desc': 'Gabungan ekstrak serai wangi, belerang dan garam organik. Mengawal serangan kulat dan penyakit bawaan tanah serta membunuh serangga. Konsep dualisme — juga boleh menjadi nutrien tambahan.',
    'usage': '5mL–10mL + 1L air, sembur 1–2 minggu sekali.',
    'sizes': [
      {'label': '1 Liter', 'price': 50},
      {'label': '4 Liter', 'price': 95},
    ],
  },
  {
    'id': 'atoz',
    'desc': 'Gabungan bahan organik dan koloni mikrob yang baik bagi memperbaiki struktur dan kesuburan tanah. Mengekalkan kelembapan tanah serta merangsang penyerapan nutrien.',
    'usage': '30g–50g mengikut jenis dan usia tanaman.',
    'sizes': [
      {'label': '1 kg', 'price': 35},
    ],
  },
  {
    'id': 'mistgro',
    'desc': 'Mengandungi bahan organik dan campuran seaweed. Gabungan makronutrien dan mikronutrien. Meningkatkan daya tahan pokok kepada serangga dan penyakit.',
    'usage': 'Sembur pada tanaman secara menyeluruh, 1–2 minggu sekali.',
    'sizes': [
      {'label': '500 mL', 'price': 35},
    ],
  },
  {
    'id': 'combo-mistgro',
    'desc': 'Gabungan MistGRO Booster dan Baja AtoZ bagi mencapai kadar pertumbuhan yang lebih optimum dan meningkatkan keberkesanan penggunaan.',
    'usage': 'Ikut arahan setiap produk dalam set.',
    'sizes': [
      {'label': 'Set 1 (MistGRO 500mL + AtoZ 1kg)', 'price': 60},
      {'label': 'Set 2 (MistGRO 500mL × 2 + AtoZ 1kg)', 'price': 75},
      {'label': 'Set 3 (MistGRO 500mL + AtoZ 1kg × 2)', 'price': 75},
    ],
  },
];

// Real testimonials from website ("Apa Kata Mereka?")
const List<Map<String, dynamic>> kTestimonials = [
  {
    'name': 'Ali',
    'role': 'Petani Durian & Pisang',
    'crop': 'Durian',
    'rating': 5,
    'text': 'Saya baru mula menanam durian dan pisang, dan perkhidmatan konsultasi yang diberikan sangat membantu. Mereka memberikan panduan yang jelas mengenai cara terbaik untuk menjaga tanaman saya. Kini, tanaman saya semakin subur dan hasilnya sangat memuaskan!',
  },
  {
    'name': 'Siti',
    'role': 'Pengusaha Ladang Pisang',
    'crop': 'Buah-buahan',
    'rating': 5,
    'text': 'Saya tidak tahu cara memulakan ladang durian dan pisang saya, tetapi selepas menggunakan khidmat tanaman yang ditawarkan, proses penanaman jadi lebih mudah. Mereka menyediakan semua yang saya perlukan, dari penyediaan tapak hingga penjagaan tanaman.',
  },
  {
    'name': 'Razak',
    'role': 'Pengusaha Padi',
    'crop': 'Padi',
    'rating': 5,
    'text': 'Penggunaan drone untuk memantau ladang padi saya adalah langkah yang tepat. Teknologi ini memudahkan saya mengesan masalah dalam ladang dengan cepat dan tepat, serta menyembur baja dan racun dengan lebih efisien. Hasilnya, produktiviti ladang saya meningkat!',
  },
  {
    'name': 'Encik Faizal',
    'role': 'Peladang Sawit, Pahang',
    'crop': 'Sawit',
    'rating': 5,
    'text': 'Selepas pakai PowerGRO untuk ladang sawit saya, masalah perosak berkurangan dengan ketara. Produk organik, tapi sangat berkesan. Hasil buah sawit pun meningkat musim ini.',
  },
  {
    'name': 'Puan Haslinda',
    'role': 'Petani Sayur-sayuran',
    'crop': 'Sayur-sayuran',
    'rating': 5,
    'text': 'PG-Microb PowerGRO membantu ladang sayur saya sangat banyak. Dalam masa 3 minggu sudah nampak perbezaan ketara — daun lebih hijau, akar lebih kuat dan hasil pun lebih banyak.',
  },
];

// Real FAQs from website ("Soalan Lazim")
const List<Map<String, String>> kFaqs = [
  {
    'q': 'Baja PowerGRO sesuai untuk tanaman jenis apa?',
    'a': 'PowerGRO merupakan baja organik yang berasaskan tumbuhan dan hidupan laut yang mana sesuai digunakan bagi semua jenis tanaman mengikut kadar yang disarankan.',
  },
  {
    'q': 'Berapa lama tempoh perubahan selepas menggunakan baja PowerGRO?',
    'a': 'Seawal 2 minggu penggunaan mengikut jenis dan usia tanaman.',
  },
  {
    'q': 'Berapakah sukatan perlu digunakan untuk semburan 1 pokok?',
    'a': 'Anggaran semburan baja 5mL – 20mL mengikut usia dan jenis tanaman.',
  },
  {
    'q': 'Bolehkah baja PowerGRO digunakan secara berlebihan pada tanaman?',
    'a': 'Boleh. Baja ini bersifat organik, kadar penggunaan yang berlebihan tidak akan menjejaskan tanaman. Namun kadar penggunaan yang optimum secara berkala adalah disarankan bagi meningkatkan kualiti.',
  },
  {
    'q': 'Berapakah sukatan yang digunakan bagi campuran baja PowerGRO?',
    'a': '2.5 mL baja untuk setiap 1 liter air bebas klorin.',
  },
  {
    'q': 'Adakah baja PowerGRO sesuai untuk pokok yang baru ditanam?',
    'a': 'Baja PowerGRO boleh digunakan di peringkat semaian anak benih. Rendaman benih juga boleh dilakukan semalaman bagi meningkatkan kadar percambahan anak benih.',
  },
  {
    'q': 'Berapa kali seminggu kena sembur di pokok?',
    'a': 'Seminggu sekali sahaja.',
  },
  {
    'q': 'Adakah baja PowerGRO selamat untuk tanaman makanan?',
    'a': 'Ya, tanaman seperti sayuran berdaun juga boleh menggunakan baja ini kerana ia tidak akan meninggalkan kesan yang berbahaya pada hasil tanaman.',
  },
  {
    'q': 'Bagaimanakah cara menyimpan baja supaya tahan lama?',
    'a': 'Simpan baja pada suhu bilik dan kering. Pastikan baja ditutup rapat bagi mengelakkan pengaruh luar.',
  },
  {
    'q': 'Adakah baja PowerGRO boleh digunakan bagi media tanaman berbeza?',
    'a': 'Selain media tanah, baja PowerGRO juga boleh digunakan bagi sistem tanaman fertigasi dan hidroponik.',
  },
  {
    'q': 'Bilakah masa yang terbaik untuk menyembur baja PowerGRO?',
    'a': 'Pada awal pagi dan lewat petang.',
  },
];

const List<Map<String, String>> kBlogPosts = [
  {'title': 'Baja NPK vs Baja Organik: Mana Lebih Baik untuk Tanaman Anda?', 'date': '15 Jun 2026', 'img': 'assets/images/blog-npk.jpg'},
  {'title': 'Kenapa Baja Padi Tidak Menjadi? Punca & Penyelesaian', 'date': '10 Jun 2026', 'img': 'assets/images/blog-padi-gagal.jpg'},
  {'title': 'Meningkatkan Hasil Buah Sawit Dengan PowerGRO', 'date': '05 Jun 2026', 'img': 'assets/images/blog-buah-sawit.jpg'},
  {'title': 'Pilihan Racun Serangga untuk Rumah & Ladang: Kelebihan, Risiko & Tips Selamat', 'date': '12 Nov 2025', 'img': 'assets/images/blog-insect.jpg'},
  {'title': 'Cara Guna Penggalak Akar untuk Pertumbuhan Tanaman Lebih Pantas', 'date': '05 Nov 2025', 'img': 'assets/images/blog-root.jpg'},
  {'title': 'Daun Kuning: Punca, Cara Rawatan & Produk Terbaik Untuk Pulihkan Tanaman', 'date': '28 Okt 2025', 'img': 'assets/images/blog-yellow-leaf.jpg'},
  {'title': 'Cara Suburkan Tanah Supaya Tanaman Lebih Sihat', 'date': '20 Okt 2025', 'img': 'assets/images/blog-soil.jpg'},
  {'title': 'Baja Buah Terbaik untuk Pokok Berbuah Lebat dan Hasil Maksimum', 'date': '10 Okt 2025', 'img': 'assets/images/blog-fruit-fertilizer.jpg'},
  {'title': 'Usahawan Timun Powergro', 'date': '02 Okt 2025', 'img': 'assets/images/blog-cucumber.jpg'},
  {'title': 'Sacha Inchi: Tumbuhan Yang Makin Dapat Sambutan', 'date': '22 Sep 2025', 'img': 'assets/images/blog-sacha-inchi.jpg'},
  {'title': 'Baja Organik dan Baja Kimia: Apakah Perbezaannya', 'date': '15 Sep 2025', 'img': 'assets/images/blog-organic.jpg'},
  {'title': 'Pengurusan Ladang Kelapa Sawit: Panduan Lengkap', 'date': '01 Okt 2025', 'img': 'assets/images/blog-sawit.jpg'},
  {'title': 'Panduan Bertani Padi: Dari Benih Hingga Tuai', 'date': '22 Sep 2025', 'img': 'assets/images/blog-padi.jpg'},
  {'title': '5 Jenis Durian Yang Popular di Malaysia', 'date': '15 Sep 2024', 'img': 'assets/images/blog-durian.jpg'},
  {'title': 'Tanah Liat: Cara Mengatasi Masalah & Tingkatkan Kesuburan', 'date': '10 Jan 2026', 'img': 'assets/images/blog-tanah-liat.jpg'},
  {'title': 'Gigitan Serangga pada Tanaman: Cara Kesan & Rawat', 'date': '20 Mei 2026', 'img': 'assets/images/blog-serangga.jpg'},
  {'title': 'Tanaman Hidroponi: Cara Mula Berkebun Tanpa Tanah', 'date': '10 Sep 2022', 'img': 'assets/images/blog-hidroponi.jpg'},
  {'title': 'Baja Bakteria Semasa Musim Tengkujuh: Tips Penting', 'date': '15 Dis 2024', 'img': 'assets/images/blog-tengkujuh.jpg'},
  {'title': 'Faedah Berkebun Kelapa Sawit & Cara Tingkat Hasil', 'date': '10 Sep 2024', 'img': 'assets/images/blog-kelapa-sawit.jpg'},
  {'title': 'Padi Tuai Emas: Panduan Musim Penuaian Berjaya', 'date': '01 Mac 2024', 'img': 'assets/images/blog-padi-tuai.jpg'},
];
