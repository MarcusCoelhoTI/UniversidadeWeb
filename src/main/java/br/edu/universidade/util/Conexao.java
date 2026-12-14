//mvsc

package br.edu.universidade.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexao {

    private static final String URL =
        "jdbc:mysql://localhost:3306/universidade"
        + "?useSSL=false"
        + "&allowPublicKeyRetrieval=true"
        + "&serverTimezone=America/Fortaleza"
        + "&characterEncoding=UTF-8";

    private static final String USUARIO = "root";

    // Use aqui a senha configurada no seu MySQL.
    private static final String SENHA = "root";

    public static Connection conectar() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException(
                "Driver do MySQL não encontrado. Confira o arquivo JAR.",
                e
            );
        }

        return DriverManager.getConnection(URL, USUARIO, SENHA);
    }
}
