# CC4102 · Dijkstra y análisis amortizado

¿Cómo cambia el tiempo de búsqueda de caminos mínimos al cambiar la cola de prioridad? Este experimento compara dos implementaciones de Dijkstra sobre grafos no dirigidos con pesos positivos.

[Enunciado](docs/Tarea_2.pdf) · [Gráficos y análisis](analysis/PlotsTarea2.ipynb) · [Mediciones originales](results/)

## Reproducir los gráficos

Abre el notebook desde `analysis/` con Jupyter, pandas, Matplotlib y scikit-learn. Lee los seis CSV locales de `heap_csv/` y `fib_csv/` para grafos con 1024, 4096 y 16384 vértices. No hace falta repetir los experimentos.

## Compilar y ejecutar

Con Make y C++17, desde la raíz del repositorio, ejecuta

```sh
make
cd build
./dijkstraHeap
./dijkstraFibonacci
```

Cada programa añade mediciones a su propio archivo de texto en el directorio actual. Para iniciar otra serie, guarda los archivos anteriores fuera de `build/`. Los dos programas comparten el [generador de grafos](src/graph.cpp).
