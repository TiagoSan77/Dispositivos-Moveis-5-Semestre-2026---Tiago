import 'package:flutter/material.dart';

void main() {
  runApp(const IPManagerApp());
}

// BANCO DE DADOS TEMPORÁRIO
List<Map<String, dynamic>> dispositivos = [
  {
    'id': 1,
    'ip': '192.168.0.10',
    'dispositivo': 'PC-FINANCEIRO',
    'departamento': 'Financeiro',
    'descricao': 'Computador principal',
  },
  {
    'id': 2,
    'ip': '192.168.0.11',
    'dispositivo': 'PC-RH',
    'departamento': 'Recursos Humanos',
    'descricao': 'Estação de trabalho',
  },
  {
    'id': 3,
    'ip': '192.168.0.12',
    'dispositivo': 'PC-TI',
    'departamento': 'Tecnologia',
    'descricao': 'Computador do suporte',
  },
];

class IPManagerApp extends StatelessWidget {
  const IPManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'IP Manager',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController pesquisaController = TextEditingController();

  String departamentoSelecionado = 'Todos';

  final List<String> departamentos = [
    'Todos',
    'Financeiro',
    'Recursos Humanos',
    'Tecnologia',
    'Administrativo',
    'Comercial',
    'Operacional',
  ];

  List<Map<String, dynamic>> get dispositivosFiltrados {
    return dispositivos.where((item) {
      final pesquisa = pesquisaController.text.toLowerCase();

      final correspondePesquisa =
          item['ip'].toString().toLowerCase().contains(pesquisa) ||
          item['dispositivo'].toString().toLowerCase().contains(pesquisa) ||
          item['departamento'].toString().toLowerCase().contains(pesquisa);

      final correspondeDepartamento =
          departamentoSelecionado == 'Todos' ||
          item['departamento'] == departamentoSelecionado;

      return correspondePesquisa && correspondeDepartamento;
    }).toList();
  }

  void abrirFormulario({Map<String, dynamic>? dispositivo}) {
    final ipController = TextEditingController(text: dispositivo?['ip'] ?? '');

    final nomeController = TextEditingController(
      text: dispositivo?['dispositivo'] ?? '',
    );

    final descricaoController = TextEditingController(
      text: dispositivo?['descricao'] ?? '',
    );

    String departamento = dispositivo?['departamento'] ?? 'Tecnologia';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, atualizarDialog) {
            return AlertDialog(
              title: Text(
                dispositivo == null
                    ? 'Cadastrar dispositivo'
                    : 'Editar dispositivo',
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: ipController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Endereço IP',
                        hintText: '192.168.0.10',
                        prefixIcon: Icon(Icons.router),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: nomeController,
                      decoration: const InputDecoration(
                        labelText: 'Nome do dispositivo',
                        prefixIcon: Icon(Icons.computer),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: departamento,
                      decoration: const InputDecoration(
                        labelText: 'Departamento',
                      ),
                      items: departamentos
                          .where((d) => d != 'Todos')
                          .map(
                            (d) => DropdownMenuItem(value: d, child: Text(d)),
                          )
                          .toList(),
                      onChanged: (valor) {
                        if (valor != null) {
                          atualizarDialog(() {
                            departamento = valor;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: descricaoController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Descrição',
                        prefixIcon: Icon(Icons.description),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancelar'),
                ),
                FilledButton(
                  onPressed: () {
                    final ip = ipController.text.trim();
                    final nome = nomeController.text.trim();

                    if (ip.isEmpty || nome.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Preencha o IP e o dispositivo.'),
                        ),
                      );
                      return;
                    }

                    final ipValido = RegExp(
                      r'^(\d{1,3}\.){3}\d{1,3}$',
                    ).hasMatch(ip);

                    final octetos = ip.split('.');

                    final octetosValidos =
                        ipValido &&
                        octetos.every((o) {
                          final numero = int.tryParse(o);
                          return numero != null && numero >= 0 && numero <= 255;
                        });

                    if (!octetosValidos) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Informe um endereço IPv4 válido.'),
                        ),
                      );
                      return;
                    }

                    final duplicado = dispositivos.any(
                      (item) =>
                          item['ip'] == ip && item['id'] != dispositivo?['id'],
                    );

                    if (duplicado) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Este IP já está cadastrado.'),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      if (dispositivo == null) {
                        final novoId = dispositivos.isEmpty
                            ? 1
                            : dispositivos
                                      .map((e) => e['id'] as int)
                                      .reduce((a, b) => a > b ? a : b) +
                                  1;

                        dispositivos.add({
                          'id': novoId,
                          'ip': ip,
                          'dispositivo': nome,
                          'departamento': departamento,
                          'descricao': descricaoController.text.trim(),
                        });
                      } else {
                        dispositivo['ip'] = ip;
                        dispositivo['dispositivo'] = nome;
                        dispositivo['departamento'] = departamento;
                        dispositivo['descricao'] = descricaoController.text
                            .trim();
                      }
                    });

                    Navigator.pop(dialogContext);
                    ScaffoldMessenger.of(this.context).showSnackBar(
                      const SnackBar(
                        content: Text('Registro salvo com sucesso!'),
                      ),
                    );
                  },
                  child: const Text('Salvar'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void excluirDispositivo(Map<String, dynamic> dispositivo) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Excluir registro'),
        content: Text('Deseja excluir ${dispositivo['dispositivo']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() {
                dispositivos.removeWhere(
                  (item) => item['id'] == dispositivo['id'],
                );
              });

