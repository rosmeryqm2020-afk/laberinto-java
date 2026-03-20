import java.util.*;

class Nodo {
    int x, y;
    Nodo padre;

    public Nodo(int x, int y, Nodo padre) {
        this.x = x;
        this.y = y;
        this.padre = padre;
    }
}

public class LaberintoSolver {

    static int[] dx = {-1, 1, 0, 0};
    static int[] dy = {0, 0, -1, 1};

    public static void main(String[] args) {

        char[][] laberinto = {
            {'X','O','Y','O','O'},
            {'Y','O','Y','O','Y'},
            {'O','O','O','O','Y'},
            {'Y','Y','Y','O','O'},
            {'O','O','O','Y','T'}
        };

        resolver(laberinto);
    }

    public static void resolver(char[][] lab) {
        int f = lab.length, c = lab[0].length;

        boolean[][] vis = new boolean[f][c];
        Queue<Nodo> cola = new LinkedList<>();

        Nodo inicio = null;

        for(int i=0;i<f;i++){
            for(int j=0;j<c;j++){
                if(lab[i][j]=='X'){
                    inicio = new Nodo(i,j,null);
                }
            }
        }

        cola.add(inicio);
        vis[inicio.x][inicio.y] = true;

        Nodo fin = null;

        while(!cola.isEmpty()){
            Nodo act = cola.poll();

            if(lab[act.x][act.y]=='T'){
                fin = act;
                break;
            }

            for(int i=0;i<4;i++){
                int nx = act.x + dx[i];
                int ny = act.y + dy[i];

                if(nx>=0 && ny>=0 && nx<f && ny<c && !vis[nx][ny] && lab[nx][ny]!='Y'){
                    vis[nx][ny] = true;
                    cola.add(new Nodo(nx, ny, act));
                }
            }
        }

        if(fin != null){
            imprimir(fin);
        } else {
            System.out.println("No hay camino");
        }
    }

    public static void imprimir(Nodo fin){
        List<Nodo> camino = new ArrayList<>();

        while(fin != null){
            camino.add(fin);
            fin = fin.padre;
        }

        Collections.reverse(camino);

        System.out.println("Camino:");
        for(Nodo n : camino){
            System.out.println("(" + n.x + "," + n.y + ")");
        }
    }
}