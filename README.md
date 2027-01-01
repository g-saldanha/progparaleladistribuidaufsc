# Programação paralela e distribuída

[![CI](https://github.com/g-saldanha/progparaleladistribuidaufsc/actions/workflows/ci.yml/badge.svg)](https://github.com/g-saldanha/progparaleladistribuidaufsc/actions/workflows/ci.yml)

Os mesmos problemas resolvidos em C de forma sequencial, paralela e distribuída, para comparar os tempos. Trabalhos da disciplina na UFSC, em 2022.

| Problema | Sequencial | Threads | Distribuído |
|---|---|---|---|
| Contar palavras em um texto grande | `contador_sequencial.c` | `contador_openmp.c` (OpenMP) | |
| Descobrir um texto caractere a caractere | `reproduz_texto.c` | `reproduz_texto_openmp.c` (OpenMP), `reproduz_texto_paralelo.c` (pthreads) | `reproduz_texto_sockets_*.c` (TCP) |
| Calcular fatoriais grandes | `calcula_fatorial_sequencial.c` | | `calcula_fatorial_mpi.c` (MPI), `calcula_fatorial_sockets_tcp_*.c` (TCP) |

Os programas de fatorial ficam em `Trabalho Final` e guardam o resultado dígito a dígito, porque ele não cabe nos tipos nativos.

## Como compilar

Com GCC e Make. A versão MPI precisa do Open MPI:

```bash
make
make mpi
```

Os executáveis vão para `bin/`.

## Como executar

Contagem de palavras, sequencial e com OpenMP. O arquivo é opcional:

```bash
./bin/contador_sequencial biblia-em-txt-lowercase.txt
./bin/contador_openmp biblia-em-txt-lowercase.txt
```

Fatorial com MPI, em 4 processos:

```bash
mpirun -np 4 ./bin/calcula_fatorial_mpi
```

Fatorial com sockets. O cliente divide o trabalho entre dois servidores, nas portas 9578 e 9126:

```bash
./bin/calcula_fatorial_sockets_tcp_servidor 9578 &
./bin/calcula_fatorial_sockets_tcp_servidor 9126 &
./bin/calcula_fatorial_sockets_tcp_cliente
```

`Trabalho Final/factorial.c` é um exemplo de estudo de MPI escrito por Hector Urtubia.
