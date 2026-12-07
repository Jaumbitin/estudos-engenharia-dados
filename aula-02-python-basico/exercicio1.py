vendas = [
{"loja": "A", "valor": 6000},
{"loja": "B", "valor": 3000},
{"loja": "A", "valor": 7000},
]

total = 0

for venda in vendas:
    total += venda["valor"]

print("Total de vendas:", total)