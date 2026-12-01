package FormulaChampionship;

public class Piloto {
    //attributes
    private String nombre;
    private String escuderia;
    private int puntos;

    // constructor
    public Piloto(String nombre, String escuderia){
        this.nombre = nombre;
        this.escuderia = escuderia;
        this.puntos = 0;
    }

    public void sumarPuntos(int puntos) {
        this.puntos += puntos;
        System.out.printf("\nPuntos sumados [%d]\n", puntos);
    }

    public int getPuntos() {
        return puntos;
    }

    public String getNombre() {
        return nombre;
    }

    @Override
    public String toString() {
        return this.nombre + " | " + this.escuderia + " | " + this.puntos;
    }



}
