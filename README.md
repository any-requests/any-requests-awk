# requests-awk
Awk
BQN
C
Cap'n Proto
Carbon
CMake
COBOL
Common Lisp
C++
Crystal
CUE
Curry
D
Dart
Dockerfile
Eiffel
Elixir
Elm
Emacs Lisp
Erlang
Factor
Fantom
Forth
Fortran
GDScript
GLSL
Gnuplot
Haskell
Haxe
HLSL
Idris
Jsonnet
Lean
MATLAB
Mercury
Meson
Mojo
Move
Nim
Objective-C
ObjectScript
OCaml
OpenCL
Oz
Pascal
PL/SQL
PowerShell
Prolog
PureScript
ReScript
Scheme
Shell
Smalltalk
Solidity
Standard ML
Starlark
Stata
Swift
SystemVerilog
Tcl
Thrift
T-SQL
Vala
VBA
Verilog
VHDL
Vim Script
WebAssembly
Wolfram Language
Zig wrapper around requests-core (FFI shared library).

使用 FFI (requests_request / requests_free_response) 内嵌调用 Rust 核心，实现浏览器指纹一致性。

## Quick start

Place the platform-specific CLI binary in `libs/`:

```bash
mkdir -p libs
cp /path/to/requests-cli-linux-amd64 libs/
chmod +x libs/requests-cli-linux-amd64
```

## Usage

```bash
# Get version
./run.sh version

# Make a request
echo '{{"url":"https://httpbin.org/get","method":"GET"}}' | ./run.sh request
```

## API

All wrappers expose the same interface:
- `version()` - Get version string
- `request(config)` - Send arbitrary request (config is JSON)
- `get(url)` - Send GET request
- `post(url, body)` - Send POST request
