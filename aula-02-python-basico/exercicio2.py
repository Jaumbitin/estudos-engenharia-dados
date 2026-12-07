vendas = [
    {"loja": "A", "valor": 6000},
    {"loja": "B", "valor": 3000},
    {"loja": "A", "valor": 7000},
]

def total_por_loja(vendas):
    totais = {}
    for venda in vendas:
        loja = venda["loja"]
        if loja in totais:
            totais[loja] += venda["valor"]
        else:
            totais[loja] = venda["valor"]
    return totais

print(total_por_loja(vendas))