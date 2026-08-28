import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(title: 'Atividade'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  int _counter = 0;

  double _temp = 0;

  double _mediaNotas = 0;

  double _area = 0;

  double _precoFinal = 0;

  final TextEditingController _controller =
      TextEditingController();

  final TextEditingController _nota1Controller =
      TextEditingController();

  final TextEditingController _nota2Controller =
      TextEditingController();

  final TextEditingController _nota3Controller =
      TextEditingController();

  final TextEditingController _produtoController =
      TextEditingController();

  final TextEditingController _precoController =
      TextEditingController();

  final TextEditingController _descontoController =
      TextEditingController();

  final TextEditingController _larguraController =
      TextEditingController();

  final TextEditingController _alturaController =
      TextEditingController();

  final TextEditingController _itemController =
      TextEditingController();

  final TextEditingController _tarefaController =
      TextEditingController();

  final TextEditingController _descricaoController =
      TextEditingController();

  List<String> _produtos = [];

  List<String> _listaCompras = [];
  List<bool> _comprado = [];

  List<String> _tarefas = [];
  List<String> _descricoes = [];
  List<bool> _concluidas = [];
  List<String> _prioridades = [];

  String _prioridadeSelecionada = 'Baixa';

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decreaseCounter() {
    setState(() {
      _counter--;
    });
  }

  void _cToF() {
    final double? celsius =
        double.tryParse(_controller.text.replaceAll(',', '.'));

    if (celsius == null) {
      return;
    }

    setState(() {
      _temp = (celsius * 9 / 5) + 32;
    });
  }

  void _calcularMedia() {
    final double? nota1 =
        double.tryParse(_nota1Controller.text.replaceAll(',', '.'));

    final double? nota2 =
        double.tryParse(_nota2Controller.text.replaceAll(',', '.'));

    final double? nota3 =
        double.tryParse(_nota3Controller.text.replaceAll(',', '.'));

    if (nota1 == null || nota2 == null || nota3 == null) {
      return;
    }

    setState(() {
      _mediaNotas = (nota1 + nota2 + nota3) / 3;
    });
  }

  void _calcularDesconto() {
    final double? preco =
        double.tryParse(_precoController.text.replaceAll(',', '.'));

    final double? desconto =
        double.tryParse(_descontoController.text.replaceAll(',', '.'));

    if (preco == null || desconto == null) {
      return;
    }

    setState(() {
      _precoFinal = preco - (preco * desconto / 100);

      _produtos.add(
        '${_produtoController.text} - R\$ ${_precoFinal.toStringAsFixed(2)}',
      );
    });
  }

  void _calcularArea() {
    final double? largura =
        double.tryParse(_larguraController.text.replaceAll(',', '.'));

    final double? altura =
        double.tryParse(_alturaController.text.replaceAll(',', '.'));

    if (largura == null || altura == null) {
      return;
    }

    setState(() {
      _area = largura * altura;
    });
  }

  void _adicionarItem() {
    if (_itemController.text.isEmpty) {
      return;
    }

    setState(() {
      _listaCompras.add(_itemController.text);
      _comprado.add(false);

      _itemController.clear();
    });
  }

  void _removerItem(int index) {
    setState(() {
      _listaCompras.removeAt(index);
      _comprado.removeAt(index);
    });
  }

  void _adicionarTarefa() {
    if (_tarefaController.text.isEmpty) {
      return;
    }

    setState(() {
      _tarefas.add(_tarefaController.text);
      _descricoes.add(_descricaoController.text);
      _concluidas.add(false);
      _prioridades.add(_prioridadeSelecionada);

      _tarefaController.clear();
      _descricaoController.clear();
    });
  }

  void _removerTarefa(int index) {
    setState(() {
      _tarefas.removeAt(index);
      _descricoes.removeAt(index);
      _concluidas.removeAt(index);
      _prioridades.removeAt(index);
    });
  }

  @override
  void dispose() {

    _controller.dispose();

    _nota1Controller.dispose();
    _nota2Controller.dispose();
    _nota3Controller.dispose();

    _produtoController.dispose();
    _precoController.dispose();
    _descontoController.dispose();

    _larguraController.dispose();
    _alturaController.dispose();

    _itemController.dispose();

    _tarefaController.dispose();
    _descricaoController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor:
            Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            children: [

              const Text(
                '1. Conversor de Celsius para Fahrenheit',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Digite uma temperatura em Celsius:',
              ),

              const SizedBox(height: 16),

              TextField(
                controller: _controller,

                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                decoration: const InputDecoration(
                  labelText: 'Temperatura em Celsius',
                  prefixIcon: Icon(Icons.edit),
                  border: OutlineInputBorder(),
                ),

                onSubmitted: (_) => _cToF(),
              ),

              const SizedBox(height: 16),

              ElevatedButton.icon(
                onPressed: _cToF,

                icon: const Icon(Icons.calculate),

                label: const Text('Converter'),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,

                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 24,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Text(
                '$_temp °F',

                style:
                    Theme.of(context).textTheme.headlineMedium,
              ),

              const Divider(height: 50),

              const Text(
                '2. Calculadora de Média',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Digite 3 notas:',
              ),

              const SizedBox(height: 16),

              TextField(
                controller: _nota1Controller,

                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                decoration: const InputDecoration(
                  labelText: 'Nota 1',
                  prefixIcon: Icon(Icons.edit),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: _nota2Controller,

                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                decoration: const InputDecoration(
                  labelText: 'Nota 2',
                  prefixIcon: Icon(Icons.edit),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: _nota3Controller,

                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                decoration: const InputDecoration(
                  labelText: 'Nota 3',
                  prefixIcon: Icon(Icons.edit),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              ElevatedButton.icon(
                onPressed: _calcularMedia,

                icon: const Icon(Icons.calculate),

                label: const Text('Média'),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,

                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 24,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Text(
                'Média: ${_mediaNotas.toStringAsFixed(2)}',

                style:
                    Theme.of(context).textTheme.headlineMedium,
              ),


              const Divider(height: 50),

              const Text(
                '3. Calculadora de Desconto',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: _produtoController,

                decoration: const InputDecoration(
                  labelText: 'Nome do produto',
                  prefixIcon: Icon(Icons.shopping_bag),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: _precoController,

                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                decoration: const InputDecoration(
                  labelText: 'Preço original',
                  prefixIcon: Icon(Icons.attach_money),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: _descontoController,

                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                decoration: const InputDecoration(
                  labelText: 'Desconto (%)',
                  prefixIcon: Icon(Icons.percent),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              ElevatedButton.icon(
                onPressed: _calcularDesconto,

                icon: const Icon(Icons.calculate),

                label: const Text('Calcular Desconto'),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,

                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 24,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Text(
                'Preço final: R\$ ${_precoFinal.toStringAsFixed(2)}',

                style:
                    Theme.of(context).textTheme.headlineMedium,
              ),

              const SizedBox(height: 16),

              const Text(
                'Produtos criados:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              ListView.builder(
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(),

                itemCount: _produtos.length,

                itemBuilder: (context, index) {
                  return ListTile(
                    leading:
                        const Icon(Icons.shopping_bag),

                    title: Text(_produtos[index]),
                  );
                },
              ),

              const Divider(height: 50),

              const Text(
                '4. Calculadora de Área de um Retângulo',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              TextField(
                controller: _larguraController,

                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                decoration: const InputDecoration(
                  labelText: 'Largura',
                  prefixIcon: Icon(Icons.straighten),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: _alturaController,

                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                decoration: const InputDecoration(
                  labelText: 'Altura',
                  prefixIcon: Icon(Icons.height),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              ElevatedButton.icon(
                onPressed: _calcularArea,

                icon: const Icon(Icons.calculate),

                label: const Text('Calcular Área'),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
              ),

              const SizedBox(height: 16),

              Text(
                'Área: ${_area.toStringAsFixed(2)}',

                style:
                    Theme.of(context).textTheme.headlineMedium,
              ),

              const Divider(height: 50),

              const Text(
                'Contador',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Você pressionou o botão esta quantidade de vezes:',
              ),

              Text(
                '$_counter',

                style:
                    Theme.of(context).textTheme.headlineMedium,
              ),

              const Divider(height: 50),

              const Text(
                '5.1 Lista de Compras',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: _itemController,

                decoration: const InputDecoration(
                  labelText: 'Digite um item',
                  prefixIcon:
                      Icon(Icons.shopping_cart),
                  border: OutlineInputBorder(),
                ),

                onSubmitted: (_) => _adicionarItem(),
              ),

              const SizedBox(height: 10),

              ElevatedButton.icon(
                onPressed: _adicionarItem,

                icon: const Icon(Icons.add),

                label: const Text('Adicionar Item'),
              ),

              const SizedBox(height: 10),

              ListView.builder(
                shrinkWrap: true,

                physics:
                    const NeverScrollableScrollPhysics(),

                itemCount: _listaCompras.length,

                itemBuilder: (context, index) {
                  return ListTile(

                    leading: Checkbox(
                      value: _comprado[index],

                      onChanged: (value) {
                        setState(() {
                          _comprado[index] =
                              value ?? false;
                        });
                      },
                    ),

                    title: Text(
                      _listaCompras[index],

                      style: TextStyle(
                        decoration: _comprado[index]
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),

                    trailing: IconButton(
                      onPressed: () =>
                          _removerItem(index),

                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                    ),
                  );
                },
              ),

              const Divider(height: 50),

              const Text(
                '5.2 Cadastro de Tarefas Diárias',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              TextField(
                controller: _tarefaController,

                decoration: const InputDecoration(
                  labelText: 'Nome da tarefa',
                  prefixIcon: Icon(Icons.task),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: _descricaoController,

                maxLines: 2,

                decoration: const InputDecoration(
                  labelText: 'Descrição',
                  prefixIcon: Icon(Icons.description),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              const Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  'Prioridade:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              RadioListTile<String>(
                title: const Text('Baixa'),

                value: 'Baixa',

                groupValue: _prioridadeSelecionada,

                onChanged: (value) {
                  setState(() {
                    _prioridadeSelecionada =
                        value!;
                  });
                },
              ),

              RadioListTile<String>(
                title: const Text('Média'),

                value: 'Média',

                groupValue: _prioridadeSelecionada,

                onChanged: (value) {
                  setState(() {
                    _prioridadeSelecionada =
                        value!;
                  });
                },
              ),

              RadioListTile<String>(
                title: const Text('Alta'),

                value: 'Alta',

                groupValue: _prioridadeSelecionada,

                onChanged: (value) {
                  setState(() {
                    _prioridadeSelecionada =
                        value!;
                  });
                },
              ),

              ElevatedButton.icon(
                onPressed: _adicionarTarefa,
                icon: const Icon(Icons.add),
                label: const Text('Adicionar Tarefa'),
              ),

              const SizedBox(height: 10),

              ListView.builder(
                shrinkWrap: true,

                physics:
                    const NeverScrollableScrollPhysics(),

                itemCount: _tarefas.length,

                itemBuilder: (context, index) {
                  return ListTile(

                    leading: Checkbox(
                      value: _concluidas[index],

                      onChanged: (value) {
                        setState(() {
                          _concluidas[index] =
                              value ?? false;
                        });
                      },
                    ),

                    title: Text(
                      _tarefas[index],

                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,

                        decoration:
                            _concluidas[index]
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                      ),
                    ),

                    subtitle: Text(
                      '${_descricoes[index]}\n'
                      'Prioridade: ${_prioridades[index]}',
                    ),

                    trailing: IconButton(
                      onPressed: () =>
                          _removerTarefa(index),

                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,

        children: [

          FloatingActionButton(
            onPressed: _incrementCounter,
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),

          const SizedBox(width: 16),

          FloatingActionButton(
            onPressed: _decreaseCounter,
            tooltip: 'Decrease',
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
