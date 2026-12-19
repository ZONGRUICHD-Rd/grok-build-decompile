// Headless Ghidra helper: decompile functions listed by symbol name into C-like pseudocode.
// Usage (script args): <symbol-names-file> <output-file>
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileOptions;
import ghidra.app.decompiler.DecompileResults;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.symbol.Symbol;
import ghidra.program.model.symbol.SymbolIterator;
import ghidra.program.model.symbol.SymbolTable;
import java.io.FileOutputStream;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.List;

public class DecompileTargets extends GhidraScript {
    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length < 2) {
            println("usage: DecompileTargets <names-file> <out-file>");
            return;
        }
        List<String> names = Files.readAllLines(Paths.get(args[0]), StandardCharsets.UTF_8);
        PrintWriter out = new PrintWriter(new OutputStreamWriter(new FileOutputStream(args[1]), StandardCharsets.UTF_8));
        DecompInterface dec = new DecompInterface();
        dec.toggleCCode(true);
        dec.toggleSyntaxTree(true);
        dec.setOptions(new DecompileOptions());
        dec.openProgram(currentProgram);
        SymbolTable st = currentProgram.getSymbolTable();
        for (String raw : names) {
            String name = raw.trim();
            if (name.isEmpty() || name.startsWith("#")) {
                continue;
            }
            SymbolIterator it = st.getSymbols(name);
            java.util.List<Symbol> syms = new java.util.ArrayList<>();
            while (it.hasNext()) {
                syms.add(it.next());
            }
            out.println("\n/* ============================================================");
            out.println(" * SYMBOL: " + name);
            out.println(" * matches: " + syms.size());
            out.println(" * ============================================================ */");
            int done = 0;
            for (Symbol s : syms) {
                if (done >= 3) {
                    break;
                }
                Address addr = s.getAddress();
                Function f = getFunctionAt(addr);
                if (f == null) {
                    try {
                        disassemble(addr);
                    } catch (Exception e) {
                        // ignore, handled below
                    }
                    try {
                        f = createFunction(addr, s.getName());
                    } catch (Exception e) {
                        f = null;
                    }
                }
                if (f == null) {
                    out.println("// [skip] could not create function at " + addr);
                    continue;
                }
                out.println("\n/* ---- " + s.getName() + " @ " + addr + " ---- */");
                DecompileResults res = dec.decompileFunction(f, 90, monitor);
                if (res != null && res.decompileCompleted() && res.getDecompiledFunction() != null) {
                    out.println(res.getDecompiledFunction().getC());
                } else {
                    out.println("// [decompile failed] " + (res == null ? "null" : res.getErrorMessage()));
                }
                done++;
            }
        }
        out.close();
        dec.dispose();
        println("done");
    }
}
