package com.company.util {
import flash.display.BitmapData;
import flash.filters.BitmapFilter;
import flash.geom.ColorTransform;
import flash.geom.Point;
import flash.utils.Dictionary;

public class CachingColorTransformer {

    private static var texCache:Dictionary = new Dictionary();

    private static var baseTfm:ColorTransform = new ColorTransform(1, 1, 1);


    public function CachingColorTransformer() {
        super();
    }

    public static function transformBitmapData(param1:BitmapData, param2:ColorTransform):BitmapData {
        var _loc3_:* = null;
        var _loc5_:Dictionary = texCache[param1];
        var _loc4_:uint = ((param2.redMultiplier * 907 + param2.greenMultiplier) * 911 + param2.blueMultiplier) * 919 + param2.alphaMultiplier;
        if (_loc5_) {
            return _loc5_[_loc4_];
        }
        _loc5_ = new Dictionary();
        _loc3_ = param1.clone();
        _loc3_.colorTransform(_loc3_.rect, param2);
        _loc5_[_loc4_] = _loc3_;
        texCache[param1] = _loc5_;
        return _loc3_;
    }

    public static function filterBitmapData(param1:BitmapData, param2:BitmapFilter):BitmapData {
        var _loc3_:* = null;
        var _loc4_:Dictionary;
        if (_loc4_ = texCache[param1]) {
            return _loc4_[param2];
        }
        _loc4_ = new Dictionary();
        _loc3_ = param1.clone();
        _loc3_.applyFilter(_loc3_, _loc3_.rect, new Point(), param2);
        _loc4_[param2] = _loc3_;
        texCache[param1] = _loc4_;
        return _loc3_;
    }

    public static function alphaBitmapData(param1:BitmapData, param2:Number):BitmapData {
        baseTfm.alphaMultiplier = param2 * 100 * 0.01;
        return transformBitmapData(param1, baseTfm);
    }

    public static function clear():void {
        var _loc5_:int = 0;
        var _loc6_:* = undefined;
        var _loc1_:int = 0;
        var _loc2_:* = texCache;
        for each(var _loc3_ in texCache) {
            _loc5_ = 0;
            _loc6_ = _loc3_;
            for each(var _loc4_ in _loc3_) {
                _loc4_.dispose();
            }
        }
        texCache = new Dictionary();
    }
}
}
