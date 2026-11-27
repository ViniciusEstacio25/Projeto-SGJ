package controller;

import framework.config.AppConfig;
import framework.dao.DataBaseConnections;
import framework.log.ExceptionLogTrack;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;

public class OuvinteContexto implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException ex) {
            ExceptionLogTrack.getInstance().addLog(ex);
        }
        System.out.println("Inicializando SGJ: " + AppConfig.getInstance());
        System.out.println("Log ativo: " + ExceptionLogTrack.getInstance());
        System.out.println("Pool de conexões: " + DataBaseConnections.getInstance());
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        try {
            DataBaseConnections.getInstance().closeAllConnections();
            System.out.println("SGJ encerrado: conexões com o banco fechadas.");
        } catch (Exception ex) {
            ExceptionLogTrack.getInstance().addLog(ex);
        }
    }
}
