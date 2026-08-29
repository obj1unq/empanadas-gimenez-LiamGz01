object galvan {
    var sueldo = 15000 
    var deuda = 0
    var property dinero = 0  

    method sueldo() { 
        return sueldo
    }
    
    method sueldo(_sueldo) {  
        sueldo = _sueldo
    } 

    method gastar(cuanto) {
        dinero -= cuanto
    }
    method dinero() {
        return 0.max(dinero).abs()
    }

    method deuda() {
        return 0.min(dinero).abs()
    }

    method cobrar() {
        dinero += sueldo
    }
}

object baigorria {
    var sueldo = 0
    var empandasVendidas = 0
    const montoPorEmpanada = 15
    var totalCobrado = 0

    method vender(empanadas) {     
        empandasVendidas += empanadas
    } 
    method sueldo() {       
        sueldo = empandasVendidas * montoPorEmpanada
        empandasVendidas = 0
        totalCobrado += sueldo
        return sueldo       
    }

    method totalCobrado() {
        return totalCobrado
    }

}

object gimenez {
    var fondo = 300000

    method pagarSueldo(empleado) {        // importe actual en el fondo de gimenez
        fondo -= empleado.sueldo()
    }

    method fondo() {
        return fondo
    }
}