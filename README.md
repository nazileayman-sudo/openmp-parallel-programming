# OpenMP Parallel Programming (C)

These are C/OpenMP exercises from a parallel programming course. The repository is organized by exercise block, starting with basic parallel regions and moving on to data-sharing clauses and scheduling.

## What's inside

- `src/BP1/`: basic OpenMP constructs (`parallel`, `for`, `sections`, `single`, `master`, `barrier`).
- `src/BP2/`: data-sharing clauses (`private`, `firstprivate`, `lastprivate`, `reduction`, `copyprivate`).
- `src/BP3/`: scheduling and conditional parallelism.

## Build

Compile an exercise with OpenMP enabled, for example:

```bash
gcc -fopenmp src/BP1/parallel.c -o parallel
```

## Run

```bash
./parallel
```

You can change the number of threads with `OMP_NUM_THREADS`:

```bash
export OMP_NUM_THREADS=4
./parallel
```

## Notes

The examples are meant to be compiled and run one at a time; there is no top-level build file. Linux, macOS or WSL with GCC/Clang is recommended.

## License

MIT — see [LICENSE](LICENSE).
