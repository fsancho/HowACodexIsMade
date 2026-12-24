# capturas.jl — the SCREENSHOTS of this tutorial («How a codex is made»), with the panel, the Scriptorium and the
# pages in English
#
#   julia --project=Julia/Servidor herramientas/libro/capturas/capturas.jl [name…]
#
# The English version of the tool of the Spanish tutorial (Codicarium/herramientas/libro/capturas/: keep them in
# step). Without names, it takes all of them; with names (e.g. `panel_estado mapa`), only those. Each one is saved in
# Temas/<Chapter>/img/<name>.png, which is in the register of credits: if the look of the panel or of the pages
# changes, they are taken again with this command and come out the same.
#
# It needs the system's repository next to this codex (../Codicarium, or the CODICARIUM variable): from it, the
# headless browser (pruebas/navegador.mjs), the configuration without a language model (pruebas/sin_modelo.toml:
# never the llm.toml of whoever runs this, which would show on the Settings page) and the Scriptorium.
#
# It starts, on ports of its own, the codex's server (8117: runs the blocks and serves the pages) and the panel (8217),
# with the author's language in English (CODICE_IDIOMA_AUTOR=en), without a language model and without companion
# servers, and closes them at the end. Each screenshot is an ACTION in acciones/ (JavaScript run in the page with
# navegador.mjs: it waits for the page to be drawn, presses what is needed and marks the box to capture) plus
# ayudas.js. It needs Node 22+ and Chrome or Edge.
#
# The SCRIPTORIUM is captured from a SEPARATE one (that of whoever runs this, with their personal list of codices, is
# not touched): a copy of the system's repository in a temporary folder, with a temporary home folder (HOME and
# USERPROFILE; the Julia packages, the usual ones) whose register has a single codex: this one. Its port, the first
# free one between 8090 and 8099. It is only started if one of its screenshots is asked for, and closed at the end.
#
# The portal's screenshots (A_Library_of_Codices/img/portal.png, Reading_a_Codex/img/itinera.png) are not taken here: they are
# codicarium.eu/en/ and its itinera-sudokus-y-reinas.html, taken with pruebas/navegador.mjs of the system's repository (1200 × 800).
#
# The screenshots that show an ANSWER OF THE ASSISTANT (address :servidor_modelo) use another server of the codex
# (8118) whose model is the fake one of the system's pruebas/modelo_falso.jl (18779) with the RECORDED answers of
# grabadas/ (from a real model, once: each file says how it is recorded): they come out the same without a model,
# without spending and without anybody's configuration. The page names the model that recorded them (the `modelo` of
# the recordings) and how long it took.
#
# To try a new action without starting the server and the panel every time: start them by hand on 8117 and 8217 (with
# the same environment variables as arrancar(), below) and run this with CAPTURAS_REUSAR=1.
#
# Beware: before saving a new screenshot, look at it: no paths of your computer, no addresses, no keys.
#
# It is a tool OF THIS CODEX (herramientas/libro/: it does not travel to other codices).

const RAIZ = normpath(joinpath(@__DIR__, "..", "..", ".."))
const SISTEMA = normpath(get(ENV, "CODICARIUM", joinpath(RAIZ, "..", "Codicarium")))
const ACCIONES = joinpath(@__DIR__, "acciones")
const SERVIDOR = 8117
const PANEL = 8217
const SERVIDOR_MODELO = 8118                           # (the one with the fake model and the recorded answers)
const MODELO_FALSO = 18779
const GRABADAS = joinpath(@__DIR__, "grabadas")
const SCRIPTORIUM = Ref(0)                             # (its port, while it is running)
const IDIOMA = "CODICE_IDIOMA_AUTOR" => "en"

