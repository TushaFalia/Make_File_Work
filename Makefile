build:
	@echo "Creating build directory"
	@mkdir -p build

.PHONY: clean

clean:
	@echo "Cleaning build directory"
	@rm -rf build

build/first_pointer.exe: build C_Save_file/first_pointer.c
	@echo "Compiling first_pointer.c"
	@gcc C_Save_file/first_pointer.c -o build/first_pointer.exe 
	@echo "Build complete"

.PHONY: run_first_pointer
run_first_pointer: build/first_pointer.exe
	@echo "Running first_pointer.exe"
	@./build/first_pointer.exe 	