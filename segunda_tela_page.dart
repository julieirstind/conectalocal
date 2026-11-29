
import 'package:flutter/material.dart';

import 'cliente_screens.dart';

class SegundaTelaPage extends StatelessWidget {
  const SegundaTelaPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2BA39B),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Mapa estático fictício / Imagem
            Container(
              height: 250,
              width: double.infinity,
              color: Colors.grey[200],
              child: const Center(
                child: Icon(Icons.map, size: 80, color: Colors.grey),
              ),
            ),
            // Card de informações
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '15 minutos até o local',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.store, color: Color(0xFF2BA39B)),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Márcia Store', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text('Moda feminina', style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.camera_alt_outlined, color: Color(0xFF2BA39B)),
                        onPressed: () => navegarRotaClienteUmaVez(context, '/instagram'),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chat, color: Color(0xFF2BA39B)),
                        onPressed: () => navegarRotaClienteUmaVez(context, '/whatsapp'),
                      ),
                    ],
                  ),
                  const Divider(height: 30),
                  const Row(
                    children: [
                      Icon(Icons.location_on, color: Color(0xFF2BA39B)),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text('Rua Cristo Pequenopolis, 936, Taquaral - Loja UrbanFix'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  const Row(
                    children: [
                      Icon(Icons.access_time, color: Color(0xFF2BA39B)),
                      SizedBox(width: 10),
                      Text('09:00 ás 18:00'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