              Navigator.pop(dialogContext);
            },
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    pesquisaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lista = dispositivosFiltrados;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.lan),
            SizedBox(width: 10),
            Text('IP Manager', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => abrirFormulario(),
        icon: const Icon(Icons.add),
        label: const Text('Novo IP'),
      ),
      body: Column(
        children: [
          // PAINEL DE RESUMO
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Colors.blue.shade50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Gerenciamento de rede',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                const Text('Controle de dispositivos e departamentos'),
                const SizedBox(height: 15),
                Row(
                  children: [
                    const Icon(Icons.devices, color: Colors.blue, size: 30),
                    const SizedBox(width: 10),
                    Text(
                      '${dispositivos.length} dispositivos cadastrados',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // PESQUISA
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: pesquisaController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Pesquisar IP, dispositivo ou setor...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: () {
                    pesquisaController.clear();
                    setState(() {});
                  },
                  icon: const Icon(Icons.close),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // FILTRO
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DropdownButtonFormField<String>(
              value: departamentoSelecionado,
              decoration: const InputDecoration(
                labelText: 'Filtrar departamento',
                border: OutlineInputBorder(),
              ),
              items: departamentos.map((d) {
                return DropdownMenuItem(value: d, child: Text(d));
              }).toList(),
              onChanged: (valor) {
                setState(() {
                  departamentoSelecionado = valor ?? 'Todos';
                });
              },
            ),
          ),

          const SizedBox(height: 12),

          // LISTA DE DISPOSITIVOS
          Expanded(
            child: lista.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.search_off, size: 55, color: Colors.grey),
                        SizedBox(height: 10),
                        Text('Nenhum dispositivo encontrado.'),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
                    itemCount: lista.length,
                    itemBuilder: (context, index) {
                      final item = lista[index];

                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: CircleAvatar(
                            backgroundColor: Colors.blue.shade100,
                            child: const Icon(
                              Icons.computer,
                              color: Colors.blue,
                            ),
                          ),
                          title: Text(
                            item['dispositivo'],
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 7),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('IP: ${item['ip']}'),
                                Text('Departamento: ${item['departamento']}'),
                                if (item['descricao'].toString().isNotEmpty)
                                  Text('Descrição: ${item['descricao']}'),
                              ],
                            ),
                          ),
                          trailing: PopupMenuButton<String>(
                            onSelected: (acao) {
                              if (acao == 'editar') {
                                abrirFormulario(dispositivo: item);
                              } else if (acao == 'excluir') {
                                excluirDispositivo(item);
                              }
                            },
                            itemBuilder: (context) => const [
                              PopupMenuItem(
                                value: 'editar',
                                child: Row(
                                  children: [
                                    Icon(Icons.edit),
                                    SizedBox(width: 8),
                                    Text('Editar'),
                                  ],
                                ),
                              ),
                              PopupMenuItem(
                                value: 'excluir',
                                child: Row(
                                  children: [
                                    Icon(Icons.delete, color: Colors.red),
                                    SizedBox(width: 8),
                                    Text('Excluir'),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
