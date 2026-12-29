public with sharing class CarrinhoService {
    private static final Integer QUANTIDADE_FAIXA_INICIAL = 10;
    private static final Integer QUANTIDADE_FAIXA_SUPERIOR = 50;
    private static final Decimal PERCENTUAL_FAIXA_INICIAL = 0.05;
    private static final Decimal PERCENTUAL_FAIXA_SUPERIOR = 0.12;

    public class Item {
        public String produto;
        public Integer quantidade;
        public Decimal precoUnitario;

        public Item(String produto, Integer quantidade, Decimal precoUnitario) {
            this.produto = produto;
            this.quantidade = quantidade;
            this.precoUnitario = precoUnitario;
        }
    }

    public static Decimal calcularTotal(List<Item> itens) {
        Map<String, Integer> quantidadePorProduto = new Map<String, Integer>();
        for (Item item : itens) {
            Integer acumulado = quantidadePorProduto.containsKey(item.produto) ? quantidadePorProduto.get(item.produto) : 0;
            quantidadePorProduto.put(item.produto, acumulado + item.quantidade);
        }

        Decimal total = 0;
        for (Item item : itens) {
            Decimal percentual = percentualDeDesconto(quantidadePorProduto.get(item.produto));
            total += item.quantidade * item.precoUnitario * (1 - percentual);
        }
        return total.setScale(2);
    }

    private static Decimal percentualDeDesconto(Integer quantidade) {
        if (quantidade >= QUANTIDADE_FAIXA_SUPERIOR) {
            return PERCENTUAL_FAIXA_SUPERIOR;
        }
        if (quantidade >= QUANTIDADE_FAIXA_INICIAL) {
            return PERCENTUAL_FAIXA_INICIAL;
        }
        return 0;
    }
}
