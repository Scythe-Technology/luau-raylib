--!strict
local c = zune.c
local process = zune.process
local fs = require("@zune/fs")

local LIBRARY_PATH: string
if (zune.compiled) then
    local dir = fs.path.dirname(process.getExePath()) or ".";
    LIBRARY_PATH = fs.path.resolve(dir, `raylib.{c.suffix}`);
else
    LIBRARY_PATH = require("./.bin");
end

assert(fs.stat(LIBRARY_PATH).kind == "file", `Raylib library not found at path: {LIBRARY_PATH}`);

local raylib = require("@self/raylib");
local core = require("@self/core");
local shapes = require("@self/shapes");
local textures = require("@self/textures");
local text = require("@self/text");
local models = require("@self/models");
local audio = require("@self/audio");

local function combine(...: any)
    local list = {...};
    local first = table.remove(list, 1);
    assert(first)
    local result = table.clone(first);
    for _, tbl in list do
        for k, v in tbl do
            result[k] = v;
        end
    end
    return result;
end

local function loadWith(path, definitions)
    local lib = c.dlopen(path)
    local entries = {}
    for k, v in definitions do
        entries[k] = c.fn(v.returns, v.args, lib:getSymbol(k) or error(`symbol not found: {k}`))
    end
    return setmetatable(entries, {
        __index = {
            getSymbol = function(_, name)
                return lib:getSymbol(name)
            end,
        },
    })
end

local export = {};

export.const = raylib;
export.lib = loadWith(LIBRARY_PATH, combine(core.def, shapes.def, textures.def, text.def, audio.def, models.def)) :: {
    GetSymbol: (self: DynamicLibrary, symbol: string) -> CPointer?,
} & core.Fns & shapes.Fns & textures.Fns & text.Fns & audio.Fns & models.Fns;

return export;
