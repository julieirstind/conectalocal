import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'constantes.dart';

Future<void> _abrirTela(BuildContext context, Widget tela) {
  return Navigator.of(context).push<void>(
    MaterialPageRoute<void>(builder: (_) => tela),
  );
}

Future<void> _voltar(BuildContext context) async {
  await Navigator.of(context).maybePop();
}

Future<void> _voltarParaEscolha(BuildContext context) {
  return Navigator.of(context).pushAndRemoveUntil<void>(
    MaterialPageRoute<void>(builder: (_) => const EscolhaPerfilScreen()),
    (_) => false,
  );
}

class _ToqueUnico extends StatefulWidget {
  const _ToqueUnico({
    required this.onTap,
    required this.child,
    this.borderRadius,
  });

  final Future<void> Function(BuildContext context) onTap;
  final Widget child;
  final BorderRadius? borderRadius;

  @override
  State<_ToqueUnico> createState() => _ToqueUnicoState();
}

class _ToqueUnicoState extends State<_ToqueUnico> {
  bool _ocupado = false;

  Future<void> _executar() async {
    if (_ocupado) return;
    setState(() => _ocupado = true);
    try {
      await widget.onTap(context);
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: widget.borderRadius,
      onTap: _executar,
      child: widget.child,
    );
  }
}

class EscolhaPerfilScreen extends StatelessWidget {
  const EscolhaPerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: corFundoTela,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 390),
            child: Column(
              children: [
                const Spacer(flex: 2),
                const _MarcaConecta(),
                const Spacer(),
                _BotaoPerfil(
                  texto: 'Sou Cliente',
                  onTap: (context) async {
                    await Navigator.of(context).pushReplacementNamed('/localizacao');
                  },
                ),
                const SizedBox(height: 22),
                _BotaoPerfil(
                  texto: 'Sou Empreendedor',
                  onTap: (context) =>
                      _abrirTela(context, const MenuEmpreendedorScreen()),
                ),
                const Spacer(flex: 3),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MarcaConecta extends StatelessWidget {
  const _MarcaConecta();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 161,
      child: imagemOuCinza(
        'assets/conecta_local_logo.png',
        fit: BoxFit.contain,
      ),
    );
  }
}

class _BotaoPerfil extends StatelessWidget {
  const _BotaoPerfil({required this.texto, required this.onTap});

