NVCC        := nvcc
AR          := ar
ARFLAGS     := rcs

LIB_NAME	:= cuda_linear_algebra
LIB         := lib$(LIB_NAME).a
LIB_SRC     := cuda_linear_algebra/src/matrice/matrice.cu \
				cuda_linear_algebra/src/vector/vector.cu \
				cuda_linear_algebra/src/vector/vec_add.cu \
				cuda_linear_algebra/src/vector/vec_mul.cu \
				cuda_linear_algebra/src/vector/vec_sub.cu \
				cuda_linear_algebra/src/vector/dot_product.cu \
				cuda_linear_algebra/src/vector/cross_product.cu \
				cuda_linear_algebra/src/vector/vec_norm.cu \
				cuda_linear_algebra/src/vector/vec_normalised.cu

INC_DIR		:= cuda_linear_algebra/include
BUILD_DIR   := build
LIB_DIR     := $(BUILD_DIR)/lib
OBJ_DIR     := $(BUILD_DIR)/obj

LIB_OBJ     := $(patsubst %.cu,$(OBJ_DIR)/%.o,$(LIB_SRC))

NVCCFLAGS   := -I$(INC_DIR) -O2 -std=c++17
ARCH 		:= -gencode=arch=compute_75,code=sm_75 \
        		-gencode=arch=compute_80,code=compute_80

.PHONY: all clean help

all: $(LIB_DIR)/$(LIB)

$(LIB_DIR)/$(LIB): $(LIB_OBJ)
	@mkdir -p $(LIB_DIR)
	$(AR) $(ARFLAGS) $@ $^

$(OBJ_DIR)/%.o: %.cu
	@mkdir -p $(dir $@)
	$(NVCC) $(NVCCFLAGS) $(ARCH) -c $< -o $@

clean:
	rm -rf $(BUILD_DIR)

re: clean all