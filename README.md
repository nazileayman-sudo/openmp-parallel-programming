# OpenMP Parallel Programming Labs

## Overview
This project collects C/OpenMP exercises focused on shared-memory parallel programming. The labs explore parallel regions, work-sharing constructs, synchronization directives, and scheduling behavior. The repository demonstrates foundational knowledge in performance-oriented and concurrent programming on multicore systems.

## Features
- **OpenMP directives**: `parallel`, `for`, `sections`, `single`, `master`, `barrier`.
- **Synchronization**: `critical`, `atomic`, and reduction patterns.
- **Scheduling experiments**: static/dynamic/guided scheduling clauses.
- **Performance awareness**: basic timing and parallel execution observations.

## Technologies
- C
- OpenMP
- GCC/Clang with OpenMP support
- Linux/Unix toolchain

## Project Structure
```text
openmp-parallel-programming/
├── src/
│   ├── BP1/        # Basic OpenMP constructs
│   ├── BP2/        # Data-sharing clauses
│   └── BP3/        # Scheduling and conditional parallelism
├── docs/
├── .gitignore
└── README.md
```

## Installation
### Prerequisites
- GCC or Clang with OpenMP support
- Linux/macOS/WSL environment recommended

### Clone
```bash
git clone <repository-url>
cd openmp-parallel-programming
```

## Build
Compile an individual exercise with OpenMP enabled:

```bash
gcc -fopenmp src/BP1/parallel.c -o parallel
```

## Usage
Run the compiled program:

```bash
./parallel
```

For scheduling experiments, set thread count:

```bash
export OMP_NUM_THREADS=4
./parallel
```

## Learning Outcomes
- Understood shared-memory parallel execution models.
- Applied OpenMP work-sharing and synchronization constructs.
- Identified race conditions and data-sharing issues.
- Gained practical insight into parallel performance trade-offs.

## Future Improvements
- Add a unified Makefile/CMake build for all exercises.
- Include benchmark scripts and result plots.
- Add comments explaining expected output and performance behavior.

## Attribution
See [ATTRIBUTION.md](ATTRIBUTION.md) for course/student attribution notes.

## License
This project is licensed under the MIT License. See [LICENSE](LICENSE).