# name => (chapter where it goes, address —:servidor, :panel, :scriptorium or :servidor_modelo— and path, width and height of the window)
const CAPTURAS = [
    "scriptorium"        => ("Creating_a_Codex",        :scriptorium, "/", 1000, 700),
    "portada"            => ("Reading_a_Codex",         :servidor, "/index.html", 1200, 3200),
    "mapa"               => ("Reading_a_Codex",         :servidor, "/Mapa/index.html#c=libraries_and_exercises.mean", 1200, 640),
    "cascada"            => ("Running_the_Code",        :servidor, "/Temas/Running_the_Code/index.html", 1100, 3200),
    "panel_configuracion"=> ("Creating_a_Codex",        :panel,    "/configuracion", 1200, 3200),
    "panel_contenido"    => ("Writing_a_Chapter",       :panel,    "/contenido", 1200, 3200),
    "panel_escribir"     => ("Writing_a_Chapter",       :panel,    "/escribir?capitulo=Reading_a_Codex", 1300, 800),
    "panel_escribir_pagina" => ("Writing_a_Chapter",    :panel,    "/escribir?capitulo=Reading_a_Codex", 1300, 800),
    "ayuda"              => ("Libraries_and_Exercises", :servidor, "/Temas/Libraries_and_Exercises/index.html", 1200, 3200),
    "itinerario"         => ("Concept_Map",             :servidor, "/Mapa/curso.html#o=libraries_and_exercises.mean", 1200, 3200),
    "panel_cursos"       => ("Courses",                 :panel,    "/cursos", 1200, 3200),
    "curso"              => ("Courses",                 :servidor, "/Cursos/authors-workshop/index.html", 1200, 3200),
    "panel_referencias"  => ("References_and_Images",   :panel,    "/referencias", 1200, 3200),
    "panel_imagenes"     => ("References_and_Images",   :panel,    "/imagenes", 1200, 3200),
    "panel_estado"       => ("Panel_and_Maintenance",   :panel,    "/", 1200, 3200),
    "panel_publicar"     => ("Publishing",              :panel,    "/publicar", 1200, 3200),
    "mapa_itinerario"    => ("Reading_a_Codex",         :servidor, "/Mapa/index.html#c=libraries_and_exercises.median", 1200, 700),
    "asistente"          => ("Reading_a_Codex",         :servidor, "/Temas/Concept_Map/index.html", 1200, 800),
    "asistente_explica"  => ("Reading_a_Codex",         :servidor_modelo, "/Temas/Libraries_and_Exercises/index.html", 1200, 1300),
    "empieza"            => ("Running_the_Code",        :servidor, "/Julia/empieza.html", 1100, 800),
    "lienzo_3d"          => ("Running_the_Code",        :servidor, "/Temas/Runnable_Code/index.html", 1100, 1400),
    "atractor"           => ("Runnable_Code",           :servidor, "/Temas/Runnable_Code/index.html", 1100, 1400),
    "panel_itinerarios"  => ("Concept_Map",             :panel,    "/itinerarios", 1200, 800),
    "panel_revisiones"   => ("Language_Models",         :panel,    "/revisiones", 1200, 800),
    "panel_modelos"      => ("Language_Models",         :panel,    "/configuracion", 1200, 3200),
    "panel_tareas"       => ("Panel_and_Maintenance",   :panel,    "/tareas", 1200, 800),
    "panel_guardar"      => ("Publishing",              :panel,    "/publicar", 1200, 3200),
    "scriptorium_nuevo"  => ("Creating_a_Codex",        :scriptorium, "/", 1000, 1400),
    "scriptorium_mantenimiento" => ("Creating_a_Codex", :scriptorium, "/todos", 1200, 900),
    "scriptorium_portal" => ("A_Library_of_Codices",    :scriptorium, "/comun", 1200, 900),
]

using Sockets, JSON, TOML
libre(p) = try close(Sockets.connect("127.0.0.1", p)); false catch; true end

function esperar_a(url; segundos = 240)
    for _ in 1:segundos
        try
            success(pipeline(`curl -s -f $url`; stdout = devnull, stderr = devnull)) && return true
        catch
        end
        sleep(1)
    end
    error("No answer from $url")
end

