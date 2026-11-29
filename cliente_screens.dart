import 'package:flutter/material.dart';

import 'constantes.dart';
import 'segunda_tela_page.dart';

const Color _corCartaoLoja = Color(0xFFB9E2DF);
const Color _corBarraInferior = Color(0xFF2E9B90);

final Expando<bool> _navegacaoEmAndamento = Expando<bool>();

Future<void> navegarRotaClienteUmaVez(
  BuildContext context,
  String rota,
) async {
  if (ModalRoute.of(context)?.settings.name == rota) return;
  if (_navegacaoEmAndamento[context] == true) return;
  _navegacaoEmAndamento[context] = true;
  try {
    await Navigator.of(context).pushNamed(rota);
  } finally {
    _navegacaoEmAndamento[context] = false;
  }
}

class LojasScreen extends StatelessWidget {
  const LojasScreen({super.key});

  static const _lojas = <_Loja>[
    _Loja(
      nome: 'Márcia Store',
      descricao: 'Loja de roupas femininas',
      caminhoLogo: 'assets/marcia_logo.png',
    ),
    _Loja(
      nome: 'Avalia Car',
      descricao: 'Mecânico, especialista em carros',
      caminhoLogo: 'assets/avalia_car_logo.png',
    ),
    _Loja(
      nome: 'UrbanFix',
      descricao: 'Loja de materiais de construção',
      caminhoLogo: 'assets/urbanfix_logo.png',
    ),
    _Loja(
      nome: 'Prime Food',
      descricao: 'Restaurante americano',
      caminhoLogo: 'assets/prime_food_logo.png',
    ),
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
                _cabecalho(context),
                _linhaOrdenacao(context),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                    children: [
                      for (final loja in _lojas) _cartaoLoja(context, loja),
                    ],
                  ),
                ),
                _barraInferior(context),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _cabecalho(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 8, 16, 8),
      child: Row(
        children: [
          _botaoSeta(context),
          const SizedBox(width: 10),
          Expanded(
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              elevation: 1,
              child: SizedBox(
                height: 44,
                child: Row(
                  children: [
                    const Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: 14),
                        child: Text(
                          'Procure sua loja ou produto favorito',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Color(0xFFBDBDBD),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                    _iconeRedondo(
                      context,
                      Icons.search,
                      tamanho: 36,
                      fundo: const Color(0xFFFFFFFF),
                      cor: const Color(0xFF3FA79D),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _botaoSeta(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).maybePop(),
      borderRadius: BorderRadius.circular(20),
      child: const SizedBox(
        width: 40,
        height: 44,
        child: Icon(
          Icons.arrow_back_ios_new,
          color: Color(0xFF2BA39B),
          size: 23,
        ),
      ),
    );
  }

  Widget _linhaOrdenacao(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
      child: Row(
        children: [
          const Text(
            'Ordenar',
            style: TextStyle(
              color: Color(0xFF5F5F5F),
              fontSize: 11,
            ),
          ),
          const SizedBox(width: 8),
          _botaoPreto(
            context,
            'A-Z',
            largura: 54,
            altura: 30,
          ),
          const SizedBox(width: 8),
          _iconeRedondo(
            context,
            Icons.favorite_border,
            tamanho: 36,
            fundo: const Color(0xFFF0F0F0),
          ),
          const SizedBox(width: 8),
          _iconeRedondo(
            context,
            Icons.star_outline,
            tamanho: 36,
            fundo: const Color(0xFFF0F0F0),
          ),
          const Spacer(),
          const Text(
            'Lojas',
            style: TextStyle(
              color: Color(0xFF2BA39B),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _cartaoLoja(BuildContext context, _Loja loja) {
    return Container(
      height: 124,
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: _corCartaoLoja,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 112,
              height: 100,
              child: imagemOuCinza(
                loja.caminhoLogo,
                fit: BoxFit.contain,
                icone: Icons.storefront,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(
                  loja.nome,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  loja.descricao,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 12,
                    height: 1.15,
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    _botaoPreto(
                      context,
                      'Info',
                      largura: 64,
                      altura: 32,
                      loja: loja,
                    ),
                    const Spacer(),
                    _iconeCartao(
                      context,
                      Icons.camera_alt_outlined,
                    ),
                    const SizedBox(width: 4),
                    _iconeCartao(
                      context,
                      Icons.info_outline,
                    ),
                    const SizedBox(width: 4),
                    _iconeCartao(
                      context,
                      Icons.help_outline,
                    ),
                    const SizedBox(width: 4),
                    _iconeCartao(
                      context,
                      Icons.favorite_border,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _botaoPreto(
    BuildContext context,
    String texto, {
    required double largura,
    required double altura,
    _Loja? loja,
  }) {
    return SizedBox(
      width: largura,
      height: altura,
      child: Material(
        color: Colors.black,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: () {
            if (loja?.nome == 'Márcia Store') {
              navegarRotaClienteUmaVez(context, '/perfil-loja');
            } else {
              mostrarAviso(context);
            }
          },
          borderRadius: BorderRadius.circular(16),
          child: Center(
            child: Text(
              texto,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _iconeRedondo(
    BuildContext context,
    IconData icone, {
    required double tamanho,
    required Color fundo,
    Color cor = Colors.black87,
  }) {
    return InkWell(
      // TODO: implementar a ação desta especificação sem navegar agora.
      onTap: () => mostrarAviso(context),
      borderRadius: BorderRadius.circular(tamanho / 2),
      child: Container(
        width: tamanho,
        height: tamanho,
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: fundo,
          shape: BoxShape.circle,
          border: fundo == const Color(0xFFFFFFFF)
              ? Border.all(color: const Color(0xFFE2E2E2))
              : null,
        ),
        child: Icon(icone, size: 17, color: cor),
      ),
    );
  }

  Widget _iconeCartao(BuildContext context, IconData icone) {
    return InkWell(
      // TODO: implementar a ação desta especificação sem navegar agora.
      onTap: () => mostrarAviso(context),
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        width: 28,
        height: 28,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.black87, width: 1),
          ),
          child: Icon(icone, size: 14, color: Colors.black87),
        ),
      ),
    );
  }

  Widget _barraInferior(BuildContext context) {
    Widget item(IconData icone) {
      return Expanded(
        child: InkWell(
          onTap: () {
            if (icone == Icons.home_outlined) {
              navegarRotaClienteUmaVez(context, '/localizacao');
            } else {
              mostrarAviso(context);
            }
          },
          child: Center(
            child: Icon(icone, size: 24, color: Colors.white),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Material(
        color: _corBarraInferior,
        borderRadius: BorderRadius.circular(24),
        child: SizedBox(
          height: 48,
          child: Row(
            children: [
              item(Icons.home_outlined),
              item(Icons.chat_bubble_outline),
              item(Icons.person_outline),
              item(Icons.calendar_today_outlined),
            ],
          ),
        ),
      ),
    );
  }
}

class _Loja {
  final String nome;
  final String descricao;
  final String caminhoLogo;

  const _Loja({
    required this.nome,
    required this.descricao,
    required this.caminhoLogo,
  });
}

class RotaScreen extends StatelessWidget {
  const RotaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SegundaTelaPage();
  }
}

class InstagramScreen extends StatelessWidget {
  const InstagramScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: corFundoTela,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: corTitulo,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('Instagram'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text('Instagram'),
      ),
    );
  }
}

class WhatsAppScreen extends StatelessWidget {
  const WhatsAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: corFundoTela,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: corTitulo,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('WhatsApp'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text('WhatsApp'),
      ),
    );
  }
}
