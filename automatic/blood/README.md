# Blood Chocolatey Package

## What is Blood?

Blood is a stupidly fast language for building anything: command-line tools, servers
and native desktop apps, from one compiler and standard library.

## Usage

The package puts `blood` and `bdev` on the PATH:

```powershell
blood new hello
cd hello
blood test
```

Windows support is experimental upstream. To build programs, Blood needs LLVM (Clang 16
or newer and `lld-link.exe`) and the Visual Studio Build Tools with the C++ desktop
workload and a Windows SDK. See the
[Windows guide](https://github.com/anomalyco/blood/blob/dev/docs/windows-bootstrap.md).
`blood update` does not work on Windows; upgrade with `choco upgrade blood`.
