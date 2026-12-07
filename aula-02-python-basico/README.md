# Aula 02 — Python: listas, dicionários e laços

## Problema
Quanto cada loja vendeu?

## Código
```python
def total_por_loja(vendas):
    totais = {}
    for venda in vendas:
        loja = venda["loja"]
        if loja in totais:
            totais[loja] += venda["valor"]
        else:
            totais[loja] = venda["valor"]
    return totais
```

## Resultado
{'A': 13000, 'B': 3000}

## O que aprendi
- Lista: Acessando por posição, sempre começando do 0.
- Dicionário: Você acessa um valor pela chave e não pela posição.
- Na primeira vez que uma loja aparece, ela ainda não foi adicionada no dicionário, então somar nela com += dá KeyError. O else resolve isso criando a chave.