public with sharing class CarrinhoService {
    private static final Integer QUANTIDADE_MINIMA_FAIXA_1 = 10;
    private static final Integer QUANTIDADE_MINIMA_FAIXA_2 = 50;
    private static final Decimal DESCONTO_FAIXA_1 = 0.05;
    private static final Decimal DESCONTO_FAIXA_2 = 0.12;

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
        Map<String, Integer> quantidadePorProduto = somarQuantidadePorProduto(itens);
        Decimal total = 0;
        for (Item item : itens) {
            Decimal desconto = percentualDeDesconto(quantidadePorProduto.get(item.produto));
            total += item.quantidade * item.precoUnitario * (1 - desconto);
        }
        return total.setScale(2);
    }

    private static Map<String, Integer> somarQuantidadePorProduto(List<Item> itens) {
        Map<String, Integer> quantidadePorProduto = new Map<String, Integer>();
        for (Item item : itens) {
            Integer acumulado = quantidadePorProduto.containsKey(item.produto)
                ? quantidadePorProduto.get(item.produto)
                : 0;
            quantidadePorProduto.put(item.produto, acumulado + item.quantidade);
        }
        return quantidadePorProduto;
    }

    private static Decimal percentualDeDesconto(Integer quantidade) {
        if (quantidade >= QUANTIDADE_MINIMA_FAIXA_2) {
            return DESCONTO_FAIXA_2;
        }
        if (quantidade >= QUANTIDADE_MINIMA_FAIXA_1) {
            return DESCONTO_FAIXA_1;
        }
        return 0;
    }
}
