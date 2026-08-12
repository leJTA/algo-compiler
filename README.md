# algo-compiler

algo-compiler is a program that compiles and executes source code written in an algorithmic language.

## Installation

The algo compiler requires the [boost.spirit](https://www.boost.org/doc/libs/latest/libs/spirit/doc/html/index.html) library to be compiled.

Clone Bitbucket repository and use CMake and Make to build the project.

```
$ git clone https://gitlab.com/le_JTA/algo-compiler.git
$ cd algo-compiler
$ mkdir build
$ cmake -S . -B build/release -DCMAKE_BUILD_TYPE=Release
$ cmake --build build/release -j
```

## Usage

Run the compiler passing the file path of the file that contain the code as the argument.

```
$ ./build/release/bin/compiler <file_path>
```

## Example

Here is an example of a program that calculates **x** to the power of **n**:

```
/* file power.txt */
algorithm power_calculation
variables
	real x
	integer n
functions_and_procedures
	function power(real x, integer n) returns real
	variables
		real result
		integer i
	begin
		if n = 0 then
			return 1
		endif
		i := 0
		result := 1
		while i < n do
			result := x * result
			i := i + 1
		endwhile
		return result

	end	/* end function */

begin
	write("Enter the real number :")
	read(x)
	write("Enter the power : ")
	read(n)
	write(x, "^", n, " = ", power(x, n))

end	/* end algorithm */
```
