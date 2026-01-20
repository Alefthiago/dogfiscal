import 'package:dogfiscal/pages/acoes.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //    FUNÇÕES.    //
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['txt'],
    );

    if (result == null || result.files.isEmpty) {
      return;
    }

    PlatformFile arquivo = result.files.single;
    if (arquivo.path == null || arquivo.name.isEmpty) {
      // print("Erro: Arquivo inválido ou sem caminho de leitura.");
      // ScaffoldMessenger.of(context).showSnackBar(
      //   const SnackBar(content: Text('Arquivo inválido ou sem caminho de leitura, verifique as permissões e tente novamente.')),
      // );
      return;
    }

    setState(() {
        Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AcoesPage(
                caminhoArquivo: arquivo.path!,
                nomeArquivo: arquivo.name
            ))
        );
    });
  }
  //   /FUNÇÕES.    //

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dog Fiscal'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                  Icons.folder_copy_outlined,
                  size: 80,
                  color: Colors.blueGrey[200]
              ),

              const SizedBox(height: 20),

              const Text(
                'Selecione o arquivo para processar',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: _pickFile,
                icon: const Icon(Icons.upload_file),
                label: const Text('Localizar Arquivo .txt'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
