package br.com.ifsp.tp04;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Stiven Richardy Silva Rodrigues
 * Guilherme Mendes de Sousa
 */

@WebServlet(name = "exchangeRatesServlet", urlPatterns = {"/exchange-rate"})
public class ExchangeRatesServlet extends HttpServlet {
    static final String currencyPairKey = "currencyPair";
    private ExchangeRateDAO dao;

    @Override
    public void init() {
        String jdbcURL = getServletContext().getInitParameter("jdbcURL");
        dao = new ExchangeRateDAO(jdbcURL); 
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Cookie[] cookies = req.getCookies();
        ExchangeRate favRate = null;

        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if (currencyPairKey.equals(cookie.getName())) {
                    try {
                        favRate = dao.getRateByCode(cookie.getValue());
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                    break;
                }
            }
        }

        try {
            List<ExchangeRate> allRates = dao.getAllRates();
            req.setAttribute("rates", allRates);
            req.setAttribute("favRate", favRate);
        } catch (Exception e) {
            e.printStackTrace();
        }

        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }
}