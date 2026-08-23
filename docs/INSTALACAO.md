# Instalação e configuração

## 1. Requisitos

- LibreOffice Calc instalado.
- Arquivo `Painel_Bingo_75.ods`.
- Macros habilitadas para o documento.

## 2. Abrindo o projeto

Abra:

```text
projeto/Painel_Bingo_75.ods
```

O projeto foi estruturado para funcionar no LibreOffice Calc.

## 3. Macros

As macros utilizadas no projeto estão disponíveis separadamente na pasta `macros/` para facilitar estudo, versionamento e manutenção:

```text
macros/
├── Bingo.bas
├── Painel.bas
└── Apresentacao.bas
```

O arquivo `.ods` distribuído neste repositório já contém a configuração necessária para o funcionamento do painel.

## 4. Eventos

O painel utiliza o evento de seleção da planilha para acionar a rotina de marcação.

A rotina principal é:

```text
Standard.Bingo.MarcarNumeroBingo
```

Os demais comandos são:

```text
Standard.Painel.LimparPainelBingo
Standard.Apresentacao.AlternarModoApresentacao
```

## 5. Uso básico

1. Abra a aba **Painel**.
2. Selecione um número entre 1 e 75.
3. O número será destacado.
4. O último número será exibido em `K23`.
5. O histórico será atualizado em `B32`.
6. Para remover uma marcação, selecione outra célula e depois o número marcado novamente.
7. Para iniciar uma nova rodada, utilize **Limpar Painel**.

## 6. Modo apresentação

Use o comando de apresentação para alternar:

- tela cheia;
- cabeçalhos de linhas e colunas;
- zoom de 150%.

O zoom pode ser ajustado no arquivo `macros/Apresentacao.bas` caso o projeto seja utilizado em outro monitor ou projetor.

## 7. Importação manual das macros

A pasta `macros/` existe principalmente para estudo e versionamento.

Caso seja necessário importar os módulos manualmente em outro documento:

1. Abra o LibreOffice Calc.
2. Abra o editor de macros do LibreOffice Basic.
3. Crie uma biblioteca/módulo no documento.
4. Importe ou copie o conteúdo dos arquivos `.bas`.
5. Mantenha os nomes dos módulos:
   - `Bingo`
   - `Painel`
   - `Apresentacao`
6. Configure novamente os eventos e botões do documento para apontar para as respectivas rotinas.

## ⚠️ Segurança de macros

Somente habilite macros de arquivos cuja origem você conhece e confia. Ao baixar projetos de terceiros, revise o código antes de permitir sua execução.