  final String texto;
  final Future<void> Function(BuildContext context) onTap;

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: 0.63,
      child: SizedBox(
        height: 58,
        child: Material(
          color: corTitulo,
          shape: const StadiumBorder(),
          child: _ToqueUnico(
            borderRadius: BorderRadius.circular(32),
            onTap: onTap,
            child: Center(
              child: Text(
                texto,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CabecalhoEmpreendedor extends StatelessWidget {
  const _CabecalhoEmpreendedor({required this.titulo});

  final String titulo;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: _ToqueUnico(
              onTap: (context) => _voltar(context),
              child: const SizedBox(
                width: 56,
                height: 56,
                child: Icon(Icons.arrow_back_ios_new, color: corTitulo, size: 22),
              ),
            ),
          ),
          Text(
            titulo,
            style: const TextStyle(
              color: corTitulo,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class MenuEmpreendedorScreen extends StatelessWidget {
  const MenuEmpreendedorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: corFundoTela,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 390),
            child: Column(
              children: [
                const _CabecalhoEmpreendedor(titulo: 'Menu'),
                _item(
                  context,
                  Icons.pie_chart,
                  'Visão Geral',
                  () => _abrirTela(context, const VisaoGeralIndicadoresScreen()),
                  selecionado: true,
                ),
                _item(
                  context,
                  Icons.archive_outlined,
                  'eCommerce',
                  () => _abrirTela(context, const EcommerceScreen()),
                ),
                _item(
                  context,
                  Icons.folder_outlined,
                  'Projetos',
                  () => _abrirTela(context, const ProjetosScreen()),
                ),
                _item(
                  context,
                  Icons.badge_outlined,
                  'Conta',
                  () async => mostrarAviso(context),
                ),
                _item(
                  context,
                  Icons.groups_outlined,
                  'Corporação',
                  () async => mostrarAviso(context),
                ),
                _item(
                  context,
                  Icons.article_outlined,
                  'Blog',
                  () async => mostrarAviso(context),
                ),
                _item(
                  context,
                  Icons.chat_bubble_outline,
                  'Social',
                  () async => mostrarAviso(context),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 48),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: _ToqueUnico(
                      onTap: (context) async => mostrarAviso(context),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                        child: Text('Followers', style: TextStyle(fontSize: 14)),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: _ToqueUnico(
                    onTap: (context) => _voltarParaEscolha(context),
                    child: const Padding(
                      padding: EdgeInsets.fromLTRB(26, 4, 16, 12),
                      child: Text(
                        'Sair',
                        style: TextStyle(color: corTitulo, fontSize: 18),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _item(
    BuildContext context,
    IconData icone,
    String texto,
    Future<void> Function() acao, {
    bool selecionado = false,
  }) {
    return _ToqueUnico(
      onTap: (_) => acao(),
      child: Container(
        height: 38,
        decoration: BoxDecoration(
          color: selecionado ? const Color(0xFFF0F0F0) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            if (!selecionado)
              const Icon(Icons.chevron_right, size: 18, color: Colors.black38),
            Icon(icone, size: 18, color: Colors.black87),
            const SizedBox(width: 8),
            Text(texto, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}

class VisaoGeralIndicadoresScreen extends StatelessWidget {
  const VisaoGeralIndicadoresScreen({super.key});

  static const _dados = [
    ('Visualizações', '7,265', '+11.01%', Color(0xFFE6F1FC)),
    ('Visitas', '3,671', '-0.03%', Color(0xFFEEEEFC)),
    ('Novos Usuários', '256', '+15.03%', Color(0xFFE6F1FC)),
    ('Usuários Ativos', '2,318', '+6.08%', Color(0xFFEEEEFC)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: corFundoTela,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 390),
            child: Column(
              children: [
                const _CabecalhoEmpreendedor(titulo: 'Visão Geral'),
                const SizedBox(height: 26),
                for (final dado in _dados) _cartao(dado),
                const Spacer(),
                _BotaoAcao(
                  texto: 'Continuar',
                  onTap: () => _abrirTela(context, const VisaoGeralTrafegoScreen()),
                ),
                const SizedBox(height: 38),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _cartao((String, String, String, Color) dado) {
    return Container(
      width: 170,
      height: 60,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: dado.$4,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(dado.$1, style: const TextStyle(fontSize: 11)),
          Row(
            children: [
              Text(dado.$2, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              const Spacer(),
              Text(dado.$3, style: const TextStyle(fontSize: 9)),
              const SizedBox(width: 4),
              const Icon(Icons.trending_up, size: 12),
            ],
          ),
        ],
      ),
    );
  }
}

class VisaoGeralTrafegoScreen extends StatelessWidget {
  const VisaoGeralTrafegoScreen({super.key});

  static const _cores = [
    Color(0xFF6511AE),
    Color(0xFF9718A5),
    Color(0xFFEF198A),
    Color(0xFFE8E8E8),
    Color(0xFF4A0AA8),
    Color(0xFF7009B4),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: corFundoTela,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 390),
            child: Column(
              children: [
                const _CabecalhoEmpreendedor(titulo: 'Visão Geral'),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 16),
                    children: [
                      _websiteCard(),
                      const SizedBox(height: 12),
                      _locationCard(),
                    ],
                  ),
                ),
                _BotaoAcao(
                  texto: 'Continuar',
                  onTap: () async => mostrarAviso(context),
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _websiteCard() {
    const sources = ['Google', 'YouTube', 'Instagram', 'Pinterest', 'Facebook', 'X'];
    const values = [0.28, 0.52, 0.38, 0.65, 0.44, 0.72];
    return Card(
      elevation: 0,
      color: const Color(0xFFFCFCFC),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Tráfego por website', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            for (var i = 0; i < sources.length; i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  children: [
                    SizedBox(width: 88, child: Text(sources[i], style: const TextStyle(fontSize: 10))),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: SizedBox(
                          width: 90,
                          child: LinearProgressIndicator(
                            value: values[i],
                            minHeight: 2,
                            color: Colors.black87,
                            backgroundColor: const Color(0xFFE2E2E2),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _locationCard() {
    const lugares = [
      ('Jd Itália', 0),
      ('Centro', 1),
      ('Flamboyant', 2),
      ('Jd Sta Genebra', 3),
      ('Nova Veneza', 4),
      ('Pq das Universidades', 5),
    ];
    return Card(
      elevation: 0,
      color: const Color(0xFFFCFCFC),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Tráfego por localização', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('January, 2021', style: TextStyle(fontSize: 9, color: Colors.black54)),
                      Text('Bairros mais vistos', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                const Text('+98%', style: TextStyle(color: Colors.blue, fontSize: 10)),
                CustomPaint(size: const Size(54, 20), painter: const _MiniLinhaPainter()),
              ],
            ),
            const SizedBox(height: 14),
            Center(
              child: SizedBox(
                width: 168,
                height: 168,
                child: CustomPaint(painter: _PizzaPainter(_cores)),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                const Expanded(
                  child: Text('List countries', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                ),
                _ToqueUnico(
                  onTap: (context) async => mostrarAviso(context),
                  child: const SizedBox(
                    width: 30,
                    height: 30,
                    child: Icon(Icons.equalizer, size: 16, color: Colors.black54),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: [
                for (final lugar in lugares)
                  SizedBox(
                    width: 120,
                    child: Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: _cores[lugar.$2],
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(child: Text(lugar.$1, style: const TextStyle(fontSize: 9))),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PizzaPainter extends CustomPainter {
  const _PizzaPainter(this.cores);

  final List<Color> cores;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final paint = Paint()..style = PaintingStyle.fill;
    const fractions = [0.25, 0.08, 0.12, 0.30, 0.13, 0.12];
    var start = -math.pi / 2;
    for (var i = 0; i < fractions.length; i++) {
      paint.color = cores[i];
      final sweep = fractions[i] * math.pi * 2;
      canvas.drawArc(bounds, start, sweep, true, paint);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _PizzaPainter oldDelegate) => false;
}

class _MiniLinhaPainter extends CustomPainter {
  const _MiniLinhaPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..moveTo(0, size.height * 0.8)
      ..lineTo(size.width * 0.2, size.height * 0.65)
      ..lineTo(size.width * 0.36, size.height * 0.75)
      ..lineTo(size.width * 0.55, size.height * 0.3)
      ..lineTo(size.width * 0.72, size.height * 0.45)
      ..lineTo(size.width, size.height * 0.08);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _MiniLinhaPainter oldDelegate) => false;
}

class EcommerceScreen extends StatelessWidget {
  const EcommerceScreen({super.key});

  static const _produtos = [
    ('TMA-2 HD Wireless', 'R$120,00', 'assets/produto_headphone_1.png'),
    ('TMA-2 HD Wireless', 'R$50,00', 'assets/produto_cabo.png'),
    ('Furadeira elétrica', 'R$250,00', 'assets/produto_furadeira.png'),
    ('Headphone TMA-2', 'R$120,00', 'assets/produto_headphone_2.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: corFundoTela,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 390),
            child: Column(
              children: [
                const _CabecalhoEmpreendedor(titulo: 'E-COMMERCE'),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 24,
                            backgroundColor: Color(0xFFCCCCCC),
                            child: Icon(Icons.headphones, color: Colors.black87),
                          ),
                          const SizedBox(width: 14),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Shopping dos eletrônicos', style: TextStyle(fontSize: 14)),
                                SizedBox(height: 4),
                                Row(
                                  children: [
                                    Text('Loja oficial', style: TextStyle(fontSize: 11)),
                                    SizedBox(width: 5),
                                    Icon(Icons.verified, color: Colors.blue, size: 14),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.star, color: corEstrela, size: 18),
                          const Text('4.6'),
                        ],
                      ),
                      const SizedBox(height: 22),
                      const Row(
                        children: [
                          Icon(Icons.location_on_outlined, size: 18, color: Colors.black54),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Rua Benjamin Constant, 123 - Centro, Campinas-SP',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const Row(
                        children: [
                          Expanded(
                            child: Text('Horário de\nfuncionamento', style: TextStyle(color: Colors.black54)),
                          ),
                          Expanded(
                            child: Text('09:00 - 19:00\n(Segunda-feira a Sábado)', style: TextStyle(fontSize: 12)),
                          ),
                        ],
                      ),
                      const Divider(height: 32),
                      _ToqueUnico(
                        onTap: (context) async => mostrarAviso(context),
                        child: const Row(
                          children: [
                            Expanded(
                              child: Text('Itens Disponíveis', style: TextStyle(fontSize: 14)),
                            ),
                            Icon(Icons.chevron_right),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _produtos.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.75,
                        ),
                        itemBuilder: (context, index) {
                          final produto = _produtos[index];
                          return _CartaoProduto(
                            nome: produto.$1,
                            preco: produto.$2,
                            caminhoImagem: produto.$3,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: _BotaoAcao(
                          texto: 'Editar',
                          contorno: true,
                          onTap: () async => mostrarAviso(context),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _BotaoAcao(
                          texto: 'Continuar',
                          onTap: () async => mostrarAviso(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CartaoProduto extends StatelessWidget {
  const _CartaoProduto({
    required this.nome,
    required this.preco,
    required this.caminhoImagem,
  });

  final String nome;
  final String preco;
  final String caminhoImagem;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Center(
                child: imagemOuCinza(
                  caminhoImagem,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Text(nome, maxLines: 2, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 4),
            Text(preco, style: const TextStyle(color: Colors.red, fontSize: 12)),
            Row(
              children: [
                const Icon(Icons.star, color: corEstrela, size: 12),
                const Text(' 4.6   86 Reviews', style: TextStyle(fontSize: 9)),
                const Spacer(),
                _ToqueUnico(
                  onTap: (context) async => mostrarAviso(context),
                  child: const SizedBox(
                    width: 22,
                    height: 22,
                    child: Icon(Icons.more_vert, size: 14),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ProjetosScreen extends StatelessWidget {
  const ProjetosScreen({super.key});

  static const _projetos = [
    ('Cafeteria Aroma', 'Padaria Central - Campinas'),
    ('Loja Fashion 2000', 'Valinhos - SP'),
    ('Oficina Auto Tech', 'Jundiaí - SP'),
    ('COBENGE', 'Puc 1 - Campinas'),
    ('Evento Food-Truck', 'Centro, Campinas - SP'),
    ('Expo de Negócios', 'Campinas - SP'),
    ('Evento dia das mães', 'Valinhos - SP'),
    ('Doação de alimentos', 'Jundiaí - SP'),
    ('Feira Acadêmica', 'Puc 1 - Campinas'),
    ('Doação', 'Juiz de Fora - MG'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: corFundoTela,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 390),
            child: Column(
              children: [
                const _CabecalhoEmpreendedor(titulo: 'Projetos'),
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 22, 16, 14),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Movimentações do negócio',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      _controle(context, Icons.add),
                      _controle(context, Icons.filter_list),
                      _controle(context, Icons.sort),
                      const Spacer(),
                      SizedBox(
                        width: 130,
                        height: 30,
                        child: TextField(
                          onTap: () => mostrarAviso(context),
                          readOnly: true,
                          decoration: InputDecoration(
                            hintText: 'Procurar',
                            hintStyle: const TextStyle(fontSize: 10),
                            prefixIcon: const Icon(Icons.search, size: 14),
                            contentPadding: EdgeInsets.zero,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(18),
                              borderSide: const BorderSide(color: Color(0xFFE5E5E5)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(18),
                              borderSide: const BorderSide(color: Color(0xFFE5E5E5)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 22),
                  child: Row(
                    children: [
                      Expanded(child: Text('Projeto', style: TextStyle(color: Colors.black45, fontSize: 9))),
                      Expanded(child: Text('Localização', style: TextStyle(color: Colors.black45, fontSize: 9))),
                    ],
                  ),
                ),
                const Divider(height: 12, indent: 18, endIndent: 18),
                Expanded(
                  child: ListView.builder(
                    itemCount: _projetos.length,
                    itemBuilder: (context, index) => Container(
                      color: index == 4 ? const Color(0xFFF0F0F0) : Colors.transparent,
                      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                      child: Row(
                        children: [
                          Expanded(child: Text(_projetos[index].$1, style: const TextStyle(fontSize: 9))),
                          Expanded(child: Text(_projetos[index].$2, style: const TextStyle(fontSize: 9))),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 22),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _pagina(context, Icons.chevron_left),
                      _pagina(context, Icons.chevron_right),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _controle(BuildContext context, IconData icon) {
    return _ToqueUnico(
      onTap: (context) async => mostrarAviso(context),
      child: SizedBox(
        width: 24,
        height: 30,
        child: Icon(icon, size: 14, color: Colors.black87),
      ),
    );
  }

  Widget _pagina(BuildContext context, IconData icon) {
    return SizedBox(
      width: 105,
      height: 28,
      child: OutlinedButton(
        onPressed: () => mostrarAviso(context),
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          side: const BorderSide(color: Color(0xFFE8E8E8)),
        ),
        child: Icon(icon, size: 14, color: Colors.black),
      ),
    );
  }
}

class _BotaoAcao extends StatelessWidget {
  const _BotaoAcao({
    required this.texto,
    required this.onTap,
    this.contorno = false,
  });

  final String texto;
  final Future<void> Function(BuildContext context) onTap;
  final bool contorno;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Material(
        color: contorno ? Colors.white : const Color(0xFF21A79D),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: contorno ? const Color(0xFF19324D) : const Color(0xFF21A79D)),
        ),
        child: _ToqueUnico(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: Center(
            child: Text(
              texto,
              style: TextStyle(
                color: contorno ? const Color(0xFF19324D) : Colors.white,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
