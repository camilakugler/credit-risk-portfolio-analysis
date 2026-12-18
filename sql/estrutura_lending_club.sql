-- Criação da tabela de empréstimos da Lending Club

CREATE TABLE IF NOT EXISTS public.emprestimos_lending_club (
    id VARCHAR(30) PRIMARY KEY,
    issue_d DATE,
    term VARCHAR(20),
    loan_amnt NUMERIC(12,2),
    funded_amnt NUMERIC(12,2),
    loan_status VARCHAR(50),
    grade VARCHAR(5),
    int_rate NUMERIC(6,3),
    annual_inc NUMERIC(15,2),
    dti NUMERIC(10,2),
    purpose VARCHAR(100)
);