package com.jovellypino.demo.controladores;

import java.util.HashMap;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class ControladorRecetas {
	
	//Atributos
	private static String[] listaRecetas = {"Pizza", "Espagueti", "Lasaña"};
	private static HashMap<String, String []> recetasConIngredientes = new HashMap<String, String[]>();
	
	//Constructor
	public ControladorRecetas() {
		String [] pizza = {"Pan", "Salsa de tomate", "Queso", "Pepperoni"};
		recetasConIngredientes.put("Pizza", pizza);
		String [] espagueti = {"Pasta", "Salsa de tomate", "Carne molida", "Queso parmesano"};
		recetasConIngredientes.put("Espagueti", espagueti);
		String [] lasaña = {"Pasta", "Salsa de tomate", "Queso", "Albahaca", "Espinaca", "Champiñones"};
		recetasConIngredientes.put("Lasaña", lasaña);
	}
	
	//Metodo que muestra todas las recetas
	@GetMapping("/recetas")
	public String obtenerTodasLasRecetas(Model modelo) {
		modelo.addAttribute("listaRecetas", listaRecetas);
		return "recetas";
	}
	
	//Metodo que muestra el detalle de una receta
	@GetMapping("/recetas/{nombre}")
	public String obtenerRecetaPorNombre(@PathVariable String nombre, Model modelo) {
		//Verificación de si existe la receta
		if(recetasConIngredientes.containsKey(nombre)) {
            modelo.addAttribute("nombreReceta", nombre);
            modelo.addAttribute("ingredientes", recetasConIngredientes.get(nombre));
        } else {
            modelo.addAttribute("mensajeError", "La receta no se encuentra en nuestra lista.");
        }
        return "detalleReceta";
	}
	
}
