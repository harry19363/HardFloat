package hardfloat

import chisel3.stage.ChiselStage

import java.nio.charset.StandardCharsets
import java.nio.file.{Files, Path, Paths}

object GenFP32FPU extends App {
    private val targetDir = Paths.get("generated", "fp32_fpu")
    Files.createDirectories(targetDir)

    Files
        .list(targetDir)
        .filter(path => path.getFileName.toString.endsWith(".v"))
        .forEach(path => Files.delete(path))

    private val verilog =
        (new ChiselStage).emitVerilog(
            new FP32FPU,
            Array("--target-dir", targetDir.toString)
        )

    private val modulePattern = raw"(?m)^module\s+([A-Za-z_][A-Za-z0-9_$$]*)\b".r
    private val moduleMatches = modulePattern.findAllMatchIn(verilog).toVector

    require(moduleMatches.nonEmpty, "No Verilog modules were emitted.")

    moduleMatches.zipWithIndex.foreach { case (moduleMatch, index) =>
        val moduleName = moduleMatch.group(1)
        val start = moduleMatch.start
        val end =
            if (index + 1 < moduleMatches.length) moduleMatches(index + 1).start
            else verilog.length
        val moduleText = verilog.substring(start, end).trim + System.lineSeparator()
        val modulePath: Path = targetDir.resolve(s"$moduleName.v")
        Files.write(modulePath, moduleText.getBytes(StandardCharsets.UTF_8))
    }

    println(s"Wrote ${moduleMatches.length} Verilog module files to $targetDir")
}
