--!strict
local pkg = require("@zune/package")

local VERSION = `6.2`
local RAYLIB = `https://github.com/raysan5/raylib/releases/download`

return {
    name = "luau-raylib",
    version = "0.0.0",
    build = function(b: pkg.Build)
        local pack = b.switch({
            ["x86_64-linux"] = {
                url = `{RAYLIB}/{VERSION}/raylib-{VERSION}_linux_amd64.tar.gz`,
                hash = "VFgfrttR6vVa4-4mG3IiejIhtZ4Zt7rhqYQ9OhLge2c=",
            },
            ["aarch64-linux"] = {
                url = `{RAYLIB}/{VERSION}/raylib-{VERSION}_linux_arm64.tar.gz`,
                hash = "IdaGyWqYfll2SmadqItD0vgkalcI0TnBSqR6jh3Olb0=",
            },
            ["x86_64-macos"] = {
                url = `{RAYLIB}/{VERSION}/raylib-{VERSION}_macos.tar.gz`,
                hash = "z-xEYukLGelU81WC6LYxsg2Pe0mVmOKkXieqzE8taZY=",
            },
            ["aarch64-macos"] = {
                url = `{RAYLIB}/{VERSION}/raylib-{VERSION}_macos.tar.gz`,
                hash = "z-xEYukLGelU81WC6LYxsg2Pe0mVmOKkXieqzE8taZY=",
            },
            ["x86_64-windows"] = {
                url = `{RAYLIB}/{VERSION}/raylib-{VERSION}_win64_mingw-w64.zip`,
                hash = "cBFmiiP07dvqkTpqgzwz_OZoS-pCrTuZA_PL8DsjnOw=",
            },
            ["aarch64-windows"] = {
                url = `{RAYLIB}/{VERSION}/raylib-{VERSION}_winarm64_msvc16.zip`,
                hash = "V_vfy3-e3QxwhvmOuwkaOH-tclARKPT0cTwGZsVbpIE=",
            },
        })

        local lib = b.dependency({
            url = pack.url,
            hash = pack.hash,
            paths = {"lib", "LICENSE", "README.md"},
            artifact = true,
        })
        local bin = lib:path(b.switch({
            ["x86_64-linux"] = "lib/libraylib.so.6.2.0",
            ["aarch64-linux"] = "lib/libraylib.so.6.2.0",
            ["x86_64-macos"] = "lib/libraylib.6.2.0.dylib",
            ["aarch64-macos"] = "lib/libraylib.6.2.0.dylib",
            ["x86_64-windows"] = "lib/raylib.dll",
            ["aarch64-windows"] = "lib/raylib.dll",
        }))

        local target_name = b.switch({
            ["x86_64-linux"] = "raylib.so",
            ["aarch64-linux"] = "raylib.so",
            ["x86_64-macos"] = "raylib.dylib",
            ["aarch64-macos"] = "raylib.dylib",
            ["x86_64-windows"] = "raylib.dll",
            ["aarch64-windows"] = "raylib.dll",
        })

        b.export("bin", bin)
        b.export("target_name", target_name)

        b.module(b.self():path("src/.bin.luau"), assert(bin))

        -- build test
        b.install(bin, {
            name = target_name
        })

        local function createExample(name: string, path: pkg.Node)
            local example = b.bundle({
                name = name,
                entry = path,
            })

            example.addScript(b.self():glob("src/**/*.luau")) -- all source file
            example.addScript(b.self():path(".config.luau")) -- project config
            example.addScript(b.std():path("script.luau")) -- (@zune/script)

            return example
        end

        createExample("example-fps", b.self():path("examples/3d/camera_fps.luau"))
        createExample("example-basic-mouse-ball", b.self():path("examples/basic_mouse_ball.luau"))
        local shader_example = createExample("example-shader-example", b.self():path("examples/shader_example.luau"))

        shader_example.addFile(b.self():path("examples/resources/wave.fs"))

        b.bind({
            luau = {
                aliases = {
                    zune = b.std(),
                    raylib = b.self():path("src"),
                }
            }
        })
    end,
    paths = {"src", "README.md", "LICENSE", "RAYLIB-LICENSE"}
}
