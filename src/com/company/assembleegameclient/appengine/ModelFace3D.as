package com.company.assembleegameclient.engine3d {
public class ModelFace3D {


    public var model_:Model3D;

    public var indicies_:Vector.<int>;

    public var useTexture_:Boolean;

    public function ModelFace3D(param1:Model3D, param2:Vector.<int>, param3:Boolean) {
        super();
        this.model_ = param1;
        this.indicies_ = param2;
        this.useTexture_ = param3;
    }

    public static function compare(param1:ModelFace3D, param2:ModelFace3D):Number {
        var _loc3_:Number = NaN;
        var _loc7_:int = 0;
        var _loc8_:* = 1.7976931348623157e+308;
        var _loc5_:Number = Number.MIN_VALUE;
        _loc7_ = 0;
        while (_loc7_ < param1.indicies_.length) {
            _loc3_ = param2.model_.vL_[param1.indicies_[_loc7_] * 3 + 2];
            _loc8_ = Number(_loc3_ < _loc8_ ? _loc3_ : Number(_loc8_));
            _loc5_ = _loc3_ > _loc5_ ? _loc3_ : Number(_loc5_);
            _loc7_++;
        }
        var _loc6_:* = 1.7976931348623157e+308;
        var _loc4_:Number = Number.MIN_VALUE;
        _loc7_ = 0;
        while (_loc7_ < param2.indicies_.length) {
            _loc3_ = param2.model_.vL_[param2.indicies_[_loc7_] * 3 + 2];
            _loc6_ = Number(_loc3_ < _loc6_ ? _loc3_ : Number(_loc6_));
            _loc4_ = _loc3_ > _loc4_ ? _loc3_ : Number(_loc4_);
            _loc7_++;
        }
        if (_loc6_ > _loc8_) {
            return -1;
        }
        if (_loc6_ < _loc8_) {
            return 1;
        }
        if (_loc4_ > _loc5_) {
            return -1;
        }
        if (_loc4_ < _loc5_) {
            return 1;
        }
        return 0;
    }
}
}
