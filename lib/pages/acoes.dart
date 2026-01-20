import 'package:flutter/material.dart';

class AcoesPage extends StatefulWidget {
  final String caminhoArquivo;
  final String nomeArquivo;

  const AcoesPage({
    super.key,
    required this.caminhoArquivo,
    required this.nomeArquivo,
  });

  @override
  State<AcoesPage> createState() => _AcoesPageState();
}

class _AcoesPageState extends State<AcoesPage> {
  final List<Map<String, dynamic>> _opcoes = [
    {
      "titulo": "Registro 0150 (Participantes)",
      // "subtitulo": "Preenche código IBGE e ajusta nomes vazios",
      "marcado": false,
      "tipo": "0150"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ajustes em: ${widget.nomeArquivo}'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "Selecione as correções desejadas:",
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
          ),

          Expanded(
            child: ListView.separated(
              itemCount: _opcoes.length,
              separatorBuilder: (ctx, i) => const Divider(height: 1),
              itemBuilder: (context, index) {
                return CheckboxListTile(
                  value: _opcoes[index]["marcado"],

                  title: Text(
                    _opcoes[index]["titulo"],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  // subtitle: Text(_opcoes[index]["subtitulo"]),

                  activeColor: Colors.green,

                  onChanged: (bool? valorNovo) {
                    setState(() {
                      _opcoes[index]["marcado"] = valorNovo;
                    });
                  },
                );
              },
            ),
          ),

          // 4. BOTÃO DE AÇÃO
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            color: Colors.grey[100],
            child: ElevatedButton.icon(
              onPressed: () {
                var selecionados = _opcoes.where((op) => op["marcado"] == true).toList();

                if (selecionados.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Selecione pelo menos uma opção!")),
                  );
                } else {
                  // print("Processando: $selecionados");
                  // Lógica de processamento vai aqui...


                }
              },
              icon: const Icon(Icons.build),
              label: const Text("EXECUTAR CORREÇÕES"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(20),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
            ),
          )
        ],
      ),
    );
  }
}
