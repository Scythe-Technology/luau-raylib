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
local float = c.types.float;
local cstring = c.types.pointer;
type int = number;
type uint = number;
type bool = number;
type float = number;
type cstring = string | buffer | CPointer;

local Vector2 = structs.Vector2;
local Vector3 = structs.Vector3;
local Vector4 = structs.Vector4;
local Color = structs.Color;
local Rectangle = structs.Rectangle;
local Image = structs.Image;
local Texture2D = structs.Texture2D;
local TextureCubemap = structs.TextureCubemap;
local RenderTexture2D = structs.RenderTexture2D;
local NPatchInfo = structs.NPatchInfo;
local Font = structs.Font;
type Vector2 = raylib.Vector2;
type Vector3 = raylib.Vector3;
type Vector4 = raylib.Vector4;
type Color = raylib.Color;
type Rectangle = raylib.Rectangle;
type Image = raylib.Image;
type Texture2D = raylib.Texture2D;
type TextureCubemap = raylib.TextureCubemap;
type RenderTexture2D = raylib.RenderTexture2D;
type NPatchInfo = raylib.NPatchInfo;
type Font = raylib.Font;

local function fn(returns: any, args: { any })
    return {
        returns = returns,
        args = args,
    };
end

export type Fns = {
    LoadImage: (fileName: cstring) -> Image,
    LoadImageRaw: (fileName: cstring, width: int, height: int, format: int, headerSize: int) -> Image,
    LoadImageAnim: (fileName: cstring, frames: CPointer) -> Image,
    LoadImageAnimFromMemory: (fileType: cstring, fileData: CPointer, dataSize: int, frames: CPointer) -> Image,
    LoadImageFromMemory: (fileType: cstring, fileData: CPointer, dataSize: int) -> Image,
    LoadImageFromTexture: (texture: Texture2D) -> Image,
    LoadImageFromScreen: () -> Image,
    IsImageValid: (image: Image) -> bool,
    UnloadImage: (image: Image) -> (),
    ExportImage: (image: Image, fileName: cstring) -> bool,
    ExportImageToMemory: (image: Image, fileType: cstring, fileSize: CPointer) -> CPointer,
    ExportImageAsCode: (image: Image, fileName: cstring) -> bool,
    GenImageColor: (width: int, height: int, color: Color) -> Image,
    GenImageGradientLinear: (width: int, height: int, direction: int, start: Color, endColor: Color) -> Image,
    GenImageGradientRadial: (width: int, height: int, density: float, inner: Color, outer: Color) -> Image,
    GenImageGradientSquare: (width: int, height: int, density: float, inner: Color, outer: Color) -> Image,
    GenImageChecked: (width: int, height: int, checksX: int, checksY: int, col1: Color, col2: Color) -> Image,
    GenImageWhiteNoise: (width: int, height: int, factor: float) -> Image,
    GenImagePerlinNoise: (width: int, height: int, offsetX: int, offsetY: int, scale: float) -> Image,
    GenImageCellular: (width: int, height: int, tileSize: int) -> Image,
    GenImageText: (width: int, height: int, text: cstring) -> Image,
    ImageCopy: (image: Image) -> Image,
    ImageFromImage: (image: Image, rec: Rectangle) -> Image,
    ImageFromChannel: (image: Image, selectedChannel: int) -> Image,
    ImageText: (text: cstring, fontSize: int, color: Color) -> Image,
    ImageTextEx: (font: Font, text: cstring, fontSize: float, spacing: float, tint: Color) -> Image,
    ImageFormat: (image: CPointer, newFormat: int) -> (),
    ImageToPOT: (image: CPointer, fill: Color) -> (),
    ImageCrop: (image: CPointer, crop: Rectangle) -> (),
    ImageAlphaCrop: (image: CPointer, threshold: float) -> (),
    ImageAlphaClear: (image: CPointer, color: Color, threshold: float) -> (),
    ImageAlphaMask: (image: CPointer, alphaMask: Image) -> (),
    ImageAlphaPremultiply: (image: CPointer) -> (),
    ImageBlurGaussian: (image: CPointer, blurSize: int) -> (),
    ImageKernelConvolution: (image: CPointer, kernel: CPointer, kernelSize: int) -> (),
    ImageResize: (image: CPointer, newWidth: int, newHeight: int) -> (),
    ImageResizeNN: (image: CPointer, newWidth: int, newHeight: int) -> (),
    ImageResizeCanvas: (image: CPointer, newWidth: int, newHeight: int, offsetX: int, offsetY: int, fill: Color) -> (),
    ImageMipmaps: (image: CPointer) -> (),
    ImageDither: (image: CPointer, rBpp: int, gBpp: int, bBpp: int, aBpp: int) -> (),
    ImageFlipVertical: (image: CPointer) -> (),
    ImageFlipHorizontal: (image: CPointer) -> (),
    ImageRotate: (image: CPointer, degrees: int) -> (),
    ImageRotateCW: (image: CPointer) -> (),
    ImageRotateCCW: (image: CPointer) -> (),
    ImageColorTint: (image: CPointer, color: Color) -> (),
    ImageColorInvert: (image: CPointer) -> (),
    ImageColorGrayscale: (image: CPointer) -> (),
    ImageColorContrast: (image: CPointer, contrast: int) -> (),
    ImageColorBrightness: (image: CPointer, brightness: int) -> (),
    ImageColorReplace: (image: CPointer, color: Color, replace: Color) -> (),
    LoadImageColors: (image: Image) -> CPointer,
    LoadImagePalette: (image: Image, maxPaletteSize: int, colorCount: CPointer) -> CPointer,
    UnloadImageColors: (colors: CPointer) -> (),
    UnloadImagePalette: (colors: CPointer) -> (),
    GetImageAlphaBorder: (image: Image, threshold: float) -> Rectangle,
    GetImageColor: (image: Image, x: int, y: int) -> Color,
    ImageClearBackground: (dst: CPointer, color: Color) -> (),
    ImageDrawPixel: (dst: CPointer, posX: int, posY: int, color: Color) -> (),
    ImageDrawPixelV: (dst: CPointer, position: Vector2, color: Color) -> (),
    ImageDrawLine: (dst: CPointer, startPosX: int, startPosY: int, endPosX: int, endPosY: int, color: Color) -> (),
    ImageDrawLineV: (dst: CPointer, start: Vector2, endPos: Vector2, color: Color) -> (),
    ImageDrawLineEx: (dst: CPointer, start: Vector2, endPos: Vector2, thick: int, color: Color) -> (),
    ImageDrawLineStrip: (dst: CPointer, points: CPointer, pointCount: int, color: Color) -> (),
    ImageDrawTriangle: (dst: CPointer, v1: Vector2, v2: Vector2, v3: Vector2, color: Color) -> (),
    ImageDrawTriangleGradient: (dst: CPointer, v1: Vector2, v2: Vector2, v3: Vector2, c1: Color, c2: Color, c3: Color) -> (),
    ImageDrawTriangleLines: (dst: CPointer, v1: Vector2, v2: Vector2, v3: Vector2, color: Color) -> (),
    ImageDrawTriangleFan: (dst: CPointer, points: CPointer, pointCount: int, color: Color) -> (),
    ImageDrawTriangleStrip: (dst: CPointer, points: CPointer, pointCount: int, color: Color) -> (),
    ImageDrawRectangle: (dst: CPointer, posX: int, posY: int, width: int, height: int, color: Color) -> (),
    ImageDrawRectangleV: (dst: CPointer, position: Vector2, size: Vector2, color: Color) -> (),
    ImageDrawRectangleRec: (dst: CPointer, rec: Rectangle, color: Color) -> (),
    ImageDrawRectanglePro: (dst: CPointer, rec: Rectangle, origin: Vector2, rotation: float, color: Color) -> (),
    ImageDrawRectangleLines: (dst: CPointer, posX: int, posY: int, width: int, height: int, color: Color) -> (),
    ImageDrawRectangleLinesEx: (dst: CPointer, rec: Rectangle, thick: int, color: Color) -> (),
    ImageDrawRectangleGradientEx: (dst: CPointer, rec: Rectangle, col1: Color, col2: Color, col3: Color, col4: Color) -> (),
    ImageDrawCircle: (dst: CPointer, centerX: int, centerY: int, radius: int, color: Color) -> (),
    ImageDrawCircleV: (dst: CPointer, center: Vector2, radius: int, color: Color) -> (),
    ImageDrawCircleLines: (dst: CPointer, centerX: int, centerY: int, radius: int, color: Color) -> (),
    ImageDrawCircleLinesV: (dst: CPointer, center: Vector2, radius: int, color: Color) -> (),
    ImageDrawCircleGradient: (dst: CPointer, center: Vector2, radius: float, inner: Color, outer: Color) -> (),
    ImageDrawImage: (dst: CPointer, src: Image, posX: int, posY: int, tint: Color) -> (),
    ImageDrawImageEx: (dst: CPointer, src: Image, position: Vector2, rotation: float, scale: float, tint: Color) -> (),
    ImageDrawImageRec: (dst: CPointer, src: Image, srcRec: Rectangle, position: Vector2, tint: Color) -> (),
    ImageDrawImagePro: (dst: CPointer, src: Image, srcRec: Rectangle, dstRec: Rectangle, origin: Vector2, rotation: float, tint: Color) -> (),
    ImageDrawText: (dst: CPointer, text: cstring, posX: int, posY: int, fontSize: int, color: Color) -> (),
    ImageDrawTextEx: (dst: CPointer, font: Font, text: cstring, position: Vector2, fontSize: float, spacing: float, tint: Color) -> (),
    ImageDrawTextPro: (dst: CPointer, font: Font, text: cstring, position: Vector2, origin: Vector2, rotation: float, fontSize: float, spacing: float, tint: Color) -> (),
    LoadTexture: (fileName: cstring) -> Texture2D,
    LoadTextureFromImage: (image: Image) -> Texture2D,
    LoadTextureCubemap: (image: Image, layout: int) -> TextureCubemap,
    LoadRenderTexture: (width: int, height: int) -> RenderTexture2D,
    LoadRenderTextureEx: (width: int, height: int, format: int) -> RenderTexture2D,
    IsTextureValid: (texture: Texture2D) -> bool,
    UnloadTexture: (texture: Texture2D) -> (),
    IsRenderTextureValid: (target: RenderTexture2D) -> bool,
    UnloadRenderTexture: (target: RenderTexture2D) -> (),
    UpdateTexture: (texture: Texture2D, pixels: CPointer) -> (),
    UpdateTextureRec: (texture: Texture2D, rec: Rectangle, pixels: CPointer) -> (),
    GenTextureMipmaps: (texture: CPointer) -> (),
    SetTextureFilter: (texture: Texture2D, filter: int) -> (),
    SetTextureWrap: (texture: Texture2D, wrap: int) -> (),
    DrawTexture: (texture: Texture2D, posX: int, posY: int, tint: Color) -> (),
    DrawTextureV: (texture: Texture2D, position: Vector2, tint: Color) -> (),
    DrawTextureEx: (texture: Texture2D, position: Vector2, rotation: float, scale: float, tint: Color) -> (),
    DrawTextureRec: (texture: Texture2D, rec: Rectangle, position: Vector2, tint: Color) -> (),
    DrawTexturePro: (texture: Texture2D, srcrec: Rectangle, dstrec: Rectangle, origin: Vector2, rotation: float, tint: Color) -> (),
    DrawTextureNPatch: (texture: Texture2D, nPatchInfo: NPatchInfo, dstrec: Rectangle, origin: Vector2, rotation: float, tint: Color) -> (),
    ColorIsEqual: (col1: Color, col2: Color) -> bool,
    Fade: (color: Color, alpha: float) -> Color,
    ColorToInt: (color: Color) -> int,
    ColorNormalize: (color: Color) -> Vector4,
    ColorFromNormalized: (normalized: Vector4) -> Color,
    ColorToHSV: (color: Color) -> Vector3,
    ColorFromHSV: (hue: float, saturation: float, value: float) -> Color,
    ColorTint: (color: Color, tint: Color) -> Color,
    ColorBrightness: (color: Color, factor: float) -> Color,
    ColorContrast: (color: Color, contrast: float) -> Color,
    ColorAlpha: (color: Color, alpha: float) -> Color,
    ColorAlphaBlend: (dst: Color, src: Color, tint: Color) -> Color,
    ColorLerp: (color1: Color, color2: Color, factor: float) -> Color,
    GetColor: (hexValue: uint) -> Color,
    GetPixelColor: (srcPtr: CPointer, format: int) -> Color,
    SetPixelColor: (dstPtr: CPointer, color: Color, format: int) -> (),
    GetPixelDataSize: (width: int, height: int, format: int) -> int,
};

