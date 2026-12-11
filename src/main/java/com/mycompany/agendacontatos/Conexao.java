package com.mycompany.agendacontatos;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class Conexao {

    private static final String URL = "jdbc:mysql://localhost:3306/agenda_contatos";
    private static final String USUARIO = "agenda_user";

    private Conexao() {
    }

    public static Connection conectar() throws SQLException {
        String senha = System.getenv("DB_SENHA");

        if (senha == null || senha.isBlank()) {
            throw new SQLException(
                    "A variável de ambiente DB_SENHA não foi definida."
            );
        }

        return DriverManager.getConnection(URL, USUARIO, senha);
    }
}
