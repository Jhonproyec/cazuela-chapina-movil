import 'package:flutter/material.dart';

// class DashboardPage extends StatefulWidget {
//   const DashboardPage({super.key});

//   @override
//   State<DashboardPage> createState() => _DashboardPageState();
// }

// class _DashboardPageState extends State<DashboardPage> {
//   @override
//   Widget build(BuildContext context) {
//     return Center(child: Text("Dashvoard"),);
//   }
// }
import 'package:fl_chart/fl_chart.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  Map<String, dynamic> report = {}; // Aquí iría tu API
  bool chatOpen = false;
  TextEditingController chatController = TextEditingController();
  List<Map<String, String>> chatHistory = [];
  bool isTyping = false;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  void fetchData() async {
    // Simula tu API
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      report = {
        'totalVentasDiarias': 1200,
        'totalVentasMensuales': 25000,
        'tamalMasVendido': 'Tamal de Pollo',
        'cantidadTamalMasVendido': 80,
        'bebidaMasVendida': 'Horchata',
        'picantes': 50,
        'noPicantes': 30,
        'mermas': 10,
      };
    });
  }

  void sendMessage() async {
    if (chatController.text.trim().isEmpty) return;

    setState(() {
      chatHistory.add({'sender': 'me', 'text': chatController.text.trim()});
      chatController.clear();
      isTyping = true;
    });

    // Simula respuesta del bot
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      chatHistory.add({'sender': 'bot', 'text': 'Hola! Esto es un ejemplo'});
      isTyping = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard Cazuela Chapina')),
      body: report.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Small cards
                      Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: [
                          _buildSmallCard('Ventas Diarias',
                              'Q. ${report['totalVentasDiarias']}'),
                          _buildSmallCard('Ventas Mensuales',
                              'Q. ${report['totalVentasMensuales']}'),
                          _buildSmallCard('Tamal más vendido',
                              '${report['tamalMasVendido']} - ${report['cantidadTamalMasVendido']}'),
                          _buildSmallCard('Bebida favorita',
                              '${report['bebidaMasVendida']}'),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Gráfica simple de Picante vs No Picante
                      const Text('Picante vs No Picante',
                          style: TextStyle(fontSize: 18)),
                      SizedBox(
                        height: 200,
                        child: PieChart(
                          PieChartData(
                            sections: [
                              PieChartSectionData(
                                  value: report['picantes'].toDouble(),
                                  color: Colors.red,
                                  title: 'Picantes'),
                              PieChartSectionData(
                                  value: report['noPicantes'].toDouble(),
                                  color: Colors.green,
                                  title: 'No Picantes'),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Desperdicio de materias primas
                      const Text('Desperdicio de materias primas',
                          style: TextStyle(fontSize: 18)),
                      SizedBox(
                        height: 200,
                        child: BarChart(
                          BarChartData(
                            barGroups: [
                              BarChartGroupData(
                                x: 0,
                                barRods: [
                                  BarChartRodData(
                                    toY: report['mermas'].toDouble(),
                                    color: Colors.orange,
                                  )
                                ],
                              ),
                            ],
                            titlesData: FlTitlesData(
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  getTitlesWidget: (value, meta) {
                                    return const Text('Mermas');
                                  },
                                ),
                              ),
                              leftTitles: AxisTitles(
                                  sideTitles: SideTitles(showTitles: true)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Botón flotante de chat
                Positioned(
                  bottom: 20,
                  right: 20,
                  child: FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        chatOpen = !chatOpen;
                      });
                    },
                    child: const Icon(Icons.chat),
                  ),
                ),

                // Ventana de chat
                if (chatOpen)
                  Positioned(
                    bottom: 90,
                    right: 20,
                    child: Container(
                      width: 300,
                      height: 400,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: ListView.builder(
                              padding: const EdgeInsets.all(8),
                              itemCount:
                                  chatHistory.length + (isTyping ? 1 : 0),
                              itemBuilder: (context, index) {
                                if (index == chatHistory.length && isTyping) {
                                  return Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text('escribiendo...',
                                          style: TextStyle(
                                              fontStyle: FontStyle.italic)));
                                }
                                final msg = chatHistory[index];
                                return Align(
                                  alignment: msg['sender'] == 'me'
                                      ? Alignment.centerRight
                                      : Alignment.centerLeft,
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 4),
                                    decoration: BoxDecoration(
                                      color: msg['sender'] == 'me'
                                          ? Colors.blue
                                          : Colors.grey[300],
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      msg['text']!,
                                      style: TextStyle(
                                          color: msg['sender'] == 'me'
                                              ? Colors.white
                                              : Colors.black),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          TextField(
                            controller: chatController,
                            decoration: const InputDecoration(
                              hintText: 'Escribe un mensaje...',
                              contentPadding: EdgeInsets.all(8),
                            ),
                            onSubmitted: (_) => sendMessage(),
                          )
                        ],
                      ),
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _buildSmallCard(String title, String value) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}
