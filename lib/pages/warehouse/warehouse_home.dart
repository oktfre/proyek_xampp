import 'package:flutter/material.dart';

class WarehouseHomePage extends StatelessWidget {
  const WarehouseHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gudang - Home"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Selamat Datang Petugas Gudang 👋",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            const Text(
              "Silahkan pilih menu dibawah ini:",
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [

                  // Penerimaan Barang
                  MenuCard(
                    icon: Icons.move_to_inbox,
                    title: "Penerimaan",
                    color: Colors.green,
                    onTap: () {
                      Navigator.pushNamed(context, "/warehouse_in");
                    },
                  ),

                  // Pengeluaran Barang
                  MenuCard(
                    icon: Icons.outbox,
                    title: "Pengeluaran",
                    color: Colors.orange,
                    onTap: () {
                      Navigator.pushNamed(context, "/warehouse_out");
                    },
                  ),

                  // Laporan Stok
                  MenuCard(
                    icon: Icons.inventory,
                    title: "Laporan Stok",
                    color: Colors.blue,
                    onTap: () {
                      Navigator.pushNamed(context, "/warehouse_stock");
                    },
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  const MenuCard({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color, width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 45, color: color),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