function arrancar()
    # CAPTURAS_REUSAR=1: the server and the panel are already running on their ports (to try actions one by one)
    get(ENV, "CAPTURAS_REUSAR", "") == "1" && return Base.Process[]
    for p in (SERVIDOR, PANEL)
        libre(p) || error("Port $p is in use: close whatever uses it (or change SERVIDOR and PANEL in capturas.jl)")
    end
    entorno = ["CODICE_LLM_CONFIG" => joinpath(SISTEMA, "pruebas", "sin_modelo.toml"), "CODICE_NO_NAVEGADOR" => "1",
               "CODICE_SIN_ACOMPANANTES" => "1", IDIOMA,
               # (an empty reader notebook: the screenshots show a new reader, without the progress of whoever runs this)
               "CODICE_CUADERNO" => mktempdir()]
    jl = Base.julia_cmd()
    servidor = run(pipeline(addenv(Cmd(`$jl --startup-file=no Julia/Servidor/arrancar.jl $SERVIDOR`; dir = RAIZ), entorno...);
                            stdout = devnull, stderr = devnull); wait = false)
    panel = run(pipeline(addenv(Cmd(`$jl --startup-file=no --project=Julia/Servidor herramientas/panel/panel.jl $PANEL`; dir = RAIZ),
                                entorno...); stdout = devnull, stderr = devnull); wait = false)
    esperar_a("http://127.0.0.1:$SERVIDOR/api/salud")
    esperar_a("http://127.0.0.1:$PANEL/")
    return [servidor, panel]
end

# The codex's server for the screenshots with recorded answers (:servidor_modelo): its model is the fake one, which
# answers what is recorded in grabadas/, with the name of the model that recorded it
function arrancar_con_modelo()
    get(ENV, "CAPTURAS_REUSAR", "") == "1" && return Base.Process[]
    for p in (SERVIDOR_MODELO, MODELO_FALSO)
        libre(p) || error("Port $p is in use: close whatever uses it (or change SERVIDOR_MODELO and MODELO_FALSO in capturas.jl)")
    end
    modelos = unique(TOML.parsefile(f)["modelo"] for f in readdir(GRABADAS; join = true) if endswith(f, ".toml"))
    length(modelos) == 1 || error("The answers in grabadas/ must come from a single model (there are: $(join(modelos, ", ")))")
    tmp = mktempdir()
    config = joinpath(tmp, "llm.toml")
    write(config, "url = \"http://127.0.0.1:$MODELO_FALSO/v1\"\nclave = \"falsa\"\nmodelo = \"$(only(modelos))\"\n")
    jl = Base.julia_cmd()
    falso = run(pipeline(Cmd(`$jl --startup-file=no --project=Julia/Servidor $(joinpath(SISTEMA, "pruebas", "modelo_falso.jl")) $(joinpath(tmp, "eco")) $MODELO_FALSO $GRABADAS`;
                             dir = RAIZ); stdout = devnull, stderr = devnull); wait = false)
    entorno = ["CODICE_LLM_CONFIG" => config, "CODICE_NO_NAVEGADOR" => "1", "CODICE_SIN_ACOMPANANTES" => "1", IDIOMA,
               "CODICE_CUADERNO" => joinpath(tmp, "cuaderno")]
    servidor = run(pipeline(addenv(Cmd(`$jl --startup-file=no Julia/Servidor/arrancar.jl $SERVIDOR_MODELO`; dir = RAIZ), entorno...);
                            stdout = devnull, stderr = devnull); wait = false)
    esperar_a("http://127.0.0.1:$SERVIDOR_MODELO/api/salud")
    return [falso, servidor]
end

