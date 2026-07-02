# Repo Intake: HardFloat

- Analysis date: 2026-07-01
- Repository path: /home/hanszhang/code/HardFloat

## 仓库概览

HardFloat 是 Berkeley 的 Chisel 硬件浮点单元库，提供参数化的 IEEE 浮点 recoded 格式运算、转换、比较、除法/平方根模块和基于 TestFloat/Verilator 的验证流。README 明确提示这些单元仍是 work in progress，可能未完全无 bug 或完全优化。

## 仓库目录结构

```text
HardFloat/
|-- README.md                  # 项目说明、recoded 格式和 make 测试入口
|-- LICENSE                    # BSD-style license
|-- build.sbt                  # sbt 构建，Scala 2.13.10 + Chisel 3.5.6
|-- build.sc                   # Mill 构建，支持 Chisel 3.5.6/3.6.0/5.0.0 cross build
|-- common.sc                  # Mill 公共模块定义
|-- Makefile                   # test/clean，拉取 SoftFloat/TestFloat 子模块
|-- flake.nix                  # Nix devShell: git, mill, circt, verilator, testfloat
|-- overlay.nix                # Nix overlay
|-- sbt-launch.jar             # sbt launcher
|-- project/
|   |-- build.properties       # sbt.version=1.8.2
|   `-- plugins.sbt            # sbt-assembly plugin
|-- hardfloat/
|   |-- src/main/scala/        # HardFloat Chisel 源码
|   `-- tests/
|       |-- src/               # ScalaTest/Chisel 测试 wrapper
|       `-- resources/
|           |-- csrc/          # Verilator C++ harness
|           |-- includes/      # 测试 DUT C++ 头文件
|           `-- vsrc/          # 测试相关 Verilog 资源
|-- doc/                       # 除法/平方根算法说明文本
|-- nix/                       # softfloat/testfloat Nix 包定义
|-- berkeley-softfloat-3/      # 子模块目录，按需初始化
|-- berkeley-testfloat-3/      # 子模块目录，按需初始化
`-- ai_doc/                    # AI 生成的仓库分析文档
```

关键目录：

- `hardfloat/src/main/scala/` 是库源码，按功能拆成 `AddRecFN`、`MulRecFN`、`MulAddRecFN`、`DivSqrtRecFN_small`、`DivSqrtRecF64`、整数/浮点转换、recoded/IEEE 格式转换、分类、舍入和底层 primitive。
- `hardfloat/tests/src/` 定义验证 wrapper 和 ScalaTest specs，覆盖 f16/f32/f64 常见运算与转换组合。
- `hardfloat/tests/resources/` 包含 Verilator harness 和 TestFloat 比对所需头文件。
- `doc/` 主要记录除法/平方根实现细节。

## 项目设计结构

该仓库不是单一 SoC/顶层 RTL 工程，而是一个可实例化的 Chisel 浮点 IP 库。主要硬件模块包括：

- `AddRecFN(expWidth, sigWidth)`：recoded 浮点加/减。
- `MulRecFN(expWidth, sigWidth)`：recoded 浮点乘法。
- `MulAddRecFN(expWidth, sigWidth)`：融合乘加，`op` 控制加减/乘加变体。
- `DivSqrtRecFN_small(expWidth, sigWidth, options)`：参数化多周期除法/平方根，小面积实现。
- `DivSqrtRecF64` / `DivSqrtRecF64_mulAddZ31(options)`：面向 64-bit double recoded 格式的除法/平方根实现，带乘加协处理接口。
- `INToRecFN(intWidth, expWidth, sigWidth)`、`RecFNToIN(expWidth, sigWidth, intWidth)`：整数与 recoded 浮点转换。
- `RecFNToRecFN(inExpWidth, inSigWidth, outExpWidth, outSigWidth)`：不同浮点精度间转换。
- `recFNFromFN`、`fNFromRecFN`：IEEE binary format 与内部 recoded format 互转的函数对象。
- `CompareRecFN(expWidth, sigWidth)`、`classifyRecFN`：比较与分类。
- `RoundAnyRawFNToRecFN`、`RoundRawFNToRecFN` 和 `RawFloat`：内部 raw/rounding 基础设施。

接口特点：

- 常见 recoded 浮点数据宽度为 `expWidth + sigWidth + 1`，比 IEEE 格式多 1 个指数 bit。例如 f32 使用 `expWidth=8, sigWidth=24`，recoded 宽度是 33 bit；f64 是 65 bit。
- 多数组合运算模块继承 `RawModule`，没有默认 `clock/reset`，集成方需要在外层决定流水、寄存、握手和时钟域。
- `DivSqrtRecFN_small` 与 `DivSqrtRecF64` 是多周期 `Module`，带 `inReady/inValid/outValid_*` 握手以及隐式 `clock/reset`。
- 异常输出通常是 `exceptionFlags: Bits(5.W)`，整数转换另有 `intExceptionFlags: Bits(3.W)`。

## 技术栈

- 语言：Scala 2.13.10、Chisel。
- sbt：`sbt.version=1.8.2`，`build.sbt` 使用 Chisel 3.5.6 和 chisel3 compiler plugin 3.5.6。
- Mill：`build.sc` 支持 Chisel 3.5.6、3.6.0、5.0.0 cross build。
- 验证：ScalaTest、Verilator、Berkeley TestFloat、Berkeley SoftFloat。
- 环境：`flake.nix` 提供 Nix devShell，包含 `git`、`mill`、`circt`、`verilator`、`testfloat`。

## 如何运行

文档明确写明的测试入口：

```bash
make
```

`Makefile` 会确保 `testfloat_gen` 可用；如果 PATH 中没有，会初始化并构建 `berkeley-softfloat-3` 和 `berkeley-testfloat-3` 子模块，然后执行：

```bash
sbt test
```

使用 Nix 环境的方式，根据 `flake.nix` 推断：

```bash
nix develop
make
```

使用 Mill 的方式，根据 `build.sc` 推断，可选择 Chisel 版本：

```bash
mill hardfloat[3.5.6].compile
mill hardfloatdut[3.5.6].test
mill hardfloat[3.6.0].compile
mill hardfloat[5.0.0].compile
```

## 如何生成 RTL

仓库没有独立提交的 Verilog 生成 CLI/main top；测试里使用 `chisel3.getVerilogString(module())` 临时生成 DUT Verilog。实际生成 RTL 时通常需要增加一个很薄的 Scala elaboration 入口，例如：

```scala
import chisel3.stage.ChiselStage
import hardfloat._

