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
    static void noveUnidadesNaoTemDesconto() {
        List<CarrinhoService.Item> itens = new List<CarrinhoService.Item>{
            new CarrinhoService.Item('Caneta', 9, 10)
        };
        Assert.areEqual(90.00, CarrinhoService.calcularTotal(itens), 'abaixo de 10 unidades não há desconto');
    }

    @IsTest
    static void dezUnidadesTemCincoPorCento() {
        List<CarrinhoService.Item> itens = new List<CarrinhoService.Item>{
            new CarrinhoService.Item('Caneta', 10, 10)
        };
        Assert.areEqual(95.00, CarrinhoService.calcularTotal(itens), 'a partir de 10 unidades o desconto é de 5%');
    }

    @IsTest
    static void quarentaENoveUnidadesTemCincoPorCento() {
        List<CarrinhoService.Item> itens = new List<CarrinhoService.Item>{
            new CarrinhoService.Item('Caneta', 49, 10)
        };
        Assert.areEqual(465.50, CarrinhoService.calcularTotal(itens), 'com 49 unidades o desconto ainda é de 5%');
    }

    @IsTest
    static void cinquentaUnidadesTemDozePorCento() {
        List<CarrinhoService.Item> itens = new List<CarrinhoService.Item>{
            new CarrinhoService.Item('Caneta', 50, 10)
        };
        Assert.areEqual(440.00, CarrinhoService.calcularTotal(itens), 'a partir de 50 unidades o desconto é de 12%');
    }

    @IsTest
    static void noventaENoveUnidadesTemDozePorCento() {
        List<CarrinhoService.Item> itens = new List<CarrinhoService.Item>{
            new CarrinhoService.Item('Caneta', 99, 10)
        };
        Assert.areEqual(871.20, CarrinhoService.calcularTotal(itens), 'com 99 unidades o desconto ainda é de 12%');
    }

    @IsTest
    static void cemUnidadesTemVintePorCento() {
        List<CarrinhoService.Item> itens = new List<CarrinhoService.Item>{
            new CarrinhoService.Item('Caneta', 100, 10)
        };
        Assert.areEqual(800.00, CarrinhoService.calcularTotal(itens), 'a partir de 100 unidades o desconto é de 20%');
    }

    @IsTest
    static void produtosDiferentesNaoSomamParaODesconto() {
        List<CarrinhoService.Item> itens = new List<CarrinhoService.Item>{
            new CarrinhoService.Item('Caneta', 6, 10),
            new CarrinhoService.Item('Caderno', 4, 10)
        };
        Assert.areEqual(100.00, CarrinhoService.calcularTotal(itens), 'o desconto é por produto, não pela soma do carrinho');
    }

    @IsTest
    static void produtosDiferentesNaoSomamParaAFaixaDeCem() {
        List<CarrinhoService.Item> itens = new List<CarrinhoService.Item>{
            new CarrinhoService.Item('Caneta', 60, 10),
            new CarrinhoService.Item('Caderno', 40, 10)
        };
        Assert.areEqual(908.00, CarrinhoService.calcularTotal(itens), 'cada produto recebe a faixa da própria quantidade');
    }

    @IsTest
    static void mesmoProdutoEmDuasLinhasSomaParaODesconto() {
        List<CarrinhoService.Item> itens = new List<CarrinhoService.Item>{
            new CarrinhoService.Item('Caneta', 6, 10),
            new CarrinhoService.Item('Caneta', 4, 10)
        };
        Assert.areEqual(95.00, CarrinhoService.calcularTotal(itens), 'as linhas do mesmo produto somam para a faixa');
    }
}
