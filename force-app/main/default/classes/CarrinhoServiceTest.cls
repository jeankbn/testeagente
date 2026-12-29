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

    @IsTest
    static void aplicaDescontoConformeAFaixaDeQuantidade() {
        Assert.areEqual(90.00, totalDeUmItem(9), '9 unidades não têm desconto');
        Assert.areEqual(95.00, totalDeUmItem(10), '10 unidades têm 5% de desconto');
        Assert.areEqual(465.50, totalDeUmItem(49), '49 unidades têm 5% de desconto');
        Assert.areEqual(440.00, totalDeUmItem(50), '50 unidades têm 12% de desconto');
    }

    @IsTest
    static void produtosDiferentesNaoSomamQuantidades() {
        List<CarrinhoService.Item> itens = new List<CarrinhoService.Item>{
            new CarrinhoService.Item('Caneta', 6, 10),
            new CarrinhoService.Item('Caderno', 6, 10)
        };
        Assert.areEqual(120.00, CarrinhoService.calcularTotal(itens), 'a soma do carrinho não gera desconto');
    }

    @IsTest
    static void descontoValeSomenteParaOProdutoQueAtingiuAFaixa() {
        List<CarrinhoService.Item> itens = new List<CarrinhoService.Item>{
            new CarrinhoService.Item('Caneta', 10, 10),
            new CarrinhoService.Item('Caderno', 2, 10)
        };
        Assert.areEqual(115.00, CarrinhoService.calcularTotal(itens), 'só a caneta recebe desconto');
    }

    @IsTest
    static void mesmoProdutoEmDuasLinhasSomaAsQuantidades() {
        List<CarrinhoService.Item> itens = new List<CarrinhoService.Item>{
            new CarrinhoService.Item('Caneta', 5, 10),
            new CarrinhoService.Item('Caneta', 5, 10)
        };
        Assert.areEqual(95.00, CarrinhoService.calcularTotal(itens), 'as duas linhas somam 10 unidades');
    }

    private static Decimal totalDeUmItem(Integer quantidade) {
        return CarrinhoService.calcularTotal(new List<CarrinhoService.Item>{
            new CarrinhoService.Item('Caneta', quantidade, 10)
        });
    }
}
