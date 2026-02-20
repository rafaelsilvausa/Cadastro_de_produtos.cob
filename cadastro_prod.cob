       IDENTIFICATION DIVISION.
       PROGRAM-ID. CADASTRO_DE_PRODUTOS.
       AUTHOR. RAFAEL.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

      *VARIAVEIS DA TABELA DE PRODUTOS.

        01 WS-NAME                   PIC X(150).
        01 WS-SKU                    PIC X(20).
        01 WS-COD-INTERN             PIC 9(7).
        01 WS-MARCA                  PIC X(10).
        01 WS-DESC                   PIC X(255).
        01 WS-EAN                    PIC X(50).
        01 WS-PRICE                  PIC S9(5)V99.
        01 WS-QT-ESTOQUE             PIC 9(4).
      *VARIAVEIS DE CONEXÃO COM O BANCO.
           EXEC SQL
            INCLUDE SQLCA
           END-EXEC.
        01 WS-DB-BASE                   PIC X(10) VALUE "DT_RAFAEL".
        01 WS-DB-USER                   PIC X(10) VALUE "ROOT".
        01 WS-DB-PASS                   PIC X(6)  VALUE "SENHAR".

        
       PROCEDURE DIVISION.
       
           PERFORM CONECTAR-BANCO
           PERFORM CADASTRO-PRODUTOS
           PERFORM CONSULTA-PRODUTOS
           PERFORM UPDATE-PRODUTOS
           PERFORM DELETE-PRODUTOS
           PERFORM DESCONECTAR-BANCO
           STOP RUN.

       CONECTAR-BANCO.
           EXEC SQL
            CONNECT TO :WS-DB-BASE
            USER :WS-DB-USER
            USING :WS-DB-PASS
           END-EXEC.

           IF SQLCODE = 0 
            DISPLAY "BANCO CONECTADO" SQLCODE
           ELSE
            DISPLAY "ERRO AO SE CONECTAR AO BANCO:" SQLCODE
            STOP RUN
           END-IF.
           
       CADASTRO-PRODUTOS.

           DISPLAY "INFORME O NOME DO PRODUTO: ".
           ACCEPT WS-NAME.
           
           DISPLAY "INFORME O SKU DO PRODUTO: "
           ACCEPT WS-SKU.

           DISPLAY "INFORME O CÓDIGO INTERNO: "
           ACCEPT WS-COD-INTERN.

           DISPLAY " INFORME A MARCA: "
           ACCEPT WS-MARCA.

           DISPLAY " INFORME A DESCRIÇÃO DO PRODUTO: "
           ACCEPT WS-DESC.

           DISPLAY " INFORME O CÓDIGO DE BARRAS DO PRODUTO: "
           ACCEPT WS-EAN.

           DISPLAY "INFORME O PRECO DO PRODUTO: "
           ACCEPT WS-PRICE.
           DISPLAY "INFORME A QUANTIDADE PARA A ENTRADA DO PRODUTO: " 
           ACCEPT WS-QT-ESTOQUE.
           EXEC SQL

            INSERT INTO PRODUTOS
            (NOME,SKU,COD_INTERNO,MARCA,DESCRICAO
            ,COD_BARRAS,PRECO,QT_ESTOQUE)
            VALUES 
            (:WS-NAME,:WS-SKU ,:WS-COD-INTERN,:WS-MARCA,:WS-DESC,
            :WS-EAN,:WS-PRICE,:WS-QT-ESTOQUE )

           END-EXEC.
           IF SQLCODE = 0
            DISPLAY "PRODUTO CADASTRADO COM SUCESSO." SQLCODE
            EXEC SQL
                COMMIT
            END-EXEC.
            ELSE
            DISPLAY " ERRO NO CADASTRO;" SQLCODE
            EXEC SQL
                ROLLBACK
            END-EXEC.
            END-IF.
       CONSULTA-PRODUTOS.
       UPDATE-PRODUTOS.
       DELETE-PRODUTOS.
       DESCONECTAR-BANCO.