function arrancar_scriptorium()
    tmp = mktempdir()
    sistema, casa = joinpath(tmp, "sistema"), joinpath(tmp, "casa")
    run(`git clone -q $SISTEMA $sistema`)
    mkpath(joinpath(casa, ".libros-vivos"))
    write(joinpath(casa, ".libros-vivos", "biblioteca.json"),
          JSON.json(Dict("libros" => [Dict("ruta" => rstrip(RAIZ, ['\\', '/']), "anadido" => "2026-12-18")],
                         "carpeta_libros" => casa), 1))
    jl = Base.julia_cmd()
    run(Cmd(`$jl --startup-file=no --project=Julia/Servidor -e "using Pkg; Pkg.instantiate()"`; dir = sistema))
    entorno = ["HOME" => casa, "USERPROFILE" => casa, "CODICE_NO_NAVEGADOR" => "1", IDIOMA,
               "JULIA_DEPOT_PATH" => join(DEPOT_PATH, Sys.iswindows() ? ";" : ":")]
    proceso = run(pipeline(addenv(Cmd(`$jl --startup-file=no biblioteca/biblioteca.jl`; dir = sistema), entorno...);
                           stdout = devnull, stderr = devnull); wait = false)
    # (its port: the one that says it is the copy's Scriptorium)
    for _ in 1:300
        for p in 8090:8099
            libre(p) && continue
            r = try read(pipeline(`curl -s -f http://127.0.0.1:$p/quien`; stderr = devnull), String) catch; "" end
            occursin("biblioteca", r) && try normpath(JSON.parse(r)["biblioteca"]) == normpath(sistema) catch; false end &&
                return proceso, p, tmp
        end
        sleep(1)
    end
    kill(proceso)
    error("The separate Scriptorium has not started")
end

function capturar(nombre, (capitulo, donde, ruta, ancho, alto))
    accion = joinpath(ACCIONES, nombre * ".js")
    codigo = "(async () => {\n" * read(joinpath(@__DIR__, "ayudas.js"), String) * "\n" * read(accion, String) *
             "\nreturn q('#__marco') ? 'ok' : 'sin marco';\n})()"
    tmp = tempname() * ".js"
    write(tmp, codigo)
    carpeta = joinpath(RAIZ, "Temas", capitulo, "img")
    mkpath(carpeta)
    foto = joinpath(carpeta, nombre * ".png")
    puerto = donde === :panel ? PANEL : donde === :scriptorium ? SCRIPTORIUM[] : donde === :servidor_modelo ? SERVIDOR_MODELO : SERVIDOR
url = "http://127.0.0.1:$puerto$ruta"
    navegador = joinpath(SISTEMA, "pruebas", "navegador.mjs")
    salida = read(Cmd(`node $navegador $url @$tmp --espera=1500 --ancho=$ancho --alto=$alto --foto=$foto '--elemento=#__marco'`;
                      dir = RAIZ), String)
    rm(tmp; force = true)
    ok = occursin("\"ok\"", salida) && occursin("captura:", salida)
    println(ok ? "✓ " : "✗ ", rpad(nombre, 26), relpath(foto, RAIZ), ok ? "" : "\n" * salida)
    return ok
end

function main(pedidas)
    isfile(joinpath(SISTEMA, "pruebas", "navegador.mjs")) ||
        error("The system's repository is not at $SISTEMA (set the CODICARIUM variable)")
    desconocidas = setdiff(pedidas, first.(CAPTURAS))
    isempty(desconocidas) || error("There are no screenshots with those names: $(join(desconocidas, ", "))")
    lista = isempty(pedidas) ? CAPTURAS : filter(c -> first(c) in pedidas, CAPTURAS)
    procesos = any(c -> last(c)[2] in (:servidor, :panel), lista) ? arrancar() : Base.Process[]
    any(c -> last(c)[2] === :servidor_modelo, lista) && append!(procesos, arrancar_con_modelo())
    temporal = ""
    if any(c -> last(c)[2] === :scriptorium, lista)
        proceso, SCRIPTORIUM[], temporal = arrancar_scriptorium()
        push!(procesos, proceso)
    end
    fallos = 0
    try
        for (nombre, datos) in lista
            capturar(nombre, datos) || (fallos += 1)
        end
    finally
        foreach(kill, procesos)
        isempty(temporal) || (sleep(2); try rm(temporal; recursive = true, force = true) catch; end)
    end
    fallos == 0 || (println("$fallos screenshots failed"); exit(1))
end

main(ARGS)
