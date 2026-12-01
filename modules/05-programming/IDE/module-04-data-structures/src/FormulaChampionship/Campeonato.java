package FormulaChampionship;

import java.util.Scanner;

public class Campeonato {
    public static void main(String[] args) {
        String std_msg = """
                ===== CAMPEONATO F1 =====
                1. Ver clasificación
                2. Añadir puntos a un piloto
                3. Ver piloto con más puntos
                4. Calcular puntos totales
                5. Salir
                Seleccione una opción:
                """;
        String[][] pilotos = {{"Verstappen", "Red Bull"},
                {"Norris", "McLaren"},
                {"Leclerc", "Ferrari"},
                {"Alonso", "Aston Martin"},
                {"Russell", "Mercedes"}};

        Piloto[] pilotosObjectos = new Piloto[pilotos.length];

        for (int i = 0; i < pilotos.length; i++) {
            pilotosObjectos[i] = new Piloto(pilotos[i][0], pilotos[i][1]);
        }

        System.out.println(std_msg);
        Scanner sc = new Scanner(System.in);
        int option;
        do {
            int counter = 1;
            int pilotNbr = 0;
            int highScore;
            option = sc.nextInt();
            sc.nextLine();
            switch(option) {
                case 1:
                    System.out.println("PILOTOS");
                    for (int i = 0; i < 5 ; i++) {
                        System.out.printf("%d. %s\n", counter, pilotosObjectos[i].toString());
                        counter++;
                    }
                    System.out.println("Seleccione piloto: \n");
                    option = sc.nextInt();
                    if (option <= 5 ) {
                        pilotNbr = option;
                    } else {
                        System.out.println("Posición no válida|n");
                    }
                    break;
                case 2:
                    System.out.println("Introduce puntos:\n");
                    pilotosObjectos[pilotNbr].sumarPuntos(sc.nextInt());
                    break;
                case 3:
                    for (int i = 1; i < 5; i++) {
                        highScore = pilotosObjectos[0].getPuntos();
                        if (highScore < pilotosObjectos[i].getPuntos()) {
                            highScore = pilotosObjectos[i].getPuntos();
                        }
                        pilotNbr++;
                    }
                    System.out.println("Líder del campeonato:\n");
                    System.out.println(pilotosObjectos[pilotNbr].toString());
                    break;
                case 4:
                    int res = 0;
                    for(int i = 0; i < 5; i++) {
                        res += pilotosObjectos[i].getPuntos();
                    }
                    System.out.printf("Puntos totales del campeonato: %d", res);
                    break;
                default:
                    System.out.println("Numero invalido\n");
                    break;
            }

        } while (option != 5);
    }
}
