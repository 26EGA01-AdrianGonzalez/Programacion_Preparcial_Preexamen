//Crear una app que simule un sistema de un cajero automático
//1- tres intentos, al tercer intento bloquear la tarjeta
//2- Consultar saldo
//3- retirar dinero
//4- deposito de dinero
//5- salir
Algoritmo CajeroAutomatico
	Definir saldo, deposito, retiro como real
	Definir opcion, intentos Como Entero
	definir pin, pinCorrecto Como Entero
	
	saldo=10000
	pinCorrecto=1234
	intentos=0
	
	//validar el acceso por medio del pin
	Mientras intentos<3 Hacer
		Escribir Sin Saltar "Ingrese su PIN: "
		Leer pin
		
		Si pin=pinCorrecto Entonces
			Limpiar Pantalla
			Escribir "Acceso Concedido"
			
			Repetir
				Limpiar Pantalla
				Escribir "======================"
				Escribir "    MENU PRINCIPAL    "
				Escribir "1- Consultar Saldo"
				Escribir "2- Depositar Dinero"
				Escribir "3- Retirar Dinero"
				Escribir "4- Salir"
				Escribir "======================"
				
				Escribir Sin Saltar "Seleccione una opción: [ ] "
				Leer opcion
				
				Segun opcion Hacer
					1:
						Limpiar Pantalla
						Escribir "Su saldo actual es: Q.",saldo
						Escribir "Presione unna tecla para volver al menú"
						Esperar tecla
					2:
						Limpiar Pantalla
						Escribir Sin Saltar "Ingrese el monto a depositar Q."
					    Leer deposito
						saldo=saldo+deposito
						Escribir "Deposito exitoso, saldo nuevo: Q.", saldo
						Escribir "Presione unna tecla para volver al menú"
						Esperar tecla
					3:
						Limpiar Pantalla
						Escribir Sin Saltar "Ingrese el monto a retirar: Q"
						Leer retiro
						
						Si retiro<=saldo Entonces
							saldo=saldo-retiro
							Escribir "Retiro exitoso, nuevo saldo: Q.",saldo
						SiNo
							Escribir "Fondos insuficientes"
						Fin Si
						Escribir "Presione unna tecla para volver al menú"
						Esperar tecla
					4:
						Limpiar Pantalla
						Escribir "Gracias por usar el cajero"
					De Otro Modo:
						Escribir "Opcion Invalida"
				Fin Segun
			Hasta Que opcion==4
			//terminar mi programa
			intentos=5
		SiNo
			intentos=intentos+1
			Escribir "PIN incorrecto, intento ", intentos, " de 3"
		Fin Si
	FinMientras
	
	
	//bloqueo de la tarjeta
	Si intentos==3 Entonces
		Escribir "Tarjeta Bloqueada"
		Escribir "Demasiados Intentos Fallidos"
	Fin Si
	si intentos==5 Entonces
		Escribir ()
	Fin Si
	
	Escribir "Presione una tecla para salir del sistema"
	Esperar Tecla
FinAlgoritmo
