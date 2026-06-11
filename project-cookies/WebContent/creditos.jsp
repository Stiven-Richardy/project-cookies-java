<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Créditos - TP04</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #f3f4f6; color: #1f2937; }
        .modern-card { background: #ffffff; border: 1px solid #e5e7eb; border-radius: 16px; box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05); overflow: hidden; }
        .info-box { background-color: #f9fafb; border-radius: 12px; padding: 20px; border: 1px solid #f3f4f6; }
    </style>
</head>
<body class="d-flex align-items-center min-vh-100 py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6 col-lg-5">
                <div class="modern-card text-center p-5">
                    <h4 class="fw-bold mb-4">Engenharia do Sistema (TP04)</h4>
                    
                    <div class="mb-3">
                        <div class="fw-bold fs-5">Stiven Richardy Silva Rodrigues</div>
                        <div class="text-muted small">Engenharia de Software / IA</div>
                    </div>
                    <div class="mb-4">
                        <div class="fw-bold fs-5">Guilherme Mendes de Sousa</div>
                        <div class="text-muted small">Arquitetura de Dados</div>
                    </div>
                    
                    <div class="info-box text-start mb-4">
                        <p class="mb-1 fw-bold">IFSP - Campus Cubatão</p>
                        <p class="mb-3 small text-muted">ADS - Análise e Desenvolvimento de Sistemas</p>
                        <p class="mb-1 fw-bold">CBTSWE1 - ADS 571</p>
                        <p class="mb-0 small text-muted">Prof. Wellington Tuler Moraes</p>
                    </div>
                    
                    <a href="${pageContext.request.contextPath}/" class="btn btn-outline-secondary w-100 py-2">Voltar ao Dashboard</a>
                </div>
                <p class="text-center mt-4 text-muted" style="font-size: 0.8rem;">© 2026 - TP04</p>
            </div>
        </div>
    </div>
</body>
</html>