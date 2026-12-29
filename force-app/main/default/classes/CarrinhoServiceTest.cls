@IsTest
private class CarrinhoServiceTest {
    @IsTest
    static void somaOsItensDoCarrinho() {
        List<CarrinhoService.Item> itens = new List<CarrinhoService.Item>{
            new CarrinhoService.Item('Caneta', 2, 3.50),
            new CarrinhoService.Item('Caderno', 1, 20)
        };
        Assert.areEqual(27.00, CarrinhoService.calcularTotal(itens), 'o total soma quantidade vezes preço');
    }

    @IsTest
    static void carrinhoVazioTemTotalZero() {
        Assert.areEqual(0, CarrinhoService.calcularTotal(new List<CarrinhoService.Item>()), 'sem itens, o total é zero');
    }
}
