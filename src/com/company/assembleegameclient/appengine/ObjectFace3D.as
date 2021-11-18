package com.company.assembleegameclient.engine3d {
import com.company.assembleegameclient.util.TextureRedrawer;

import flash.display.BitmapData;
import flash.display.GraphicsBitmapFill;
import flash.display.GraphicsPath;
import flash.display.GraphicsSolidFill;
import flash.geom.Matrix;
import flash.geom.Vector3D;

public class ObjectFace3D {

    public static const blackBitmap:BitmapData = new BitmapData(1, 1, true, 4278190080);


    public const bitmapFill_:GraphicsBitmapFill = new GraphicsBitmapFill();

    public var obj_:Object3D;

    public var indices_:Vector.<int>;

    public var useTexture_:Boolean;

    public var softwareException_:Boolean = false;

    public var texture_:BitmapData = null;

    public var normalL_:Vector3D = null;

    public var normalW_:Vector3D;

    public var shade_:Number = 1;

    private var path_:GraphicsPath;

    private var solidFill_:GraphicsSolidFill;

    private var tToS_:Matrix;

    private var tempMatrix_:Matrix;

    public function ObjectFace3D(param1:Object3D, param2:Vector.<int>, param3:Boolean = true) {
        var _loc6_:int = 0;
        this.solidFill_ = new GraphicsSolidFill(16777215, 1);
        this.tToS_ = new Matrix();
        this.tempMatrix_ = new Matrix();
        super();
        this.obj_ = param1;
        this.indices_ = param2;
        this.useTexture_ = param3;
        var _loc5_:Vector.<int> = new Vector.<int>();
        while (_loc6_ < this.indices_.length) {
            _loc5_.push(_loc6_ == 0 ? 1 : 2);
            _loc6_++;
        }
        var _loc4_:Vector.<Number>;
        (_loc4_ = new Vector.<Number>()).length = this.indices_.length * 2;
        this.path_ = new GraphicsPath(_loc5_, _loc4_);
    }

    public function dispose():void {
        this.indices_ = null;
        this.path_.commands = null;
        this.path_.data = null;
        this.path_ = null;
    }

    public function computeLighting():void {
        this.normalW_ = new Vector3D();
        Plane3D.computeNormal(this.obj_.getVecW(this.indices_[0]), this.obj_.getVecW(this.indices_[1]), this.obj_.getVecW(this.indices_[this.indices_.length - 1]), this.normalW_);
        this.shade_ = Lighting3D.shadeValue(this.normalW_, 0.75);
        if (this.normalL_ != null) {
            this.normalW_ = this.obj_.lToW_.deltaTransformVector(this.normalL_);
        }
    }

    public function draw(param1:Vector.<GraphicsBitmapFill>, param2:uint, param3:BitmapData):void {
        var _loc11_:int = 0;
        var _loc12_:int = 0;
        var _loc8_:int = this.indices_[0] * 2;
        var _loc9_:int = this.indices_[1] * 2;
        var _loc6_:int = this.indices_[this.indices_.length - 1] * 2;
        var _loc7_:Vector.<Number>;
        var _loc4_:Number = (_loc7_ = this.obj_.vS_)[_loc9_] - _loc7_[_loc8_];
        var _loc5_:Number = _loc7_[_loc9_ + 1] - _loc7_[_loc8_ + 1];
        var _loc10_:Number = _loc7_[_loc6_] - _loc7_[_loc8_];
        var _loc13_:Number = _loc7_[_loc6_ + 1] - _loc7_[_loc8_ + 1];
        if (_loc4_ * _loc13_ - _loc5_ * _loc10_ < 0) {
            return;
        }
        if (param3 == null) {
            param3 = blackBitmap;
        } else {
            param3 = TextureRedrawer.redrawFace(param3, this.shade_);
        }
        this.bitmapFill_.bitmapData = param3;
        this.bitmapFill_.matrix = this.tToS(param3);
        while (_loc12_ < this.indices_.length) {
            _loc11_ = this.indices_[_loc12_];
            this.path_.data[_loc12_ * 2] = _loc7_[_loc11_ * 2];
            this.path_.data[_loc12_ * 2 + 1] = _loc7_[_loc11_ * 2 + 1];
            _loc12_++;
        }
        param1.push(this.bitmapFill_);
    }

    private function tToS(param1:BitmapData):Matrix {
        var _loc2_:Vector.<Number> = this.obj_.uvts_;
        var _loc3_:int = this.indices_[0] * 3;
        var _loc7_:int = this.indices_[1] * 3;
        var _loc8_:int = this.indices_[this.indices_.length - 1] * 3;
        var _loc5_:Number = _loc2_[_loc3_] * param1.width;
        var _loc6_:Number = _loc2_[_loc3_ + 1] * param1.height;
        this.tToS_.a = _loc2_[_loc7_] * param1.width - _loc5_;
        this.tToS_.b = _loc2_[_loc7_ + 1] * param1.height - _loc6_;
        this.tToS_.c = _loc2_[_loc8_] * param1.width - _loc5_;
        this.tToS_.d = _loc2_[_loc8_ + 1] * param1.height - _loc6_;
        this.tToS_.tx = _loc5_;
        this.tToS_.ty = _loc6_;
        this.tToS_.invert();
        _loc3_ = this.indices_[0] * 2;
        _loc7_ = this.indices_[1] * 2;
        _loc8_ = this.indices_[this.indices_.length - 1] * 2;
        var _loc4_:Vector.<Number> = this.obj_.vS_;
        this.tempMatrix_.a = _loc4_[_loc7_] - _loc4_[_loc3_];
        this.tempMatrix_.b = _loc4_[_loc7_ + 1] - _loc4_[_loc3_ + 1];
        this.tempMatrix_.c = _loc4_[_loc8_] - _loc4_[_loc3_];
        this.tempMatrix_.d = _loc4_[_loc8_ + 1] - _loc4_[_loc3_ + 1];
        this.tempMatrix_.tx = _loc4_[_loc3_];
        this.tempMatrix_.ty = _loc4_[_loc3_ + 1];
        this.tToS_.concat(this.tempMatrix_);
        return this.tToS_;
    }
}
}
