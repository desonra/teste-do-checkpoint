import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class produto_Widget extends StatelessWidget {
  final String imagemPath;
  final String titulo;
  final String preco;

  const produto_Widget({
    super.key,
    required this.imagemPath,
    required this.titulo,
    required this.preco,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(
        24.0,
      ), // Espaçamento entre um produto e outro
      decoration: BoxDecoration(
        color: Colors.white, // Fundo branco para a área da imagem
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: const Color(
              0xFFFF00D4,
            ).withOpacity(0.05), // Leve brilho rosado/roxo como na imagem
            blurRadius: 15,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(0.0),
            child: Image.asset(imagemPath, height: 400, fit: BoxFit.contain),
          ),

          // Área de Texto (Fundo Cinza Claro)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 20.0,
            ),
            decoration: const BoxDecoration(
              color: Color(0xFFFEFEFEF), // Cinza clarinho
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: GoogleFonts.orbitron(
                    fontSize: 20,
                    fontWeight: FontWeight.bold, // Negrito
                    color: const Color(0xFF090129), // Azul marinho muito escuro
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  preco,
                  style: GoogleFonts.poppins(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF16162E),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
