CC ?= gcc
MPICC ?= mpicc
CFLAGS ?= -O2
BIN = bin
T = Trabalho\ Final

SIMPLES = contador_sequencial reproduz_texto reproduz_texto_sockets_cliente reproduz_texto_sockets_servidor
OPENMP = contador_openmp reproduz_texto_openmp
FATORIAL = calcula_fatorial_sequencial calcula_fatorial_sockets_tcp_cliente calcula_fatorial_sockets_tcp_servidor

.PHONY: all mpi clean

all: $(addprefix $(BIN)/,$(SIMPLES) $(OPENMP) $(FATORIAL) reproduz_texto_paralelo)

mpi: $(BIN)/calcula_fatorial_mpi

$(BIN):
	mkdir -p $@

$(addprefix $(BIN)/,$(SIMPLES)): $(BIN)/%: %.c | $(BIN)
	$(CC) $(CFLAGS) $< -o $@

$(addprefix $(BIN)/,$(OPENMP)): $(BIN)/%: %.c | $(BIN)
	$(CC) $(CFLAGS) -fopenmp $< -o $@

$(BIN)/reproduz_texto_paralelo: reproduz_texto_paralelo.c | $(BIN)
	$(CC) $(CFLAGS) $< -lpthread -o $@

$(addprefix $(BIN)/,$(FATORIAL)): $(BIN)/%: $(T)/%.c | $(BIN)
	$(CC) $(CFLAGS) "Trabalho Final/$*.c" -o $@

$(BIN)/calcula_fatorial_mpi: $(T)/calcula_fatorial_mpi.c | $(BIN)
	$(MPICC) $(CFLAGS) "Trabalho Final/calcula_fatorial_mpi.c" -o $@

clean:
	rm -rf $(BIN)
