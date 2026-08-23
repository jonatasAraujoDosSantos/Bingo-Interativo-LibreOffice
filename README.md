# 🎱 Bingo Interativo — LibreOffice Calc

Painel de Bingo interativo desenvolvido em **LibreOffice Calc** com **LibreOffice Basic**, utilizando automação de eventos, manipulação de células e recursos de apresentação para criar uma experiência simples e visual para uso em partidas de Bingo.

> **Projeto de portfólio:** demonstra desenvolvimento de automações em planilhas, lógica de programação, organização de dados em células e criação de uma interface voltada para apresentação.

![Prévia do painel](imagens/painel-bingo.png)

## ✨ Funcionalidades

- Marcação dos números de **1 a 75**.
- Destaque visual dos números já marcados.
- Exibição do **último número sorteado** em `K23`.
- Histórico sequencial dos números sorteados em `B32`.
- Remoção individual de números do histórico.
- Atualização automática do último número quando o último item é removido.
- Limpeza completa do painel.
- Modo de apresentação em tela cheia.
- Ocultação/alternância dos cabeçalhos de linhas e colunas.
- Zoom configurado para apresentação.
- Código separado em módulos para facilitar manutenção.

## 🛠️ Tecnologias e conceitos

- **LibreOffice Calc**
- **LibreOffice Basic**
- **UNO API**
- Macros e eventos de planilha
- Manipulação de células e intervalos
- Validação de números
- Controle de estado visual
- Histórico sequencial
- Automação da interface do LibreOffice

## 📐 Estrutura do painel

O painel utiliza cinco colunas de números:

| Faixa | Coluna |
|---|---|
| 01–15 | B |
| 16–30 | E |
| 31–45 | H |
| 46–60 | K |
| 61–75 | N |

As principais áreas de controle são:

- `K23` → último número sorteado
- `B32` → histórico dos números sorteados

## 📁 Estrutura do projeto

```text
Bingo-Interativo-LibreOffice/
├── README.md
├── LICENSE
├── .gitignore
│
├── projeto/
│   └── Painel_Bingo_75.ods
│
├── macros/
│   ├── Bingo.bas
│   ├── Painel.bas
│   └── Apresentacao.bas
│
├── docs/
│   ├── INSTALACAO.md
│   └── TESTES.md
│
└── imagens/
    └── painel-bingo.png
```

## 🚀 Como utilizar

1. Instale uma versão atual do LibreOffice.
2. Baixe o arquivo `projeto/Painel_Bingo_75.ods`.
3. Abra o arquivo no **LibreOffice Calc**.
4. Permita a execução de macros quando o LibreOffice solicitar.
5. Na aba **Painel**, selecione os números para marcar.
6. Use o botão de limpeza para iniciar uma nova rodada.
7. Use o modo de apresentação quando o painel for exibido em uma tela ou projetor.

Para instalação detalhada, consulte [`docs/INSTALACAO.md`](docs/INSTALACAO.md).

## 🧩 Organização das macros

### `Bingo.bas`

Responsável pela lógica principal:

- identificação das células válidas do painel;
- marcação e desmarcação;
- atualização do último número;
- inclusão no histórico;
- remoção do histórico;
- identificação do último item restante.

### `Painel.bas`

Responsável pela manutenção do painel:

- remoção das marcações;
- limpeza do último número;
- limpeza do histórico.

### `Apresentacao.bas`

Responsável pelo modo de apresentação:

- tela cheia;
- cabeçalhos de linhas/colunas;
- zoom de 150%.

## 🔄 Fluxo da aplicação

```text
Usuário seleciona um número
          ↓
Evento da planilha é acionado
          ↓
Número é validado (1–75)
          ↓
Célula pertence ao painel?
       ↙       ↘
     Não        Sim
     ↓           ↓
   Ignora    Marca/Desmarca
                 ↓
        Atualiza histórico
                 ↓
        Atualiza K23 / B32
```

## 🧪 Testes

O projeto possui uma lista de testes para verificar a marcação, desmarcação, histórico, limpeza e modo de apresentação.

Consulte [`docs/TESTES.md`](docs/TESTES.md).

## 📌 Observações

- O projeto é desenvolvido especificamente para **LibreOffice Calc**.
- As macros utilizam a API UNO do LibreOffice.
- O projeto atual controla a marcação e o histórico dos números; **não há, nesta versão, um algoritmo de sorteio aleatório automático**.
- O comportamento da marcação depende do evento de seleção configurado no documento.

## 🎯 Objetivo de portfólio

Este projeto foi organizado para demonstrar conhecimentos práticos em:

- automação de processos em planilhas;
- programação com LibreOffice Basic;
- lógica e validação de dados;
- organização e manipulação de informações;
- desenvolvimento de interfaces funcionais em planilhas;
- automação de recursos de apresentação.

## 👨‍💻 Autor

**Jonatas Araujo dos Santos**

Desenvolvimento e automação de soluções utilizando tecnologia, planilhas e programação.

## 📄 Licença

Este projeto está disponível sob a licença **MIT**. Consulte [`LICENSE`](LICENSE) para mais informações.