object GenHardFloat extends App {
  new ChiselStage().emitVerilog(
    new MulAddRecFN(8, 24),
    Array("--target-dir", "generated")
  )
}
```

然后通过 sbt 或 Mill 运行这个对象。对于标准精度，常用参数是：

- f16：`expWidth=5, sigWidth=11`
- f32：`expWidth=8, sigWidth=24`
- f64：`expWidth=11, sigWidth=53`

也可以在测试 wrapper 中参考 `hardfloat/tests/src/ValExec_*.scala`，它们给出了各模块的实例化方式。

## 如何测试

主要测试命令：

```bash
make
sbt test
```

测试流程：

1. ScalaTest 构造 `ValExec_*` DUT wrapper。
2. `chisel3.getVerilogString` 生成 `dut.v` 到 `test_run_dir/...`。
3. Verilator 编译 DUT 和 `hardfloat/tests/resources/csrc/*.cpp` harness。
4. `testfloat_gen` 生成参考输入/结果。
5. DUT 输出与 TestFloat/SoftFloat 参考结果比较，期望输出包含 `No errors found.`。

覆盖范围包括 Add、Mul、MulAdd、Compare、Div/Sqrt、integer/float conversion、recoded/IEEE conversion，f16/f32/f64 组合较完整。

## 主要入口

- 构建入口：`build.sbt`、`build.sc`、`Makefile`、`flake.nix`。
- 测试入口：`hardfloat/tests/src/FMATester.scala` 以及各 `*Spec`。
- 库入口：`hardfloat/src/main/scala/*.scala` 中的 Chisel `Module`/`RawModule`。
- 常用 IP 顶层候选：`AddRecFN`、`MulRecFN`、`MulAddRecFN`、`DivSqrtRecFN_small`、`DivSqrtRecF64`、`INToRecFN`、`RecFNToIN`、`RecFNToRecFN`、`CompareRecFN`。

## 配置与环境变量

主要配置通过 Scala 构造参数和 IO 输入完成：

- 宽度参数：`expWidth`、`sigWidth`、`intWidth`、`inExpWidth/inSigWidth/outExpWidth/outSigWidth`。
- 除法/平方根选项：`options`，当前公开常量包含 `divSqrtOpt_twoBitsPerCycle = 16`，用于 `DivSqrtRecFN_small` 的两 bit 每周期处理路径。
- 舍入模式 `roundingMode[2:0]`：
  - `000` round to nearest, ties to even
  - `001` round toward zero / minimum magnitude
  - `010` round toward -infinity
  - `011` round toward +infinity
  - `100` round to nearest, ties to max magnitude
  - `110` round to odd；整数舍入场景中按源码注释等同 minMag
- tininess 检测 `detectTininess`：
  - `0` before rounding
  - `1` after rounding
- 内部舍入优化 flags：`flRoundOpt_sigMSBitAlwaysZero`、`flRoundOpt_subnormsAlwaysExact`、`flRoundOpt_neverUnderflows`、`flRoundOpt_neverOverflows`，主要由库内部 Round 模块使用。
- 测试环境变量：`VCD` 存在时，测试 Verilator 编译会启用 `--trace`。

未发现真实 secret 或需要保护的环境变量。

## 输入输出接口

典型组合 recoded 运算：

- `AddRecFN`: `subOp, a, b, roundingMode, detectTininess -> out, exceptionFlags`
- `MulRecFN`: `a, b, roundingMode, detectTininess -> out, exceptionFlags`
- `MulAddRecFN`: `op, a, b, c, roundingMode, detectTininess -> out, exceptionFlags`
- `CompareRecFN`: `a, b, signaling -> lt, eq, gt, exceptionFlags`
- `INToRecFN`: `signedIn, in, roundingMode, detectTininess -> out, exceptionFlags`
- `RecFNToIN`: `in, roundingMode, signedOut -> out, intExceptionFlags`
- `RecFNToRecFN`: `in, roundingMode, detectTininess -> out, exceptionFlags`

多周期除法/平方根：

- `DivSqrtRecFN_small`: `inReady, inValid, sqrtOp, a, b, roundingMode, detectTininess -> outValid_div, outValid_sqrt, out, exceptionFlags`
- `DivSqrtRecF64`: 类似接口，但固定 recoded f64 宽度 65 bit，并分别给 `inReady_div/inReady_sqrt`。

## 主要特点

- 使用 recoded floating-point format，指数额外增加 1 bit，使 subnormal 处理更适合微处理器硬件。
- IP 参数化程度高，可覆盖 f16/f32/f64 和自定义 exponent/significand 宽度。
- 支持 fused multiply-add、加减、乘法、除法、平方根、比较、分类、整数转换、浮点精度转换、IEEE/recoded 格式互转。
- 多数常用算子是组合模块，便于集成方自行加流水；除法/平方根提供多周期握手版本。
- 异常和 IEEE 舍入模式显式建模。
- 测试流对接 Berkeley TestFloat/SoftFloat，覆盖不同舍入模式和 tininess before/after rounding。

## 开发工作流

常用命令：

```bash
# 进入可复现开发环境
nix develop

# 编译/测试
make
sbt test

# Mill 编译/测试，按 Chisel 版本选择
mill hardfloat[3.5.6].compile
mill hardfloatdut[3.5.6].test

# 清理，注意会删除未跟踪文件和子模块构建产物
make clean
```

## 风险与疑问

- README 较短，没有完整列出所有模块的接口、配置表或 RTL 生成命令。
- 仓库没有固定应用级顶层，集成时必须明确选择要生成的模块和参数。
- `make clean` 使用 `git clean -fdx`，会删除未跟踪文件，使用前需确认工作区。
- `DivSqrtRecF64` 代码中存在专用乘法器/乘加协处理接口，集成方式比普通组合模块复杂。
- README 明确称该库仍是 work in progress。

## 建议下一步

1. 为目标模块添加一个本地 `Gen*.scala` elaboration 入口，固定 `expWidth/sigWidth/options` 并输出到 `generated/`。
2. 对目标精度先运行 `sbt test` 或 Mill 对应测试，确认 SoftFloat/TestFloat/Verilator 环境可用。
3. 如果要接入流水线，在外层 wrapper 为 `RawModule` 算子增加寄存器、valid/ready 和时钟复位。
4. 为项目内部规范补充一张舍入模式、异常位、recoded 宽度和模块接口表。
5. 对除法/平方根路径单独评估 `DivSqrtRecFN_small` 与 `DivSqrtRecF64_mulAddZ31` 的面积/时延/吞吐权衡。
