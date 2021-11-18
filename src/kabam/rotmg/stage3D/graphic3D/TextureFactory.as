package kabam.rotmg.stage3D.graphic3D {
import flash.display.BitmapData;
import flash.geom.Matrix;
import flash.geom.Point;
import flash.utils.Dictionary;

import kabam.rotmg.stage3D.proxies.Context3DProxy;
import kabam.rotmg.stage3D.proxies.TextureProxy;

public class TextureFactory {

    private static var textures:Dictionary = new Dictionary();

    private static var flippedTextures:Dictionary = new Dictionary();

    private static var count:int = 0;


    [Inject]
    public var context3D:Context3DProxy;

    public function TextureFactory() {
        super();
    }

    public static function GetFlippedBitmapData(param1:BitmapData):BitmapData {
        var _loc2_:* = null;
        if (param1 in flippedTextures) {
            return flippedTextures[param1];
        }
        _loc2_ = flipBitmapData(param1, "y");
        flippedTextures[param1] = _loc2_;
        return _loc2_;
    }

    private static function flipBitmapData(param1:BitmapData, param2:String = "x"):BitmapData {
        var _loc3_:Matrix = null;
        var _loc4_:BitmapData = new BitmapData(param1.width, param1.height, true, 0);
        if (param2 == "x") {
            _loc3_ = new Matrix(-1, 0, 0, 1, param1.width, 0);
        } else {
            _loc3_ = new Matrix(1, 0, 0, -1, 0, param1.height);
        }
        _loc4_.draw(param1, _loc3_, null, null, null, true);
        return _loc4_;
    }

    public static function disposeTextures():void {
        var _loc3_:int = 0;
        var _loc1_:* = textures;
        for each(var _loc2_ in textures) {
            _loc2_.dispose();
            _loc2_ = null;
        }
        textures = new Dictionary();
        count = 0;
    }

    private static function getNextPowerOf2(param1:int):Number {
        param1--;
        param1 |= param1 >> 1;
        param1 |= param1 >> 2;
        param1 |= param1 >> 4;
        param1 |= param1 >> 8;
        param1 |= param1 >> 16;
        param1++;
        return param1;
    }

    public function make(param1:BitmapData):TextureProxy {
        var _loc4_:int = 0;
        var _loc3_:int = 0;
        var _loc5_:TextureProxy = null;
        if (param1 == null) {
            return null;
        }
        if (param1 in textures) {
            return textures[param1];
        }
        _loc4_ = getNextPowerOf2(param1.width);
        _loc3_ = getNextPowerOf2(param1.height);
        _loc5_ = this.context3D.createTexture(_loc4_, _loc3_, "bgra", true);
        var _loc2_:BitmapData = new BitmapData(_loc4_, _loc3_, true, 0);
        _loc2_.copyPixels(param1, param1.rect, new Point(0, 0));
        _loc5_.uploadFromBitmapData(_loc2_);
        if (count > 1000) {
            disposeTextures();
        }
        textures[param1] = _loc5_;
        count = Number(count) + 1;
        return _loc5_;
    }
}
}
