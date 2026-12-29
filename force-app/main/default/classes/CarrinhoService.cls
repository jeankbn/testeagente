public with sharing class CarrinhoService {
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
        Decimal total = 0;
        for (Item item : itens) {
            total += item.quantidade * item.precoUnitario;
        }
        return total.setScale(2);
    }
}
