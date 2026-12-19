--!strict
--!optimize 2
--!native

local c = zune.c;

local raylib = require("./raylib");

local structs = raylib.structs;

local void = c.types.void;
local int = c.types.int32;
local uint = c.types.uint32;
local bool = c.types.uint8;
local char = c.types.uint8;
local float = c.types.float;
local cstring = c.types.pointer;
type int = number;
type uint = number;
type bool = number;
type float = number;
type cstring = string | buffer | CPointer;
type char = number;

local Vector2 = structs.Vector2;
local Color = structs.Color;
local Rectangle = structs.Rectangle;
local Image = structs.Image;
local GlyphInfo = structs.GlyphInfo;
local Font = structs.Font;
type Vector2 = raylib.Vector2;
type Color = raylib.Color;
type Rectangle = raylib.Rectangle;
type Image = raylib.Image;
type GlyphInfo = raylib.GlyphInfo;
type Font = raylib.Font;

local function fn(returns: any, args: { any })
    return {
        returns = returns,
        args = args,
    };
end

export type Fns = {
    GetFontDefault: () -> Font,
    LoadFont: (fileName: cstring) -> Font,
    LoadFontEx: (fileName: cstring, fontSize: int, codepoints: CPointer, codepointCount: int) -> Font,
    LoadFontFromImage: (image: Image, key: Color, firstChar: int) -> Font,
    LoadFontFromMemory: (fileType: cstring, fileData: CPointer, dataSize: int, fontSize: int, codepoints: CPointer, codepointCount: int) -> Font,
    IsFontValid: (font: Font) -> bool,
    LoadFontData: (fileData: CPointer, dataSize: int, fontSize: int, codepoints: CPointer, codepointCount: int, type_: int, glyphCount: CPointer) -> CPointer,
    GenImageFontAtlas: (glyphs: CPointer, glyphRecs: CPointer, glyphCount: int, fontSize: int, padding: int, packMethod: int) -> Image,
    UnloadFontData: (glyphs: CPointer, glyphCount: int) -> (),
    UnloadFont: (font: Font) -> (),
    ExportFontAsCode: (font: Font, fileName: cstring) -> bool,
    DrawFPS: (posX: int, posY: int) -> (),
    DrawText: (text: cstring, posX: int, posY: int, fontSize: int, color: Color) -> (),
    DrawTextEx: (font: Font, text: cstring, position: Vector2, fontSize: float, spacing: float, tint: Color) -> (),
    DrawTextPro: (font: Font, text: cstring, position: Vector2, origin: Vector2, rotation: float, fontSize: float, spacing: float, tint: Color) -> (),
    DrawTextCodepoint: (font: Font, codepoint: int, position: Vector2, fontSize: float, tint: Color) -> (),
    DrawTextCodepoints: (font: Font, codepoints: CPointer, codepointCount: int, position: Vector2, fontSize: float, spacing: float, tint: Color) -> (),
    SetTextLineSpacing: (spacing: int) -> (),
    MeasureText: (text: cstring, fontSize: int) -> int,
    MeasureTextEx: (font: Font, text: cstring, fontSize: float, spacing: float) -> Vector2,
    MeasureTextCodepoints: (font: Font, codepoints: CPointer, length: int, fontSize: float, spacing: float) -> Vector2,
    GetGlyphIndex: (font: Font, codepoint: int) -> int,
    GetGlyphInfo: (font: Font, codepoint: int) -> GlyphInfo,
    GetGlyphAtlasRec: (font: Font, codepoint: int) -> Rectangle,
    LoadUTF8: (codepoints: CPointer, length: int) -> CPointer,
    UnloadUTF8: (text: cstring) -> (),
    LoadCodepoints: (text: cstring, count: CPointer) -> CPointer,
    UnloadCodepoints: (codepoints: CPointer) -> (),
    GetCodepointCount: (text: cstring) -> int,
    GetCodepoint: (text: cstring, codepointSize: CPointer) -> int,
    GetCodepointNext: (text: cstring, codepointSize: CPointer) -> int,
    GetCodepointPrevious: (text: cstring, codepointSize: CPointer) -> int,
    CodepointToUTF8: (codepoint: int, utf8Size: CPointer) -> CPointer,
    LoadTextLines: (text: cstring, count: CPointer) -> CPointer,
    UnloadTextLines: (text: CPointer, lineCount: int) -> (),
    TextCopy: (dst: cstring, src: cstring) -> int,
    TextIsEqual: (text1: cstring, text2: cstring) -> bool,
    TextLength: (text: cstring) -> uint,
    TextFormat: (text: cstring) -> CPointer,
    TextSubtext: (text: cstring, position: int, length: int) -> CPointer,
    TextRemoveSpaces: (text: cstring) -> CPointer,
    GetTextBetween: (text: cstring, begin: cstring, end_: cstring) -> CPointer,
    TextReplace: (text: cstring, search: cstring, replacement: cstring) -> CPointer,
    TextReplaceAlloc: (text: cstring, search: cstring, replacement: cstring) -> CPointer,
    TextReplaceBetween: (text: cstring, begin: cstring, end_: cstring, replacement: cstring) -> CPointer,
    TextReplaceBetweenAlloc: (text: cstring, begin: cstring, end_: cstring, replacement: cstring) -> CPointer,
    TextInsert: (text: cstring, insert: cstring, position: int) -> CPointer,
    TextInsertAlloc: (text: cstring, insert: cstring, position: int) -> CPointer,
    TextJoin: (textList: CPointer, count: int, delimiter: cstring) -> CPointer,
    TextSplit: (text: cstring, delimiter: char, count: CPointer) -> CPointer,
    TextAppend: (text: cstring, append: cstring, position: CPointer) -> (),
    TextFindIndex: (text: cstring, search: cstring) -> int,
    TextToUpper: (text: cstring) -> CPointer,
    TextToLower: (text: cstring) -> CPointer,
    TextToPascal: (text: cstring) -> CPointer,
    TextToSnake: (text: cstring) -> CPointer,
    TextToCamel: (text: cstring) -> CPointer,
    TextToInteger: (text: cstring) -> int,
    TextToFloat: (text: cstring) -> float,
};


