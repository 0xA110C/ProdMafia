package com.company.assembleegameclient.engine3d {
import com.company.util.ConversionUtil;

import flash.display3D.Context3D;
import flash.utils.ByteArray;

import kabam.rotmg.stage3D.Object3D.Model3D_stage3d;
import kabam.rotmg.stage3D.Object3D.Object3DStage3D;

public class Model3D {

    private static var modelLib_:Object = {};

    private static var models:Object = {};


    public var vL_:Vector.<Number>;

    public var uvts_:Vector.<Number>;

    public var faces_:Vector.<ModelFace3D>;

    public function Model3D() {
        this.vL_ = new Vector.<Number>();
        this.uvts_ = new Vector.<Number>();
        this.faces_ = new Vector.<ModelFace3D>();
        super();
    }

    public static function parse3DObj(param1:String, param2:ByteArray):void {
        var _loc3_:Model3D_stage3d = new Model3D_stage3d();
        _loc3_.readBytes(param2);
        models[param1] = _loc3_;
    }

    public static function Create3dBuffer(param1:Context3D):void {
        var _loc2_:* = null;
        for each(_loc2_ in models) {
            _loc2_.CreatBuffer(param1);
        }
    }

    public static function parseFromObj(param1:String, param2:String):void {
        var _loc21_:* = null;
        var _loc20_:* = null;
        var _loc19_:* = null;
        var _loc18_:int = 0;
        var _loc8_:* = null;
        var _loc6_:* = null;
        var _loc5_:* = null;
        var _loc4_:* = null;
        var _loc13_:* = null;
        var _loc17_:* = null;
        var _loc15_:* = undefined;
        var _loc22_:int = 0;
        var _loc9_:* = null;
        var _loc3_:Array = param2.split(/\s*\n\s*/);
        var _loc12_:Array = [];
        var _loc14_:Array = [];
        var _loc10_:Array = [];
        var _loc11_:Object = {};
        var _loc7_:Array = [];
        var _loc16_:Array = [];
        for each(_loc21_ in _loc3_) {
            if (_loc21_.charAt(0) == "#" || _loc21_.length == 0) {
                continue;
            }
            if ((_loc8_ = _loc21_.split(/\s+/)).length == 0) {
                continue;
            }
            if ((_loc6_ = _loc8_.shift()).length == 0) {
                continue;
            }
            switch (_loc6_) {
                case "v":
                    if (_loc8_.length != 3) {
                        return;
                    }
                    _loc12_.push(_loc8_);
                    break;
                case "vt":
                    if (_loc8_.length != 2) {
                        return;
                    }
                    _loc14_.push(_loc8_);
                    break;
                case "f":
                    if (_loc8_.length < 3) {
                        return;
                    }
                    _loc7_.push(_loc8_);
                    _loc16_.push(_loc9_);
                    for each(_loc5_ in _loc8_) {
                        if (!_loc11_.hasOwnProperty(_loc5_)) {
                            _loc11_[_loc5_] = _loc10_.length;
                            _loc10_.push(_loc5_);
                        }
                    }
                    break;
                case "usemtl":
                    if (_loc8_.length != 1) {
                        return;
                    }
                    _loc9_ = _loc8_[0];
                    break;
            }
        }
        _loc20_ = new Model3D();
        for each(_loc19_ in _loc10_) {
            _loc4_ = _loc19_.split("/");
            ConversionUtil.addToNumberVector(_loc12_[int(_loc4_[0]) - 1], _loc20_.vL_);
            if (_loc4_.length > 1 && _loc4_[1].length > 0) {
                ConversionUtil.addToNumberVector(_loc14_[int(_loc4_[1]) - 1], _loc20_.uvts_);
                _loc20_.uvts_.push(0);
            } else {
                _loc20_.uvts_.push(0, 0, 0);
            }
        }
        _loc18_ = 0;
        while (_loc18_ < _loc7_.length) {
            _loc13_ = _loc7_[_loc18_];
            _loc17_ = _loc16_[_loc18_];
            _loc15_ = new Vector.<int>();
            _loc22_ = 0;
            while (_loc22_ < _loc13_.length) {
                _loc15_.push(_loc11_[_loc13_[_loc22_]]);
                _loc22_++;
            }
            _loc20_.faces_.push(new ModelFace3D(_loc20_, _loc15_, _loc17_ == null || _loc17_.substr(0, 5) != "Solid"));
            _loc18_++;
        }
        _loc20_.orderFaces();
        modelLib_[param1] = _loc20_;
    }

    public static function getModel(param1:String):Model3D {
        return modelLib_[param1];
    }

    public static function getObject3D(param1:String):Object3D {
        var _loc2_:Model3D = modelLib_[param1];
        if (_loc2_ == null) {
            return null;
        }
        return new Object3D(_loc2_);
    }

    public static function getStage3dObject3D(param1:String):Object3DStage3D {
        var _loc2_:Model3D_stage3d = models[param1];
        if (_loc2_ == null) {
            return null;
        }
        return new Object3DStage3D(_loc2_);
    }

    public function toString():String {
        var _loc1_:* = "";
        _loc1_ += "vL(" + this.vL_.length + "): " + this.vL_.join() + "\n";
        _loc1_ += "uvts(" + this.uvts_.length + "): " + this.uvts_.join() + "\n";
        return _loc1_ + ("faces_(" + this.faces_.length + "): " + this.faces_.join() + "\n");
    }

    public function orderFaces():void {
        this.faces_.sort(ModelFace3D.compare);
    }
}
}
