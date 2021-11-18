package com.company.util {
import flash.display.BitmapData;
import flash.geom.Matrix;
import flash.geom.Point;
import flash.geom.Rectangle;
import flash.utils.Dictionary;

public class BitmapUtil {

    static const zeroPoint:Point = new Point(0, 0);

    static var rect:Rectangle = new Rectangle();


    public function BitmapUtil(param1:StaticEnforcer_2478) {
        super();
    }

    public static function mirror(param1:BitmapData, param2:int = 0):BitmapData {
        var _loc3_:int = 0;
        var _loc5_:int = 0;
        if (param2 == 0) {
            param2 = param1.width;
        }
        var _loc4_:int = param1.height;
        var _loc6_:BitmapData = new BitmapData(param1.width, _loc4_, true, 0);
        while (_loc5_ < param2) {
            _loc3_ = 0;
            while (_loc3_ < _loc4_) {
                _loc6_.setPixel32(param2 - _loc5_ - 1, _loc3_, param1.getPixel32(_loc5_, _loc3_));
                _loc3_++;
            }
            _loc5_++;
        }
        return _loc6_;
    }

    public static function rotateBitmapData(param1:BitmapData, param2:int):BitmapData {
        var _loc3_:Matrix = new Matrix();
        _loc3_.translate(-param1.width * 0.5, -param1.height * 0.5);
        _loc3_.rotate(param2 * 1.5707963267949);
        _loc3_.translate(param1.height * 0.5, param1.width * 0.5);
        var _loc4_:BitmapData;
        (_loc4_ = new BitmapData(param1.height, param1.width, true, 0)).draw(param1, _loc3_);
        return _loc4_;
    }

    public static function cropToBitmapData(param1:BitmapData, param2:int, param3:int, param4:int, param5:int, param6:int = 0, param7:int = 0, param8:int = 0):BitmapData {
        var _loc9_:BitmapData = new BitmapData(param4, param5, true, 0);
        rect.x = param2;
        rect.y = param3;
        rect.width = param4;
        rect.height = param5;
        _loc9_.copyPixels(param1, rect, new Point(param6 + param7, param6 + param8));
        return _loc9_;
    }

    public static function amountTransparent(param1:BitmapData):Number {
        var _loc4_:int = 0;
        var _loc2_:* = 0;
        var _loc5_:int = 0;
        var _loc6_:int = 0;
        var _loc7_:int = param1.width;
        var _loc3_:int = param1.height;
        while (_loc6_ < _loc7_) {
            _loc4_ = 0;
            while (_loc4_ < _loc3_) {
                _loc2_ = uint(param1.getPixel32(_loc6_, _loc4_) & 4278190080);
                if (_loc2_ == 0) {
                    _loc5_++;
                }
                _loc4_++;
            }
            _loc6_++;
        }
        return _loc5_ / (_loc7_ * _loc3_);
    }

    public static function mostCommonColor(param1:BitmapData):uint {
        var _loc8_:* = 0;
        var _loc12_:* = null;
        var _loc6_:int = 0;
        var _loc5_:int = 0;
        var _loc13_:int = 0;
        var _loc9_:* = null;
        var _loc3_:* = 0;
        var _loc4_:* = 0;
        var _loc10_:* = 0;
        var _loc2_:* = 0;
        var _loc7_:Dictionary = new Dictionary();
        while (_loc13_ < param1.width) {
            _loc6_ = 0;
            while (_loc6_ < param1.width) {
                if (((_loc8_ = uint(param1.getPixel32(_loc13_, _loc6_))) & 4278190080) != 0) {
                    if (!_loc7_.hasOwnProperty(_loc8_.toString())) {
                        _loc7_[_loc8_] = 1;
                    } else {
                        _loc9_ = _loc7_;
                        _loc3_ = _loc8_;
                        _loc4_ = uint(_loc9_[_loc3_] + 1);
                        _loc9_[_loc3_] = _loc4_;
                    }
                }
                _loc6_++;
            }
            _loc13_++;
        }
        var _loc14_:int = 0;
        var _loc11_:* = _loc7_;
        for (_loc12_ in _loc7_) {
            _loc8_ = uint(parseInt(_loc12_));
            if ((_loc5_ = _loc7_[_loc12_]) > _loc2_ || _loc5_ == _loc2_ && _loc8_ > _loc10_) {
                _loc10_ = _loc8_;
                _loc2_ = uint(_loc5_);
            }
        }
        return _loc10_;
    }

    public static function lineOfSight(param1:BitmapData, param2:IntPoint, param3:IntPoint):Boolean {
        var _loc10_:* = 0;
        var _loc7_:int = 0;
        var _loc8_:int = 0;
        var _loc14_:int = 0;
        var _loc15_:* = int(param1.width);
        var _loc16_:* = int(param1.height);
        var _loc21_:* = int(param2.x());
        var _loc6_:* = int(param2.y());
        var _loc11_:* = int(param3.x());
        var _loc12_:* = int(param3.y());
        var _loc17_:*;
        if (_loc17_ = (_loc6_ > _loc12_ ? _loc6_ - _loc12_ : Number(_loc12_ - _loc6_)) > (_loc21_ > _loc11_ ? _loc21_ - _loc11_ : Number(_loc11_ - _loc21_))) {
            _loc10_ = _loc21_;
            _loc21_ = _loc6_;
            _loc6_ = _loc10_;
            _loc10_ = _loc11_;
            _loc11_ = _loc12_;
            _loc12_ = _loc10_;
            _loc10_ = _loc15_;
            _loc15_ = _loc16_;
            _loc16_ = _loc10_;
        }
        if (_loc21_ > _loc11_) {
            _loc10_ = _loc21_;
            _loc21_ = _loc11_;
            _loc11_ = _loc10_;
            _loc10_ = _loc6_;
            _loc6_ = _loc12_;
            _loc12_ = _loc10_;
        }
        var _loc9_:int = _loc11_ - _loc21_;
        var _loc19_:int = _loc6_ > _loc12_ ? _loc6_ - _loc12_ : Number(_loc12_ - _loc6_);
        var _loc20_:int = -(_loc9_ + 1) * 0.5;
        var _loc4_:int = _loc6_ > _loc12_ ? -1 : 1;
        var _loc18_:int = _loc11_ > _loc15_ - 1 ? _loc15_ - 1 : _loc11_;
        var _loc13_:* = _loc6_;
        var _loc5_:*;
        if ((_loc5_ = _loc21_) < 0) {
            if ((_loc20_ += _loc19_ * -_loc5_) >= 0) {
                _loc7_ = _loc20_ / _loc9_ + 1;
                _loc13_ += _loc4_ * _loc7_;
                _loc20_ -= _loc7_ * _loc9_;
            }
            _loc5_ = 0;
        }
        if (_loc4_ > 0 && _loc13_ < 0 || _loc4_ < 0 && _loc13_ >= _loc16_) {
            _loc8_ = _loc4_ > 0 ? -_loc13_ - 1 : Number(_loc13_ - _loc16_);
            _loc14_ = -(_loc20_ -= _loc9_ * _loc8_) / _loc19_;
            _loc5_ += _loc14_;
            _loc20_ += _loc14_ * _loc19_;
            _loc13_ += _loc8_ * _loc4_;
        }
        while (_loc5_ <= _loc18_) {
            if (_loc4_ > 0 && _loc13_ >= _loc16_ || _loc4_ < 0 && _loc13_ < 0) {
                break;
            }
            if (_loc17_) {
                if (_loc13_ >= 0 && _loc13_ < _loc16_ && param1.getPixel(_loc13_, _loc5_) == 0) {
                    return false;
                }
            } else if (_loc13_ >= 0 && _loc13_ < _loc16_ && param1.getPixel(_loc5_, _loc13_) == 0) {
                return false;
            }
            if ((_loc20_ += _loc19_) >= 0) {
                _loc13_ += _loc4_;
                _loc20_ -= _loc9_;
            }
            _loc5_++;
        }
        return true;
    }
}
}

class StaticEnforcer_2478 {


    function StaticEnforcer_2478() {
        super();
    }
}