return {
    def = {
        -- Image LoadImage(const char *fileName);
        LoadImage = fn(Image, {cstring}),
        -- Image LoadImageRaw(const char *fileName, int width, int height, int format, int headerSize);
        LoadImageRaw = fn(Image, {cstring, int, int, int, int}),
        -- Image LoadImageAnim(const char *fileName, int *frames);
        LoadImageAnim = fn(Image, {cstring, c.types.pointer}),
        -- Image LoadImageAnimFromMemory(const char *fileType, const unsigned char *fileData, int dataSize, int *frames);
        LoadImageAnimFromMemory = fn(Image, {cstring, c.types.pointer, int, c.types.pointer}),
        -- Image LoadImageFromMemory(const char *fileType, const unsigned char *fileData, int dataSize);
        LoadImageFromMemory = fn(Image, {cstring, c.types.pointer, int}),
        -- Image LoadImageFromTexture(Texture2D texture);
        LoadImageFromTexture = fn(Image, {Texture2D}),
        -- Image LoadImageFromScreen(void);
        LoadImageFromScreen = fn(Image, {}),
        -- bool IsImageValid(Image image);
        IsImageValid = fn(bool, {Image}),
        -- void UnloadImage(Image image);
        UnloadImage = fn(void, {Image}),
        -- bool ExportImage(Image image, const char *fileName);
        ExportImage = fn(bool, {Image, cstring}),
        -- unsigned char *ExportImageToMemory(Image image, const char *fileType, int *fileSize);
        ExportImageToMemory = fn(c.types.pointer, {Image, cstring, c.types.pointer}),
        -- bool ExportImageAsCode(Image image, const char *fileName);
        ExportImageAsCode = fn(bool, {Image, cstring}),

        -- Image GenImageColor(int width, int height, Color color);
        GenImageColor = fn(Image, {int, int, Color}),
        -- Image GenImageGradientLinear(int width, int height, int direction, Color start, Color end);
        GenImageGradientLinear = fn(Image, {int, int, int, Color, Color}),
        -- Image GenImageGradientRadial(int width, int height, float density, Color inner, Color outer);
        GenImageGradientRadial = fn(Image, {int, int, float, Color, Color}),
        -- Image GenImageGradientSquare(int width, int height, float density, Color inner, Color outer);
        GenImageGradientSquare = fn(Image, {int, int, float, Color, Color}),
        -- Image GenImageChecked(int width, int height, int checksX, int checksY, Color col1, Color col2);
        GenImageChecked = fn(Image, {int, int, int, int, Color, Color}),
        -- Image GenImageWhiteNoise(int width, int height, float factor);
        GenImageWhiteNoise = fn(Image, {int, int, float}),
        -- Image GenImagePerlinNoise(int width, int height, int offsetX, int offsetY, float scale);
        GenImagePerlinNoise = fn(Image, {int, int, int, int, float}),
        -- Image GenImageCellular(int width, int height, int tileSize);
        GenImageCellular = fn(Image, {int, int, int}),
        -- Image GenImageText(int width, int height, const char *text);
        GenImageText = fn(Image, {int, int, cstring}),

        -- Image ImageCopy(Image image);
        ImageCopy = fn(Image, {Image}),
        -- Image ImageFromImage(Image image, Rectangle rec);
        ImageFromImage = fn(Image, {Image, Rectangle}),
        -- Image ImageFromChannel(Image image, int selectedChannel);
        ImageFromChannel = fn(Image, {Image, int}),
        -- Image ImageText(const char *text, int fontSize, Color color);
        ImageText = fn(Image, {cstring, int, Color}),
        -- Image ImageTextEx(Font font, const char *text, float fontSize, float spacing, Color tint);
        ImageTextEx = fn(Image, {Font, cstring, float, float, Color}),
        -- void ImageFormat(Image *image, int newFormat);
        ImageFormat = fn(void, {c.types.pointer, int}),
        -- void ImageToPOT(Image *image, Color fill);
        ImageToPOT = fn(void, {c.types.pointer, Color}),
        -- void ImageCrop(Image *image, Rectangle crop);
        ImageCrop = fn(void, {c.types.pointer, Rectangle}),
        -- void ImageAlphaCrop(Image *image, float threshold);
        ImageAlphaCrop = fn(void, {c.types.pointer, float}),
        -- void ImageAlphaClear(Image *image, Color color, float threshold);
        ImageAlphaClear = fn(void, {c.types.pointer, Color, float}),
        -- void ImageAlphaMask(Image *image, Image alphaMask);
        ImageAlphaMask = fn(void, {c.types.pointer, Image}),
        -- void ImageAlphaPremultiply(Image *image);
        ImageAlphaPremultiply = fn(void, {c.types.pointer}),
        -- void ImageBlurGaussian(Image *image, int blurSize);
        ImageBlurGaussian = fn(void, {c.types.pointer, int}),
        -- void ImageKernelConvolution(Image *image, const float *kernel, int kernelSize);
        ImageKernelConvolution = fn(void, {c.types.pointer, c.types.pointer, int}),
        -- void ImageResize(Image *image, int newWidth, int newHeight);
        ImageResize = fn(void, {c.types.pointer, int, int}),
        -- void ImageResizeNN(Image *image, int newWidth,int newHeight);
        ImageResizeNN = fn(void, {c.types.pointer, int, int}),
        -- void ImageResizeCanvas(Image *image, int newWidth, int newHeight, int offsetX, int offsetY, Color fill);
        ImageResizeCanvas = fn(void, {c.types.pointer, int, int, int, int, Color}),
        -- void ImageMipmaps(Image *image);
        ImageMipmaps = fn(void, {c.types.pointer}),
        -- void ImageDither(Image *image, int rBpp, int gBpp, int bBpp, int aBpp);
        ImageDither = fn(void, {c.types.pointer, int, int, int, int}),
        -- void ImageFlipVertical(Image *image);
        ImageFlipVertical = fn(void, {c.types.pointer}),
        -- void ImageFlipHorizontal(Image *image);
        ImageFlipHorizontal = fn(void, {c.types.pointer}),
        -- void ImageRotate(Image *image, int degrees);
        ImageRotate = fn(void, {c.types.pointer, int}),
        -- void ImageRotateCW(Image *image);
        ImageRotateCW = fn(void, {c.types.pointer}),
        -- void ImageRotateCCW(Image *image);
        ImageRotateCCW = fn(void, {c.types.pointer}),
        -- void ImageColorTint(Image *image, Color color);
        ImageColorTint = fn(void, {c.types.pointer, Color}),
        -- void ImageColorInvert(Image *image);
        ImageColorInvert = fn(void, {c.types.pointer}),
        -- void ImageColorGrayscale(Image *image);
        ImageColorGrayscale = fn(void, {c.types.pointer}),
        -- void ImageColorContrast(Image *image, int contrast);
        ImageColorContrast = fn(void, {c.types.pointer, int}),
        -- void ImageColorBrightness(Image *image, int brightness);
        ImageColorBrightness = fn(void, {c.types.pointer, int}),
        -- void ImageColorReplace(Image *image, Color color, Color replace);
        ImageColorReplace = fn(void, {c.types.pointer, Color, Color}),
        -- Color *LoadImageColors(Image image);
        LoadImageColors = fn(c.types.pointer, {Image}),
        -- Color *LoadImagePalette(Image image, int maxPaletteSize, int *colorCount);
        LoadImagePalette = fn(c.types.pointer, {Image, int, c.types.pointer}),
        -- void UnloadImageColors(Color *colors);
        UnloadImageColors = fn(void, {c.types.pointer}),
        -- void UnloadImagePalette(Color *colors);
        UnloadImagePalette = fn(void, {c.types.pointer}),
        -- Rectangle GetImageAlphaBorder(Image image, float threshold);
        GetImageAlphaBorder = fn(Rectangle, {Image, float}),
        -- Color GetImageColor(Image image, int x, int y);
        GetImageColor = fn(Color, {Image, int, int}),

        -- void ImageClearBackground(Image *dst, Color color);
        ImageClearBackground = fn(void, {c.types.pointer, Color}),
        -- void ImageDrawPixel(Image *dst, int posX, int posY, Color color);
        ImageDrawPixel = fn(void, {c.types.pointer, int, int, Color}),
        -- void ImageDrawPixelV(Image *dst, Vector2 position, Color color);
        ImageDrawPixelV = fn(void, {c.types.pointer, Vector2, Color}),
        -- void ImageDrawLine(Image *dst, int startPosX, int startPosY, int endPosX, int endPosY, Color color);
        ImageDrawLine = fn(void, {c.types.pointer, int, int, int, int, Color}),
        -- void ImageDrawLineV(Image *dst, Vector2 start, Vector2 end, Color color);
        ImageDrawLineV = fn(void, {c.types.pointer, Vector2, Vector2, Color}),
        -- void ImageDrawLineEx(Image *dst, Vector2 start, Vector2 end, int thick, Color color);
        ImageDrawLineEx = fn(void, {c.types.pointer, Vector2, Vector2, int, Color}),
        -- void ImageDrawLineStrip(Image *dst, const Vector2 *points, int pointCount, Color color);
        ImageDrawLineStrip = fn(void, {c.types.pointer, c.types.pointer, int, Color}),
        -- void ImageDrawTriangle(Image *dst, Vector2 v1, Vector2 v2, Vector2 v3, Color color);
        ImageDrawTriangle = fn(void, {c.types.pointer, Vector2, Vector2, Vector2, Color}),
        -- void ImageDrawTriangleGradient(Image *dst, Vector2 v1, Vector2 v2, Vector2 v3, Color c1, Color c2, Color c3);
        ImageDrawTriangleGradient = fn(void, {c.types.pointer, Vector2, Vector2, Vector2, Color, Color, Color}),
        -- void ImageDrawTriangleLines(Image *dst, Vector2 v1, Vector2 v2, Vector2 v3, Color color);
        ImageDrawTriangleLines = fn(void, {c.types.pointer, Vector2, Vector2, Vector2, Color}),
        -- void ImageDrawTriangleFan(Image *dst, const Vector2 *points, int pointCount, Color color);
        ImageDrawTriangleFan = fn(void, {c.types.pointer, c.types.pointer, int, Color}),
        -- void ImageDrawTriangleStrip(Image *dst, const Vector2 *points, int pointCount, Color color);
        ImageDrawTriangleStrip = fn(void, {c.types.pointer, c.types.pointer, int, Color}),
        -- void ImageDrawRectangle(Image *dst, int posX, int posY, int width, int height, Color color);
        ImageDrawRectangle = fn(void, {c.types.pointer, int, int, int, int, Color}),
        -- void ImageDrawRectangleV(Image *dst, Vector2 position, Vector2 size, Color color);
        ImageDrawRectangleV = fn(void, {c.types.pointer, Vector2, Vector2, Color}),
        -- void ImageDrawRectangleRec(Image *dst, Rectangle rec, Color color);
        ImageDrawRectangleRec = fn(void, {c.types.pointer, Rectangle, Color}),
        -- void ImageDrawRectanglePro(Image *dst, Rectangle rec, Vector2 origin, float rotation, Color color);
        ImageDrawRectanglePro = fn(void, {c.types.pointer, Rectangle, Vector2, float, Color}),
        -- void ImageDrawRectangleLines(Image *dst, int posX, int posY, int width, int height, Color color);
        ImageDrawRectangleLines = fn(void, {c.types.pointer, int, int, int, int, Color}),
        -- void ImageDrawRectangleLinesEx(Image *dst, Rectangle rec, int thick, Color color);
        ImageDrawRectangleLinesEx = fn(void, {c.types.pointer, Rectangle, int, Color}),
        -- void ImageDrawRectangleGradientEx(Image *dst, Rectangle rec, Color col1, Color col2, Color col3, Color col4);
        ImageDrawRectangleGradientEx = fn(void, {c.types.pointer, Rectangle, Color, Color, Color, Color}),
        -- void ImageDrawCircle(Image *dst, int centerX, int centerY, int radius, Color color);
        ImageDrawCircle = fn(void, {c.types.pointer, int, int, int, Color}),
        -- void ImageDrawCircleV(Image *dst, Vector2 center, int radius, Color color);
        ImageDrawCircleV = fn(void, {c.types.pointer, Vector2, int, Color}),
        -- void ImageDrawCircleLines(Image *dst, int centerX, int centerY, int radius, Color color);
        ImageDrawCircleLines = fn(void, {c.types.pointer, int, int, int, Color}),
        -- void ImageDrawCircleLinesV(Image *dst, Vector2 center, int radius, Color color);
        ImageDrawCircleLinesV = fn(void, {c.types.pointer, Vector2, int, Color}),
        -- void ImageDrawCircleGradient(Image *dst, Vector2 center, float radius, Color inner, Color outer);
        ImageDrawCircleGradient = fn(void, {c.types.pointer, Vector2, float, Color, Color}),
        -- void ImageDrawImage(Image *dst, Image src, int posX, int posY, Color tint);
        ImageDrawImage = fn(void, {c.types.pointer, Image, int, int, Color}),
        -- void ImageDrawImageEx(Image *dst, Image src, Vector2 position, float rotation, float scale, Color tint);
        ImageDrawImageEx = fn(void, {c.types.pointer, Image, Vector2, float, float, Color}),
        -- void ImageDrawImageRec(Image *dst, Image src, Rectangle srcRec, Vector2 position, Color tint);
        ImageDrawImageRec = fn(void, {c.types.pointer, Image, Rectangle, Vector2, Color}),
        -- void ImageDrawImagePro(Image *dst, Image src, Rectangle srcRec, Rectangle dstRec, Vector2 origin, float rotation, Color tint);
        ImageDrawImagePro = fn(void, {c.types.pointer, Image, Rectangle, Rectangle, Vector2, float, Color}),
        -- void ImageDrawText(Image *dst, const char *text, int posX, int posY, int fontSize, Color color);
        ImageDrawText = fn(void, {c.types.pointer, cstring, int, int, int, Color}),
        -- void ImageDrawTextEx(Image *dst, Font font, const char *text, Vector2 position, float fontSize, float spacing, Color tint);
        ImageDrawTextEx = fn(void, {c.types.pointer, Font, cstring, Vector2, float, float, Color}),
        -- void ImageDrawTextPro(Image *dst, Font font, const char *text, Vector2 position, Vector2 origin, float rotation, float fontSize, float spacing, Color tint);
        ImageDrawTextPro = fn(void, {c.types.pointer, Font, cstring, Vector2, Vector2, float, float, float, Color}),

        -- Texture2D LoadTexture(const char *fileName);
        LoadTexture = fn(Texture2D, {cstring}),
        -- Texture2D LoadTextureFromImage(Image image);
        LoadTextureFromImage = fn(Texture2D, {Image}),
        -- TextureCubemap LoadTextureCubemap(Image image, int layout);
        LoadTextureCubemap = fn(TextureCubemap, {Image, int}),
        -- RenderTexture2D LoadRenderTexture(int width, int height);
        LoadRenderTexture = fn(RenderTexture2D, {int, int}),
        -- RenderTexture2D LoadRenderTextureEx(int width, int height, int format);
        LoadRenderTextureEx = fn(RenderTexture2D, {int, int, int}),
        -- bool IsTextureValid(Texture2D texture);
        IsTextureValid = fn(bool, {Texture2D}),
        -- void UnloadTexture(Texture2D texture);
        UnloadTexture = fn(void, {Texture2D}),
        -- bool IsRenderTextureValid(RenderTexture2D target);
        IsRenderTextureValid = fn(bool, {RenderTexture2D}),
        -- void UnloadRenderTexture(RenderTexture2D target);
        UnloadRenderTexture = fn(void, {RenderTexture2D}),
        -- void UpdateTexture(Texture2D texture, const void *pixels);
        UpdateTexture = fn(void, {Texture2D, c.types.pointer}),
        -- void UpdateTextureRec(Texture2D texture, Rectangle rec, const void *pixels);
        UpdateTextureRec = fn(void, {Texture2D, Rectangle, c.types.pointer}),

        -- void GenTextureMipmaps(Texture2D *texture);
        GenTextureMipmaps = fn(void, {c.types.pointer}),
        -- void SetTextureFilter(Texture2D texture, int filter);
        SetTextureFilter = fn(void, {Texture2D, int}),
        -- void SetTextureWrap(Texture2D texture, int wrap);
        SetTextureWrap = fn(void, {Texture2D, int}),

        -- void DrawTexture(Texture2D texture, int posX, int posY, Color tint);
        DrawTexture = fn(void, {Texture2D, int, int, Color}),
        -- void DrawTextureV(Texture2D texture, Vector2 position, Color tint);
        DrawTextureV = fn(void, {Texture2D, Vector2, Color}),
        -- void DrawTextureEx(Texture2D texture, Vector2 position, float rotation, float scale, Color tint);
        DrawTextureEx = fn(void, {Texture2D, Vector2, float, float, Color}),
        -- void DrawTextureRec(Texture2D texture, Rectangle rec, Vector2 position, Color tint);
        DrawTextureRec = fn(void, {Texture2D, Rectangle, Vector2, Color}),
        -- void DrawTexturePro(Texture2D texture, Rectangle srcrec, Rectangle dstrec, Vector2 origin, float rotation, Color tint);
        DrawTexturePro = fn(void, {Texture2D, Rectangle, Rectangle, Vector2, float, Color}),
        -- void DrawTextureNPatch(Texture2D texture, NPatchInfo nPatchInfo, Rectangle dstrec, Vector2 origin, float rotation, Color tint);
        DrawTextureNPatch = fn(void, {Texture2D, NPatchInfo, Rectangle, Vector2, float, Color}),

        -- bool ColorIsEqual(Color col1, Color col2);
        ColorIsEqual = fn(bool, {Color, Color}),
        -- Color Fade(Color color, float alpha);
        Fade = fn(Color, {Color, float}),
        -- int ColorToInt(Color color);
        ColorToInt = fn(int, {Color}),
        -- Vector4 ColorNormalize(Color color);
        ColorNormalize = fn(Vector4, {Color}),
        -- Color ColorFromNormalized(Vector4 normalized);
        ColorFromNormalized = fn(Color, {Vector4}),
        -- Vector3 ColorToHSV(Color color);
        ColorToHSV = fn(Vector3, {Color}),
        -- Color ColorFromHSV(float hue, float saturation, float value);
        ColorFromHSV = fn(Color, {float, float, float}),
        -- Color ColorTint(Color color, Color tint);
        ColorTint = fn(Color, {Color, Color}),
        -- Color ColorBrightness(Color color, float factor);
        ColorBrightness = fn(Color, {Color, float}),
        -- Color ColorContrast(Color color, float contrast);
        ColorContrast = fn(Color, {Color, float}),
        -- Color ColorAlpha(Color color, float alpha);
        ColorAlpha = fn(Color, {Color, float}),
        -- Color ColorAlphaBlend(Color dst, Color src, Color tint);
        ColorAlphaBlend = fn(Color, {Color, Color, Color}),
        -- Color ColorLerp(Color color1, Color color2, float factor);
        ColorLerp = fn(Color, {Color, Color, float}),
        -- Color GetColor(unsigned int hexValue);
        GetColor = fn(Color, {uint}),
        -- Color GetPixelColor(const void *srcPtr, int format);
        GetPixelColor = fn(Color, {c.types.pointer, int}),
        -- void SetPixelColor(void *dstPtr, Color color, int format);
        SetPixelColor = fn(void, {c.types.pointer, Color, int}),
        -- int GetPixelDataSize(int width, int height, int format);
        GetPixelDataSize = fn(int, {int, int, int}),
    }
}