return {
    def = {
        -- Font GetFontDefault(void);
        GetFontDefault = fn(Font, {}),
        -- Font LoadFont(const char *fileName);
        LoadFont = fn(Font, { cstring }),
        -- Font LoadFontEx(const char *fileName, int fontSize, const int *codepoints, int codepointCount);
        LoadFontEx = fn(Font, { cstring, int, c.types.pointer, int }),
        -- Font LoadFontFromImage(Image image, Color key, int firstChar);
        LoadFontFromImage = fn(Font, { Image, Color, int }),
        -- Font LoadFontFromMemory(const char *fileType, const unsigned char *fileData, int dataSize, int fontSize, const int *codepoints, int codepointCount);
        LoadFontFromMemory = fn(Font, { cstring, c.types.pointer, int, int, c.types.pointer, int }),
        -- bool IsFontValid(Font font);
        IsFontValid = fn(bool, { Font }),
        -- GlyphInfo *LoadFontData(const unsigned char *fileData, int dataSize, int fontSize, const int *codepoints, int codepointCount, int type, int *glyphCount);
        LoadFontData = fn(c.types.pointer, { c.types.pointer, int, int, c.types.pointer, int, int, c.types.pointer }),
        -- Image GenImageFontAtlas(const GlyphInfo *glyphs, Rectangle **glyphRecs, int glyphCount, int fontSize, int padding, int packMethod);
        GenImageFontAtlas = fn(Image, { c.types.pointer, c.types.pointer, int, int, int, int }),
        -- void UnloadFontData(GlyphInfo *glyphs, int glyphCount);
        UnloadFontData = fn(void, { c.types.pointer, int }),
        -- void UnloadFont(Font font);
        UnloadFont = fn(void, { Font }),
        -- bool ExportFontAsCode(Font font, const char *fileName);
        ExportFontAsCode = fn(bool, { Font, cstring }),

        -- void DrawFPS(int posX, int posY);
        DrawFPS = fn(void, { int, int }),
        -- void DrawText(const char *text, int posX, int posY, int fontSize, Color color);
        DrawText = fn(void, { cstring, int, int, int, Color }),
        -- void DrawTextEx(Font font, const char *text, Vector2 position, float fontSize, float spacing, Color tint);
        DrawTextEx = fn(void, { Font, cstring, Vector2, float, float, Color }),
        -- void DrawTextPro(Font font, const char *text, Vector2 position, Vector2 origin, float rotation, float fontSize, float spacing, Color tint);
        DrawTextPro = fn(void, { Font, cstring, Vector2, Vector2, float, float, float, Color }),
        -- void DrawTextCodepoint(Font font, int codepoint, Vector2 position, float fontSize, Color tint);
        DrawTextCodepoint = fn(void, { Font, int, Vector2, float, Color }),
        -- void DrawTextCodepoints(Font font, const int *codepoints, int codepointCount, Vector2 position, float fontSize, float spacing, Color tint);
        DrawTextCodepoints = fn(void, { Font, c.types.pointer, int, Vector2, float, float, Color }),

        -- void SetTextLineSpacing(int spacing);
        SetTextLineSpacing = fn(void, { int }),
        -- int MeasureText(const char *text, int fontSize);
        MeasureText = fn(int, { cstring, int }),
        -- Vector2 MeasureTextEx(Font font, const char *text, float fontSize, float spacing);
        MeasureTextEx = fn(Vector2, { Font, cstring, float, float }),
        -- Vector2 MeasureTextCodepoints(Font font, const int *codepoints, int length, float fontSize, float spacing);
        MeasureTextCodepoints = fn(Vector2, { Font, c.types.pointer, int, float, float }),
        -- int GetGlyphIndex(Font font, int codepoint);
        GetGlyphIndex = fn(int, { Font, int }),
        -- GlyphInfo GetGlyphInfo(Font font, int codepoint);
        GetGlyphInfo = fn(GlyphInfo, { Font, int }),
        -- Rectangle GetGlyphAtlasRec(Font font, int codepoint);
        GetGlyphAtlasRec = fn(Rectangle, { Font, int }),

        -- char *LoadUTF8(const int *codepoints, int length);
        LoadUTF8 = fn(cstring, { c.types.pointer, int }),
        -- void UnloadUTF8(char *text);
        UnloadUTF8 = fn(void, { cstring }),
        -- int *LoadCodepoints(const char *text, int *count);
        LoadCodepoints = fn(c.types.pointer, { cstring, c.types.pointer }),
        -- void UnloadCodepoints(int *codepoints);
        UnloadCodepoints = fn(void, { c.types.pointer }),
        -- int GetCodepointCount(const char *text);
        GetCodepointCount = fn(int, { cstring }),
        -- int GetCodepoint(const char *text, int *codepointSize);
        GetCodepoint = fn(int, { cstring, c.types.pointer }),
        -- int GetCodepointNext(const char *text, int *codepointSize);
        GetCodepointNext = fn(int, { cstring, c.types.pointer }),
        -- int GetCodepointPrevious(const char *text, int *codepointSize);
        GetCodepointPrevious = fn(int, { cstring, c.types.pointer }),
        -- const char *CodepointToUTF8(int codepoint, int *utf8Size);
        CodepointToUTF8 = fn(cstring, { int, c.types.pointer }),

        -- char **LoadTextLines(const char *text, int *count);
        LoadTextLines = fn(c.types.pointer, { cstring, c.types.pointer }),
        -- void UnloadTextLines(char **text, int lineCount);
        UnloadTextLines = fn(void, { c.types.pointer, int }),
        -- int TextCopy(char *dst, const char *src);
        TextCopy = fn(int, { cstring, cstring }),
        -- bool TextIsEqual(const char *text1, const char *text2);
        TextIsEqual = fn(bool, { cstring, cstring }),
        -- unsigned int TextLength(const char *text);
        TextLength = fn(uint, { cstring }),
        -- const char *TextFormat(const char *text, ...);
        TextFormat = fn(cstring, { cstring }),
        -- const char *TextSubtext(const char *text, int position, int length);
        TextSubtext = fn(cstring, { cstring, int, int }),
        -- const char *TextRemoveSpaces(const char *text);
        TextRemoveSpaces = fn(cstring, { cstring }),
        -- char *GetTextBetween(const char *text, const char *begin, const char *end);
        GetTextBetween = fn(cstring, { cstring, cstring, cstring }),
        -- char *TextReplace(const char *text, const char *search, const char *replacement);
        TextReplace = fn(cstring, { cstring, cstring, cstring }),
        -- char *TextReplaceAlloc(const char *text, const char *search, const char *replacement);
        TextReplaceAlloc = fn(cstring, { cstring, cstring, cstring }),
        -- char *TextReplaceBetween(const char *text, const char *begin, const char *end, const char *replacement);
        TextReplaceBetween = fn(cstring, { cstring, cstring, cstring, cstring }),
        -- char *TextReplaceBetweenAlloc(const char *text, const char *begin, const char *end, const char *replacement);
        TextReplaceBetweenAlloc = fn(cstring, { cstring, cstring, cstring, cstring }),
        -- char *TextInsert(const char *text, const char *insert, int position);
        TextInsert = fn(cstring, { cstring, cstring, int }),
        -- char *TextInsertAlloc(const char *text, const char *insert, int position);
        TextInsertAlloc = fn(cstring, { cstring, cstring, int }),
        -- char *TextJoin(char **textList, int count, const char *delimiter);
        TextJoin = fn(cstring, { c.types.pointer, int, cstring }),
        -- char **TextSplit(const char *text, char delimiter, int *count);
        TextSplit = fn(c.types.pointer, { cstring, char, c.types.pointer }),
        -- void TextAppend(char *text, const char *append, int *position);
        TextAppend = fn(void, { cstring, cstring, c.types.pointer }),
        -- int TextFindIndex(const char *text, const char *search);
        TextFindIndex = fn(int, { cstring, cstring }),
        -- char *TextToUpper(const char *text);
        TextToUpper = fn(cstring, { cstring }),
        -- char *TextToLower(const char *text);
        TextToLower = fn(cstring, { cstring }),
        -- char *TextToPascal(const char *text);
        TextToPascal = fn(cstring, { cstring }),
        -- char *TextToSnake(const char *text);
        TextToSnake = fn(cstring, { cstring }),
        -- char *TextToCamel(const char *text);
        TextToCamel = fn(cstring, { cstring }),

        -- int TextToInteger(const char *text);
        TextToInteger = fn(int, { cstring }),
        -- float TextToFloat(const char *text);
        TextToFloat = fn(float, { cstring }),
    }
}
