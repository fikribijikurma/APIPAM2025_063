-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 15, 2026 at 03:59 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `warisan_rasa_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `recipes`
--

CREATE TABLE `recipes` (
  `id_resep` int(11) NOT NULL,
  `nama_resep` varchar(255) NOT NULL,
  `asal_daerah` varchar(100) NOT NULL,
  `waktu_masak` varchar(50) DEFAULT NULL,
  `porsi` varchar(50) DEFAULT NULL,
  `cerita` text DEFAULT NULL,
  `bahan` text DEFAULT NULL,
  `url_gambar` varchar(255) DEFAULT NULL,
  `url_video` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `recipes`
--

INSERT INTO `recipes` (`id_resep`, `nama_resep`, `asal_daerah`, `waktu_masak`, `porsi`, `cerita`, `bahan`, `url_gambar`, `url_video`, `created_at`) VALUES
(2, 'Rendang', 'MinangKabau', '160', '2', 'Cerita di balik resep rendang berakar pada budaya Minangkabau, melambangkan filosofi hidup seperti musyawarah, kesabaran, dan ** kasih sayang**, serta berfungsi sebagai makanan awet untuk perantau yang membutuhkan bekal perjalanan jauh, dengan bahan utamanya (daging, kelapa, cabai, bumbu) mewakili berbagai elemen penting dalam struktur sosial adat Minang. ', '1 kg daging sapi.\n800 ml santan kelapa.\n200 ml susu UHT Frisian Flag Full Cream.\n140 gr gula merah.\n24 siung bawang merah.\n20 siung bawang putih.\n20 buah cabai keriting.\n14 lembar daun jeruk.', 'https://www.astronauts.id/blog/wp-content/uploads/2023/03/Resep-Rendang-Daging-Sapi-Untuk-Lebaran-Gurih-dan-Nikmat.jpg', 'https://youtu.be/DMcFqtm1lfY', '2026-01-05 13:56:47'),
(3, 'Pempek', 'Palembang', '12', '2', 'Cerita di balik resep pempek berawal dari Palembang, Sumatra Selatan, sekitar abad ke-16, ketika pedagang lokal mengolah ikan melimpah di Sungai Musi dengan campuran tepung sagu, awalnya dikenal sebagai \"kelesan\" (makanan adat). ', '500 gram filet ikan tenggiri, haluskan.\n400 gram tepung tapioka.\n30 gram tepung terigu.\n1 sdm bumbu kaldu ayam.\n1 sdt bawang putih bubuk.\n220 ml air es.', 'https://i0.wp.com/resepkoki.id/wp-content/uploads/2021/05/Resep-Pempek-Ayam-1.jpg?fit=1199%2C1500&ssl=1', 'https://youtu.be/SMhfHqc2et4', '2026-01-05 14:10:43'),
(5, 'Sate Madura', 'Madura', '12', '1', 'Cerita di balik resep sate Madura bermula dari Arya Panoleh, Adipati Sumenep, yang terinspirasi dari hidangan sate yang dinikmati kakaknya, Batara Katong (Adipati Ponorogo), saat berkunjung ke sana, lalu memodifikasinya dengan bumbu khas Madura seperti kacang, petis, dan bawang merah, sehingga menciptakan rasa unik yang kemudian tersebar ke seluruh Nusantara dan menjadi ikon kuliner perantauan orang Madura. ', '1 kilogram kacang tanah.\n250 gram gula jawa.\n6 siung bawang merah.\n5 siung bawang putih.\n250 gram kecap manis Bango.\nDaun jeruk secukupnya.\nGaram secukupnya.\nMerica secukupnya.', 'https://i0.wp.com/resepkoki.id/wp-content/uploads/2017/02/Resep-Sate-Ayam-Madura.jpg?fit=1920%2C1804&ssl=1', 'https://youtu.be/Vh__EYZzPwg', '2026-01-08 03:48:26'),
(6, 'Ayam Betutu', 'Bali', '15', '1', 'Cerita di balik resep ayam betutu berakar dari tradisi kuno Bali dan pengaruh Kerajaan Majapahit, awalnya sebagai hidangan ritual keagamaan untuk dewa dan raja, yang kemudian menjadi populer secara luas setelah Ni Wayan Tempeh menjualnya di warung pada tahun 1967, mengubahnya dari sajian sakral menjadi ikon kuliner Bali yang dinikmati semua orang, dengan rasa pedas kaya rempah yang khas. ', '1 ekor ayam kampung muda.\n1 buah jeruk nipis.\nMerica & garam secukupnya.\n4 sdm minyak goreng.\n4 batang serai, memarkan.\n2 ruas jari lengkuas, memarkan.\n4 lembar daun jeruk purut.\n500 ml air.', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcREP0u1Oe_c2zdM1d4EEXLMnKue8mo09bRrjg&s', 'https://youtu.be/4n-NHxbIZFs', '2026-01-08 03:53:17'),
(7, 'Gudeg', 'Yogyakarta', '10', '1', 'Cerita di balik resep gudeg bermula dari masa Kerajaan Mataram Islam di abad ke-16 saat para pekerja membuka hutan di Kotagede, memanfaatkan nangka muda (gori) dan santan menjadi santapan sederhana, yang proses mengaduknya disebut \"hangudek,\" menjadi asal mula nama \"gudeg\". Gudeg lalu berkembang dari makanan pekerja menjadi hidangan khas Keraton dan kini identitas kuliner Yogyakarta, melambangkan filosofi kesabaran dan kebersamaan Jawa melalui proses masaknya yang panjang dan teliti. ', 'Nangka muda (gori), dipotong-potong (sekitar 1 kg)\nSantan, bisa dari air kelapa dan santan kental (sekitar 1-2 liter air kelapa dan 250 ml santan kental)\nGula aren/jawa, pilih yang berwarna gelap untuk hasil yang otentik (sekitar 100-200 gram)\nTelur rebus (opsional, sebagai pelengkap)\nDaging ayam (opsional, bisa ayam kampung, ceker, atau sayap) ', 'https://img-s-msn-com.akamaized.net/tenant/amp/entityid/AA1QbB0b.img?w=1200&h=840&m=4&q=79', 'https://youtu.be/3tGj1B90Uns', '2026-01-08 04:00:03'),
(8, 'Soto Banjar', 'BanjarMasin', '15', '1', 'Cerita di balik resep Soto Banjar adalah kisah akulturasi budaya yang kaya, berawal dari hidangan Tiongkok \"jao to\" yang dibawa pedagang Tiongkok sekitar abad ke-16, lalu beradaptasi dengan rempah lokal Banjar, serta pengaruh Belanda (perkedel, sup) dan Arab/India (susu, rempah), menciptakan soto khas dengan kuah bening kaya rempah (pala, cengkih, kayu manis) dan pelengkap unik seperti ketupat serta perkedel kentang. ', '450 g fillet dada ayam tanpa kulit.\n1.5 L air.\n3 butir kapulaga.\n2 butir pekak.\n2 butir cengkih.\n2 buah biji pala, belah.\n1 batang kayu manis ukuran sedang.\n2 sdt Royco Kaldu Ayam.\n', 'https://indonesiakaya.com/wp-content/uploads/2023/04/sb_Artboard_5.jpg', 'https://youtu.be/wyGBCbmvGYw', '2026-01-08 12:01:23'),
(9, 'Ayam Rica-Rica', 'Manado', '12', '1', 'Cerita utama di balik resep Ayam Rica-Rica tidak merujuk pada legenda tunggal, melainkan berakar kuat pada budaya kuliner masyarakat Minahasa yang menyukai cita rasa pedas dan kaya rempah: \nMakna Nama: Nama \"Rica-Rica\" secara harfiah mencerminkan karakteristik utama hidangan ini: sangat pedas. Di Manado, ada ungkapan \"mulut rica-rica\" untuk menggambarkan orang yang berbicara dengan kata-kata pedas atau tajam, yang menunjukkan betapa kuatnya konotasi kata \"rica\" dengan rasa pedas di daerah tersebut.\nKekayaan Rempah: Hidangan ini merupakan representasi dari kekayaan sumber daya alam Indonesia, khususnya rempah-rempah. Masakan ini populer karena menggunakan bumbu-bumbu khas Indonesia seperti cabai merah dan hijau, bawang merah, bawang putih, jahe, serai, dan daun jeruk, yang semuanya memberikan aroma kuat dan rasa yang menggugah selera.\nAdaptasi Budaya: Meskipun aslinya dari Manado, resep Ayam Rica-Rica telah menyebar ke seluruh Indonesia dan mengalami berbagai adaptasi. Misalnya, masyarakat di Pulau Jawa yang umumnya lebih menyukai rasa manis sering kali menyesuaikan bumbu rica-rica agar tidak sepedas versi aslinya.\nHidangan Sehari-hari: Ayam Rica-Rica adalah hidangan yang umum disajikan dalam kehidupan sehari-hari masyarakat Manado dan menjadi salah satu menu wajib di berbagai restoran Indonesia yang menyajikan masakan nusantara. \nSecara ringkas, kisah di balik Ayam Rica-Rica adalah tentang kecintaan masyarakat Minahasa terhadap rasa pedas yang diwujudkan dalam penggunaan bumbu cabai yang melimpah, menciptakan hidangan ikonik yang kini dinikmati secara luas di Indonesia. ', '1 ekor ayam.\n2sdm air jeruk nipis.\n1sdt garam.\n10 siung bawang merah.\n5 siung bawang putih.\n20 buah cabe keriting.\n10 buah cabe rawit.\n½ ruas jahe.', 'https://imgx.sonora.id/crop/0x0:0x0/x/photo/2022/11/02/32300_ayam-rica-ricajpg-20221102093203.jpg', 'https://youtu.be/MjWIAlJ4EW0', '2026-01-08 12:05:18'),
(10, 'Udang Selingkuh', 'Wamena, Papua', '15', '2', 'Sejarah di balik resep \"Udang Selingkuh\" berasal dari Papua, khususnya di Sungai Baliem, karena bentuknya yang unik—seperti perselingkuhan antara udang dan kepiting dengan capit besar seperti kepiting tapi tubuh udang, membuatnya dijuluki \"selingkuh\". Awalnya ditemukan tahun 1961, udang air tawar ini jadi protein utama, diolah sederhana (bakar/saus) untuk tonjolkan dagingnya yang tebal dan manis, menjadi ikon kuliner Papua yang kaya protein dan mineral. ', '500 gram udang (atau lobster air tawar), bersihkan\n50 gram bawang bombay, cincang halus\n50 ml minyak goreng\n1 sdt air asam\n1 sdt garam\n1 sdt gula pasir ', 'https://cdn.rri.co.id/berita/Biak/o/1740029957336-UDANG-SELINGKUH/6qlizdbxa79s7ob.jpeg', 'https://youtu.be/jI1_SgUdeTw', '2026-01-08 12:09:11'),
(13, 'Ikan Kuah Kuning', 'Maluku', '15', '1', 'Ikan Kuah Kuning adalah hidangan legendaris dari Indonesia Timur, khususnya Maluku dan Papua, yang kaya akan sejarah dan makna budaya. Hidangan ini lebih dari sekadar makanan; ia adalah simbol kebersamaan, keramahan, dan kearifan lokal dalam memanfaatkan hasil laut dan rempah-rempah asli. ', '6 siung bawang merah.\n4 siung bawang putih.\n4 butir kemiri.\n2 ruas kunyit.\n2 ruas jahe.\n3 buah cabai merah (sesuai selera)\n1 sdt merica butir.', 'https://www.topwisata.info/wp-content/uploads/2024/07/Cara-Membuat-Ikan-Kuah-Kuning1.jpg', 'https://youtu.be/OjrQs9YZ8g0', '2026-01-12 21:12:01'),
(14, 'Kerak Telur', 'Jakarta', '15', '1', 'Kerak Telor lahir dari kreativitas masyarakat Betawi di Menteng pada masa kolonial Belanda, memanfaatkan kelimpahan kelapa dan bahan lokal seperti ketan, telur bebek/ayam, dan ebi, awalnya sebagai hidangan sederhana namun kemudian menjadi makanan favorit kalangan atas, dipopulerkan pada 1970-an di Monas, dan terkenal karena cara masaknya yang unik dengan membalik wajan di atas bara api untuk mendapatkan kerak renyah yang khas. ', 'Bahan Dasar:\nBeras ketan putih (yang telah direndam)\nTelur (biasanya telur bebek atau telur ayam)\nEbi (udang kering yang diasinkan dan disangrai)\nBawang merah goreng\nBumbu Halus:\nKelapa parut sangrai (serundeng)\nCabai merah\nKencur\nJahe\nMerica butiran\nGaram dan gula pasir ', 'https://www.dapurkobe.co.id/wp-content/uploads/kerak-telor.jpg', 'https://youtu.be/9C3805AvgyY', '2026-01-13 16:01:48'),
(15, 'Se\'i Daging Sapi Asap', 'Nusa Tenggara Timur (NTT)', '30', '2', 'resep Se\'i Daging Sapi Asap berakar kuat pada tradisi dan kearifan lokal masyarakat Nusa Tenggara Timur (NTT), khususnya Suku Molo di wilayah Timor Barat dan Timor Tengah Selatan, serta masyarakat di Kabupaten Rote Ndao. Teknik kuliner ini awalnya merupakan metode tradisional untuk mengawetkan daging. ', 'Bahan Se\'i Sapi:\n200 gr daging sapi has dalam\n1 sdt garam\n1/2 sdt lada bubuk\nBumbu utuh:\n4 lbr daun salam\n2 lbr daun jeruk\n1 lbr daun pandan\n1 btg serai\n2 cm lengkuas\n20 gr beras\n10 gr gula merah\nBahan Sambal Matah:\nbawang merah, bawang putih, cabai rawit, daun jeruk dan serai sama banyak\n1 sdt terasi\n1 sdm air perasan jeruk sambal\ngula dan garam secukupnya\nminyak secukupnya', 'https://indonesiakaya.com/wp-content/uploads/2023/04/si_Artboard_8.jpg', 'https://youtu.be/m3JcosEUj1w', '2026-01-13 16:07:53'),
(16, 'Juhu Umbut Rotan/Sawit', 'Kalimantan Tengah', '30', '1', 'Juhu Umbut Rotan/Sawit adalah hidangan tradisional Suku Dayak di Kalimantan Tengah yang lahir dari kedekatan mereka dengan alam. Hidangan ini memanfaatkan umbut, yaitu bagian batang muda rotan, sawit, atau kelapa yang tumbuh alami di hutan. Dalam bahasa Dayak Ngaju, juhu berarti masakan berkuah dan singkah berarti umbut, sehingga nama hidangan ini bermakna masakan berkuah berbahan umbut.\n\nLebih dari sekadar makanan, Juhu Umbut Rotan merupakan warisan budaya yang sering disajikan dalam acara adat. Hidangan ini mencerminkan kearifan lokal, pemanfaatan sumber daya alam secara bijak, serta filosofi hidup masyarakat Dayak yang menghargai dan menjaga hubungan harmonis dengan alam.', 'Bahan Utama\n200 gram umbut rotan atau umbut sawit, potong sesuai selera.\n300 gram ikan patin atau ikan gabus, potong-potong (bisa diganti dengan daging sapi atau ayam sesuai selera).\n1 liter air.\nGaram, gula, dan penyedap rasa (opsional, seperti MSG) secukupnya. \nBumbu Halus\n6 siung bawang merah.\n4 siung bawang putih.\n5 buah cabai merah keriting (sesuai selera).\n3 buah cabai rawit merah (sesuai selera pedas).\n1 ruas kunyit.\n1 ruas jahe.\n4 butir kemiri, sangrai. \nBumbu Pelengkap\n2 batang serai, memarkan.\n4 lembar daun salam.\n4 lembar daun jeruk.\nAsam jawa secukupnya (untuk mengurangi rasa pahit alami umbut rotan). ', 'https://img-global.cpcdn.com/recipes/f35ab39342f27ee2/1200x630cq80/photo.jpg', 'https://youtu.be/JXrFmGK8n-M', '2026-01-14 05:53:53'),
(17, 'Chai Kue (Choi Pan)', 'Kalimantan Barat', '15', '1', 'Chai Kue atau Choi Pan adalah kuliner khas Kalimantan Barat yang berasal dari tradisi masyarakat Tionghoa Teochew dan Hakka yang bermigrasi ke Pontianak dan Singkawang. Nama Choi Pan berarti “kue berisi sayuran”. Hidangan ini lahir dari proses adaptasi budaya, dengan memanfaatkan bahan lokal seperti bengkuang, talas, dan kucai.\nLebih dari sekadar makanan, Chai Kue merupakan warisan keluarga yang diwariskan turun-temurun, menjadi simbol identitas budaya dan kebersamaan komunitas. Resepnya yang fleksibel tanpa bahan babi membuatnya inklusif dan dapat dinikmati berbagai kalangan. Kini, Chai Kue telah menjadi ikon kuliner lokal Kalimantan Barat yang mencerminkan sejarah, akulturasi, dan persatuan budaya.', 'Bahan Kulit\nTepung beras: 150 gram\nTepung tapioka (sagu tani): 50 gram\nGaram: 1/2 sendok teh\nAir: 500 ml\nMinyak sayur: 2 sendok makan \nBahan Isian\nBengkuang: 800 gram (parut kasar)\nEbi: 30 gram (rendam air panas, cincang kasar)\nBawang putih: 10 siung (cincang, untuk tumisan dan minyak bawang)\nMinyak: 4 sendok makan (untuk menumis)\nBumbu: Garam, kaldu bubuk, penyedap rasa, dan gula pasir secukupnya (sesuai selera) \nBahan Saus Cocolan\nCabai rawit: 15 buah\nBawang putih: 2 siung\nAir: 150 ml\nGaram: 1 sendok teh\nKaldu bubuk: 1 sendok teh\nGula pasir: 1 sendok makan\nSaus tomat: 2 sendok makan (opsional)\nSaus sambal: 2 sendok makan (opsional)\nCuka: 2 sendok makan \nTaburan Pelengkap\nBawang putih goreng secukupnya ', 'https://d1vbn70lmn1nqe.cloudfront.net/prod/wp-content/uploads/2023/08/08040544/Resep-Choi-Pan-Khas-Pontianak-Kue-Isi-Sayur-dengan-Kulit-Lembut-.jpg', 'https://youtu.be/yw7y9-8HbyY', '2026-01-14 05:59:13');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`) VALUES
(9, 'aulia', 'aulia@gmail.com', '123456', '2026-01-03 18:43:04'),
(12, 'Auliya Fikri ', 'Auliya@gmail.com', '123456', '2026-01-05 12:56:24'),
(13, 'Admin', 'admin@gmail.com', '121212', '2026-01-12 18:04:55');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `recipes`
--
ALTER TABLE `recipes`
  ADD PRIMARY KEY (`id_resep`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `recipes`
--
ALTER TABLE `recipes`
  MODIFY `id_resep` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
