# Clash Nix Template

A simple template for clash using nix

# Requirements
- NixOS / Nix system

# Starting the development shell

```bash
$ nix develop
```

# Generating HDL files

```bash
> # This is in the nix development shell
> clash --vhdl src/Adder.hs
> clash --verilog src/Adder.hs
> clash --systemverilog src/Adder.hs
```
