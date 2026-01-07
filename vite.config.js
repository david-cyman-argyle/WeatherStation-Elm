import tailwindcss from "@tailwindcss/vite";
import { plugin as elm } from "vite-plugin-elm";
import { defineConfig } from "vite";

function fixElmHmrEmptyDep() {
    return {
        name: "fix-elm-hmr-empty-dep",
        enforce: "post",
        transform(code, id) {
            // Vite passes the Elm-compiled JS through the pipeline; id ends with .elm here
            if (!id.endsWith(".elm")) return;

            const next = code.replace(
                /import\.meta\.hot\.accept\(\s*\[\s*""\s*\]\s*,/g,
                "import.meta.hot.accept("
            );

            return next === code ? undefined : next;
        },
    };
}

export default defineConfig({
  plugins: [elm({ optimize: false }), tailwindcss(), fixElmHmrEmptyDep()],
  server: {
    port: 8000,
  },
  build: {
    outDir: "dist",
    rollupOptions: {
      input: {
        main: './index.html',
      },
    },
  },
});
