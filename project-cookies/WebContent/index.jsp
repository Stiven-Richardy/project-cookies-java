<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    if (request.getAttribute("rates") == null) {
        response.sendRedirect("exchange-rate");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Exchange Rates - TP04</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #f3f4f6; color: #1f2937; }
        .modern-card { background: #ffffff; border: 1px solid #e5e7eb; border-radius: 16px; box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05); }
        .modern-header { background-color: #ffffff; border-bottom: 1px solid #e5e7eb; border-top-left-radius: 16px; border-top-right-radius: 16px; padding: 24px; }
        .btn-modern { border-radius: 8px; padding: 10px 20px; font-weight: 500; transition: all 0.2s; }
        .btn-primary-custom { background-color: #2563eb; border: none; color: white; }
        .btn-primary-custom:hover { background-color: #1d4ed8; color: white; transform: translateY(-1px); }
        .btn-outline-danger-custom { border: 1px solid #fca5a5; color: #b91c1c; background: transparent; }
        .btn-outline-danger-custom:hover { background-color: #fef2f2; border-color: #ef4444; }
        .rate-display { font-size: 2rem; font-weight: 700; color: #111827; letter-spacing: -0.05em;}
        .form-select-custom { border-radius: 8px; padding: 10px; border-color: #d1d5db; }
    </style>
</head>
<body class="d-flex align-items-center min-vh-100">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="modern-card">
                    <div class="modern-header text-center">
                        <h4 class="mb-0 fw-bold">Monitor de Câmbio</h4>
                        <p class="text-muted small mt-1 mb-0">Implementação de Servlet Cookies & SQLite</p>
                    </div>
                    
                    <div class="card-body p-4 p-md-5">
                        <c:choose>
                            <c:when test="${favRate != null}">
                                <div class="text-center mb-5 pb-4 border-bottom">
                                    <h6 class="text-uppercase text-muted fw-bold mb-3" style="font-size: 0.75rem; letter-spacing: 0.1em;">Moeda Rastreada via Cookie</h6>
                                    <div class="rate-display mb-1">R$ <c:out value="${favRate.rate}"/></div>
                                    <div class="badge bg-success bg-opacity-10 text-success px-3 py-2 border border-success border-opacity-25 mb-3">
                                        <c:out value="${favRate.currencyCode}"/>
                                    </div>
                                    <br>
                                    <a href="remove-exchange-rates-cookie" class="btn btn-sm btn-modern btn-outline-danger-custom w-100 mt-2">Apagar Preferência (Remover Cookie)</a>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="text-center mb-5 pb-4 border-bottom">
                                    <h6 class="text-uppercase text-muted fw-bold mb-3" style="font-size: 0.75rem; letter-spacing: 0.1em;">Moeda Rastreada via Cookie</h6>
                                    <div class="py-3 px-4 bg-light rounded text-muted border">
                                        Nenhum cookie encontrado no seu navegador.
                                    </div>
                                </div>
                            </c:otherwise>
                        </c:choose>

                        <form action="save-exchange-rates-pair" method="post">
                            <label class="form-label fw-medium text-dark">Definir nova moeda para rastreio</label>
                            <div class="input-group mb-3">
                                <select name="currencyPair" class="form-select form-select-custom" required>
                                    <option value="" disabled selected>Selecione...</option>
                                    <c:forEach var="rate" items="${rates}">
                                        <option value="${rate.currencyCode}">${rate.currencyCode} - R$ ${rate.rate}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-modern btn-primary-custom w-100">Monitorar (Salvar no Cookie)</button>
                        </form>
                        
                        <div class="text-center mt-4">
                            <a href="creditos.jsp" class="text-muted text-decoration-none" style="font-size: 0.85rem;">Ver Equipe Desenvolvedora →</a>
                        </div>
                    </div>
                </div>
                <p class="text-center mt-4 text-muted" style="font-size: 0.8rem;">© 2026 - TP04</p>
            </div>
        </div>
    </div>
</body>
</html>