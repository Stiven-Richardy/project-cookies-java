package br.com.ifsp.tp04;

import java.io.IOException;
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

@WebServlet(name = "removeExchangeRateCookieServlet", urlPatterns = {"/remove-exchange-rates-cookie"})
public class RemoveExchangeRateCookieServlet extends HttpServlet {
    static final String currencyPairKey = "currencyPair";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Cookie cookie = new Cookie(currencyPairKey, "");
        cookie.setMaxAge(0);
        resp.addCookie(cookie);
        resp.sendRedirect("exchange-rate");
    }
}