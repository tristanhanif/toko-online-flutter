// import '../models/product.dart';

// const List<Product> dummyProducts = [
//   Product(
//     id: "p1",
//     name: "Keyboard Mechanical Aurora",
//     category: "Aksesoris",
//     price: 349000,
//     imageUrl:
//         "https://plus.unsplash.com/premium_photo-1683543124615-fb42e42c6201?q=80&w=1171&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//     rating: 4.6,
//     description:
//         "Keyboard mechanical dengan switch empuk, backlight RGB, dan build quality kokoh. Cocok untuk coding dan gaming, nyaman dipakai lama.",
//   ),
//   Product(
//     id: "p2",
//     name: "Mouse Wireless Pro",
//     category: "Aksesoris",
//     price: 179000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1660491083562-d91a64d6ea9c?q=80&w=881&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//     rating: 4.4,
//     description:
//         "Mouse wireless responsif dengan baterai awet, nyaman digenggam, dan sensor stabil. Pas untuk tugas sekolah dan editing ringan.",
//   ),
//   Product(
//     id: "p3",
//     name: "Headset Studio Mic",
//     category: "Audio",
//     price: 399000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1546435770-a3e426bf472b?q=80&w=1165&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//     rating: 4.5,
//     description:
//         "Headset dengan mikrofon jernih untuk meeting dan presentasi. Suara detail, bantalan nyaman untuk pemakaian panjang.",
//   ),
//   Product(
//     id: "p4",
//     name: "Flashdisk 64GB Speed",
//     category: "Storage",
//     price: 99000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1587145820098-23e484e69816?q=80&w=880&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//     rating: 4.2,
//     description:
//         "Flashdisk 64GB dengan transfer cepat untuk tugas sekolah, file project, dan backup. Ringkas dan mudah dibawa.",
//   ),
//   Product(
//     id: "p5",
//     name: "Monitor 24\" IPS Coding",
//     category: "Komputer",
//     price: 1599000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//     rating: 4.7,
//     description:
//         "Monitor IPS 24 inci dengan warna akurat dan sudut pandang luas. Nyaman untuk coding dan belajar berjam-jam.",
//   ),
//   Product(
//     id: "p6",
//     name: "Laptop Stand Aluminum",
//     category: "Komputer",
//     price: 129000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1730993872148-83acdfb597e8?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//     rating: 4.3,
//     description:
//         "Stand laptop berbahan aluminum yang kuat dan stabil. Membantu posisi layar sejajar mata, membuat duduk lebih nyaman.",
//   ),
//   Product(
//     id: "p7",
//     name: "Buku Tulis",
//     category: "ATK",
//     price: 6500,
//     imageUrl:
//         "https://plus.unsplash.com/premium_photo-1669904022364-2395d17d24c1?q=80&w=688&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//     description:
//         "Buku tulis yang kecil dan mudah dibawa kemana mana. Cocok untuk dibawa bepergian jauh",
//     rating: 4.5,
//   ),
//   Product(
//     id: "p8",
//     name: "Sabun Cuci Muka",
//     category: "Kosmetik",
//     price: 30000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1745141063798-7fa04698ea80?q=80&w=880&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//     description:
//         "Sabun Cuci Muka, dengan wangi jeruk nipis yang tahan lama, membuat tanganmu menjadi lebih bersih",
//     rating: 4.8,
//   ),
//   Product(
//     id: "p9",
//     name: "Seragam Putih Abu Cowok",
//     category: "PDH",
//     price: 60000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1636548658438-816fedf38346?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//     description:
//         "Seragam putih abu cowok dengan ukuran standar, cocok dipakai saat bersekolah dan aktivitas lainnya",
//     rating: 4.9,
//   ),
//   Product(
//     id: "p10",
//     name: "Mykonos Dark Secret",
//     category: "Kosmetik",
//     price: 80000,
//     imageUrl:
//         "https://images.unsplash.com/photo-1523293182086-7651a899d37f?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
//     description:
//         "Parfum Mykonos dark secret, dengan aroma citrus dan kayu manis, tahan lama hingga 10 jam",
//     rating: 5.0,
//   ),
// ];
