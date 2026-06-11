package br.com.ifsp.tp04;

/**
 * Stiven Richardy Silva Rodrigues
 * Guilherme Mendes de Sousa
 */

public class ExchangeRate {
    private int id;
    private String currencyCode;
    private float rate;

    public ExchangeRate(int id, String currencyCode, float rate) {
        this.id = id;
        this.currencyCode = currencyCode;
        this.rate = rate;
    }

    public int getId() { return id; }
    public String getCurrencyCode() { return currencyCode; }
    public float getRate() { return rate; }
}