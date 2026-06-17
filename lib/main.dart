import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // Tirar o banner do debug
      home: LoginTela(),
    );
  }
}

class LoginTela extends StatefulWidget {
  const LoginTela({super.key});

  @override
  State<LoginTela> createState() => _LoginTelaState();
}

class CadastroTela extends StatelessWidget {
  const CadastroTela({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Criar Conta'),
        backgroundColor: AppCores.corPrimaria,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Tela de Cadastro',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

class InicialTela extends StatelessWidget {
  const InicialTela({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Página Inicial'),
        backgroundColor: AppCores.corPrimaria,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Dashboard Inicial',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

class _LoginTelaState extends State<LoginTela> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();

    @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppCores.corFundo,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                // Garante que o conteúdo tenha no mínimo 100% da altura da tela
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 32),
                      Center(
                        child: ImageIcon(
                          const AssetImage('assets/icons/portrait2.png'),
                          size: 100.0,
                          color: AppCores.corPrimaria,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // O Expanded força o Container a ocupar 100% do espaço que sobrou abaixo
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 16.0),
                          child: Container(
                            padding: const EdgeInsets.all(16.0), 
                            decoration: const BoxDecoration(
                              color: Colors.white, 
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const SizedBox(height: 20),
                                Text(
                                  "Bem-Vindo de Volta",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: AppCores.corTexto,
                                    height: 1.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  "Faça Login com sua conta",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: AppCores.corTextoCinza,
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 40),
                                
                                _buildCampo(
                                  controller: _emailController,
                                  label: 'Digite seu email',
                                  iconPath: 'assets/icons/icon(31).png',
                                ),
                                const SizedBox(height: 16),
                                
                                _buildCampo(
                                  controller: _senhaController,
                                  label: 'Digite sua senha',
                                  iconPath: 'assets/icons/icon(28).png',
                                  obscureText: true,
                                ),
                                TextButton(
                                  onPressed: () {
                                    // Sua ação de esqueci a senha
                                  },
                                  style: TextButton.styleFrom(
                                    foregroundColor: AppCores.corTextoCinza,
                                    padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8.0), // Zerei o horizontal para alinhar perfeitamente à borda
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                  child: const Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'Esqueceu sua senha?',
                                          textAlign: TextAlign.right,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                
                                const SizedBox(height: 100),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => const InicialTela()),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppCores.corPrimaria,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(vertical: 18),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14)
                                    ),
                                    elevation: 6,
                                  ),
                                  child: const Text(
                                    "Entrar",
                                    style: TextStyle(
                                      fontFamily: "Inter",
                                      fontSize: 19,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 2,
                                    ),
                                  ), 
                                ),
                                const SizedBox(height: 40.0),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center, // Centraliza o conjunto na tela
                                  children: [
                                    Text(
                                      "Não tem uma conta? ",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: AppCores.corTextoCinza, // Texto fixo não clicável
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => const CadastroTela()),
                                        );
                                      },
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero, // Remove espaçamentos extras
                                        minimumSize: const Size(0, 0),
                                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                        foregroundColor: AppCores.corPrimaria, // Cor do efeito de clique
                                      ),
                                      child: Text(
                                        "Cadastre-se",
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: AppCores.corPrimaria, // Texto clicável destacado
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                
                              ],
                            ),
                          ),
                        ),
                      ),
                    ]
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }


  // Função auxiliar atualizada para gerenciar a mudança visual de linha inferior e cores unificadas
  Widget _buildCampo({
    required TextEditingController controller,
    required String label,
    required String iconPath, // Passamos o caminho do asset para controlar o estado do ícone
    bool obscureText = false,
  }) {
    // Usamos um FocusNode local para descobrir quando este input específico ganhou o foco do usuário
    return Focus(
      onFocusChange: (hasFocus) {
        // Força a atualização da tela para pintar o ícone com a nova cor junto com a linha
        setState(() {});
      },
      child: Builder(
        builder: (context) {
          // Verifica se este campo específico está selecionado
          final bool isFocused = Focus.of(context).hasFocus;
          // Define a cor de todo o conjunto (Ícone, Texto e Linha) baseado no foco
          final Color corAtiva = isFocused ? AppCores.corPrimaria : AppCores.corTextoCinza;

          return TextField(
            controller: controller,
            obscureText: obscureText,
            cursorColor: AppCores.corPrimaria, 
            decoration: InputDecoration(
              labelText: label,
              labelStyle: TextStyle(color: AppCores.corTextoCinza), 
              floatingLabelStyle: const TextStyle(color: AppCores.corPrimaria), 
              
              // O ícone agora muda de cor perfeitamente junto com o input
              prefixIcon: Padding(
                padding: const EdgeInsets.only(right: 12.0, bottom: 4.0),
                child: ImageIcon(
                  AssetImage(iconPath),
                  color: corAtiva, 
                  size: 30.0,
                ),
              ),
              prefixIconConstraints: const BoxConstraints(
                minWidth: 0,
                minHeight: 0,
              ),
              
              filled: false, 
              
              // Configuração para exibir apenas a linha de baixo (Underline)
              border: UnderlineInputBorder(
                borderSide: BorderSide(color: AppCores.corTextoCinza.withOpacity(0.5)),
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: AppCores.corTextoCinza.withOpacity(0.5)),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(
                  color: AppCores.corPrimaria, // Cor da linha inferior quando selecionado
                  width: 2.0,
                ),
              ),
            ),
          );
        }
      ),
    );
  }
}

class AppCores {
  static const corFundo = Color.fromARGB(255, 244, 244, 244); 
  static const corTexto = Color.fromARGB(255, 12, 12, 12); 
  static const corPrimaria = Color.fromARGB(255, 127, 25, 251); 
  static const corSecundaria = Color.fromARGB(255, 115, 8, 198); 
  static const corTextoCinza = Color.fromARGB(255, 114, 114, 114); 
}
