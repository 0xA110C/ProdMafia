package com.company.assembleegameclient.objects {
import com.company.assembleegameclient.engine3d.ObjectFace3D;
import com.company.util.AssetLibrary;

import flash.display.BitmapData;
import flash.geom.Vector3D;

import kabam.rotmg.stage3D.GraphicsFillExtra;

public class ConnectedWall extends ConnectedObject {


    protected var objectXML_:XML;

    protected var bI_:Number = 0.5;

    protected var tI_:Number = 0.25;

    protected var h_:Number = 1.0;

    protected var wallRepeat_:Boolean;

    protected var topRepeat_:Boolean;

    public function ConnectedWall(param1:XML) {
        super(param1);
        this.objectXML_ = param1;
        if ("BaseIndent" in param1) {
            this.bI_ = 0.5 - param1.BaseIndent;
        }
        if ("TopIndent" in param1) {
            this.tI_ = 0.5 - param1.TopIndent;
        }
        if ("Height" in param1) {
            this.h_ = Number(param1.Height);
        }
        this.wallRepeat_ = !("NoWallTextureRepeat" in param1);
        this.topRepeat_ = !("NoTopTextureRepeat" in param1);
    }

    override protected function buildDot():void {
        var _loc9_:Vector3D = new Vector3D(-this.bI_, -this.bI_, 0);
        var _loc7_:Vector3D = new Vector3D(this.bI_, -this.bI_, 0);
        var _loc6_:Vector3D = new Vector3D(this.bI_, this.bI_, 0);
        var _loc2_:Vector3D = new Vector3D(-this.bI_, this.bI_, 0);
        var _loc5_:Vector3D = new Vector3D(-this.tI_, -this.tI_, this.h_);
        var _loc8_:Vector3D = new Vector3D(this.tI_, -this.tI_, this.h_);
        var _loc3_:Vector3D = new Vector3D(this.tI_, this.tI_, this.h_);
        var _loc4_:Vector3D = new Vector3D(-this.tI_, this.tI_, this.h_);
        this.addQuad(_loc8_, _loc5_, _loc9_, _loc7_, texture, true, true);
        this.addQuad(_loc3_, _loc8_, _loc7_, _loc6_, texture, true, true);
        this.addQuad(_loc5_, _loc4_, _loc2_, _loc9_, texture, true, true);
        this.addQuad(_loc4_, _loc3_, _loc6_, _loc2_, texture, true, true);
        var _loc1_:BitmapData = texture;
        if ("DotTexture" in this.objectXML_) {
            _loc1_ = AssetLibrary.getImageFromSet(String(this.objectXML_.DotTexture.File), int(this.objectXML_.DotTexture.Index));
        }
        this.addTop([_loc5_, _loc8_, _loc3_, _loc4_], new <Number>[0.25, 0.25, 0.75, 0.25, 0.25, 0.75], _loc1_);
    }

    override protected function buildShortLine():void {
        var _loc9_:Vector3D = new Vector3D(-this.bI_, -0.5, 0);
        var _loc7_:Vector3D = new Vector3D(this.bI_, -0.5, 0);
        var _loc6_:Vector3D = new Vector3D(this.bI_, this.bI_, 0);
        var _loc2_:Vector3D = new Vector3D(-this.bI_, this.bI_, 0);
        var _loc5_:Vector3D = new Vector3D(-this.tI_, -0.5, this.h_);
        var _loc8_:Vector3D = new Vector3D(this.tI_, -0.5, this.h_);
        var _loc3_:Vector3D = new Vector3D(this.tI_, this.tI_, this.h_);
        var _loc4_:Vector3D = new Vector3D(-this.tI_, this.tI_, this.h_);
        this.addQuad(_loc3_, _loc8_, _loc7_, _loc6_, texture, true, false);
        this.addQuad(_loc5_, _loc4_, _loc2_, _loc9_, texture, false, true);
        this.addQuad(_loc4_, _loc3_, _loc6_, _loc2_, texture, true, true);
        var _loc1_:BitmapData = texture;
        if ("ShortLineTexture" in this.objectXML_) {
            _loc1_ = AssetLibrary.getImageFromSet(String(this.objectXML_.ShortLineTexture.File), int(this.objectXML_.ShortLineTexture.Index));
        }
        this.addTop([_loc5_, _loc8_, _loc3_, _loc4_], new <Number>[0.25, 0, 0.75, 0, 0.25, 0.75], _loc1_);
    }

    override protected function buildL():void {
        var _loc9_:Vector3D = new Vector3D(-this.bI_, -0.5, 0);
        var _loc7_:Vector3D = new Vector3D(this.bI_, -0.5, 0);
        var _loc6_:Vector3D = new Vector3D(this.bI_, -this.bI_, 0);
        var _loc4_:Vector3D = new Vector3D(0.5, -this.bI_, 0);
        var _loc1_:Vector3D = new Vector3D(0.5, this.bI_, 0);
        var _loc8_:Vector3D = new Vector3D(-this.bI_, this.bI_, 0);
        var _loc2_:Vector3D = new Vector3D(-this.tI_, -0.5, this.h_);
        var _loc13_:Vector3D = new Vector3D(this.tI_, -0.5, this.h_);
        var _loc10_:Vector3D = new Vector3D(this.tI_, -this.tI_, this.h_);
        var _loc11_:Vector3D = new Vector3D(0.5, -this.tI_, this.h_);
        var _loc5_:Vector3D = new Vector3D(0.5, this.tI_, this.h_);
        var _loc3_:Vector3D = new Vector3D(-this.tI_, this.tI_, this.h_);
        this.addBit(_loc10_, _loc13_, _loc7_, _loc6_, texture, N2, true, true, true);
        this.addBit(_loc11_, _loc10_, _loc6_, _loc4_, texture, N2, false, true, false);
        this.addQuad(_loc3_, _loc5_, _loc1_, _loc8_, texture, true, false);
        this.addQuad(_loc2_, _loc3_, _loc8_, _loc9_, texture, false, true);
        var _loc12_:BitmapData = texture;
        if ("LTexture" in this.objectXML_) {
            _loc12_ = AssetLibrary.getImageFromSet(String(this.objectXML_.LTexture.File), int(this.objectXML_.LTexture.Index));
        }
        this.addTop([_loc2_, _loc13_, _loc10_, _loc11_, _loc5_, _loc3_], new <Number>[0.25, 0, 0.75, 0, 0.25, 0.75], _loc12_);
    }

    override protected function buildLine():void {
        var _loc9_:Vector3D = new Vector3D(-this.bI_, -0.5, 0);
        var _loc7_:Vector3D = new Vector3D(this.bI_, -0.5, 0);
        var _loc6_:Vector3D = new Vector3D(this.bI_, 0.5, 0);
        var _loc2_:Vector3D = new Vector3D(-this.bI_, 0.5, 0);
        var _loc5_:Vector3D = new Vector3D(-this.tI_, -0.5, this.h_);
        var _loc8_:Vector3D = new Vector3D(this.tI_, -0.5, this.h_);
        var _loc3_:Vector3D = new Vector3D(this.tI_, 0.5, this.h_);
        var _loc4_:Vector3D = new Vector3D(-this.tI_, 0.5, this.h_);
        this.addQuad(_loc3_, _loc8_, _loc7_, _loc6_, texture, false, false);
        this.addQuad(_loc5_, _loc4_, _loc2_, _loc9_, texture, false, false);
        var _loc1_:BitmapData = texture;
        if ("LineTexture" in this.objectXML_) {
            _loc1_ = AssetLibrary.getImageFromSet(String(this.objectXML_.LineTexture.File), int(this.objectXML_.LineTexture.Index));
        }
        this.addTop([_loc5_, _loc8_, _loc3_, _loc4_], new <Number>[0.25, 0, 0.75, 0, 0.25, 1], _loc1_);
    }

    override protected function buildT():void {
        var _loc3_:Vector3D = new Vector3D(-this.bI_, -0.5, 0);
        var _loc7_:Vector3D = new Vector3D(this.bI_, -0.5, 0);
        var _loc9_:Vector3D = new Vector3D(this.bI_, -this.bI_, 0);
        var _loc13_:Vector3D = new Vector3D(0.5, -this.bI_, 0);
        var _loc11_:Vector3D = new Vector3D(0.5, this.bI_, 0);
        var _loc5_:Vector3D = new Vector3D(-0.5, this.bI_, 0);
        var _loc1_:Vector3D = new Vector3D(-0.5, -this.bI_, 0);
        var _loc17_:Vector3D = new Vector3D(-this.bI_, -this.bI_, 0);
        var _loc14_:Vector3D = new Vector3D(-this.tI_, -0.5, this.h_);
        var _loc15_:Vector3D = new Vector3D(this.tI_, -0.5, this.h_);
        var _loc12_:Vector3D = new Vector3D(this.tI_, -this.tI_, this.h_);
        var _loc4_:Vector3D = new Vector3D(0.5, -this.tI_, this.h_);
        var _loc16_:Vector3D = new Vector3D(0.5, this.tI_, this.h_);
        var _loc10_:Vector3D = new Vector3D(-0.5, this.tI_, this.h_);
        var _loc8_:Vector3D = new Vector3D(-0.5, -this.tI_, this.h_);
        var _loc6_:Vector3D = new Vector3D(-this.tI_, -this.tI_, this.h_);
        this.addBit(_loc12_, _loc15_, _loc7_, _loc9_, texture, N2, true);
        this.addBit(_loc4_, _loc12_, _loc9_, _loc13_, texture, N2, false);
        this.addQuad(_loc10_, _loc16_, _loc11_, _loc5_, texture, false, false);
        this.addBit(_loc6_, _loc8_, _loc1_, _loc17_, texture, N0, true);
        this.addBit(_loc14_, _loc6_, _loc17_, _loc3_, texture, N0, false);
        var _loc2_:BitmapData = texture;
        if ("TTexture" in this.objectXML_) {
            _loc2_ = AssetLibrary.getImageFromSet(String(this.objectXML_.TTexture.File), int(this.objectXML_.TTexture.Index));
        }
        this.addTop([_loc14_, _loc15_, _loc12_, _loc4_, _loc16_, _loc10_, _loc8_, _loc6_], new <Number>[0.25, 0, 0.75, 0, 0.25, 0.25], _loc2_);
    }

    override protected function buildCross():void {
        var _loc15_:Vector3D = new Vector3D(-this.bI_, -0.5, 0);
        var _loc5_:Vector3D = new Vector3D(this.bI_, -0.5, 0);
        var _loc6_:Vector3D = new Vector3D(this.bI_, -this.bI_, 0);
        var _loc20_:Vector3D = new Vector3D(0.5, -this.bI_, 0);
        var _loc25_:Vector3D = new Vector3D(0.5, this.bI_, 0);
        var _loc16_:Vector3D = new Vector3D(this.bI_, this.bI_, 0);
        var _loc22_:Vector3D = new Vector3D(this.bI_, 0.5, 0);
        var _loc24_:Vector3D = new Vector3D(-this.bI_, 0.5, 0);
        var _loc12_:Vector3D = new Vector3D(-this.bI_, this.bI_, 0);
        var _loc13_:Vector3D = new Vector3D(-0.5, this.bI_, 0);
        var _loc11_:Vector3D = new Vector3D(-0.5, -this.bI_, 0);
        var _loc1_:Vector3D = new Vector3D(-this.bI_, -this.bI_, 0);
        var _loc14_:Vector3D = new Vector3D(-this.tI_, -0.5, this.h_);
        var _loc9_:Vector3D = new Vector3D(this.tI_, -0.5, this.h_);
        var _loc18_:Vector3D = new Vector3D(this.tI_, -this.tI_, this.h_);
        var _loc17_:Vector3D = new Vector3D(0.5, -this.tI_, this.h_);
        var _loc4_:Vector3D = new Vector3D(0.5, this.tI_, this.h_);
        var _loc3_:Vector3D = new Vector3D(this.tI_, this.tI_, this.h_);
        var _loc19_:Vector3D = new Vector3D(this.tI_, 0.5, this.h_);
        var _loc2_:Vector3D = new Vector3D(-this.tI_, 0.5, this.h_);
        var _loc7_:Vector3D = new Vector3D(-this.tI_, this.tI_, this.h_);
        var _loc23_:Vector3D = new Vector3D(-0.5, this.tI_, this.h_);
        var _loc10_:Vector3D = new Vector3D(-0.5, -this.tI_, this.h_);
        var _loc21_:Vector3D = new Vector3D(-this.tI_, -this.tI_, this.h_);
        this.addBit(_loc18_, _loc9_, _loc5_, _loc6_, texture, N2, true);
        this.addBit(_loc17_, _loc18_, _loc6_, _loc20_, texture, N2, false);
        this.addBit(_loc3_, _loc4_, _loc25_, _loc16_, texture, N4, true);
        this.addBit(_loc19_, _loc3_, _loc16_, _loc22_, texture, N4, false);
        this.addBit(_loc7_, _loc2_, _loc24_, _loc12_, texture, N6, true);
        this.addBit(_loc23_, _loc7_, _loc12_, _loc13_, texture, N6, false);
        this.addBit(_loc21_, _loc10_, _loc11_, _loc1_, texture, N0, true);
        this.addBit(_loc14_, _loc21_, _loc1_, _loc15_, texture, N0, false);
        var _loc8_:BitmapData = texture;
        if ("CrossTexture" in this.objectXML_) {
            _loc8_ = AssetLibrary.getImageFromSet(String(this.objectXML_.CrossTexture.File), int(this.objectXML_.CrossTexture.Index));
        }
        this.addTop([_loc14_, _loc9_, _loc18_, _loc17_, _loc4_, _loc3_, _loc19_, _loc2_, _loc7_, _loc23_, _loc10_, _loc21_], new <Number>[0.25, 0, 0.75, 0, 0.25, 0.25], _loc8_);
    }

    protected function addQuad(param1:Vector3D, param2:Vector3D, param3:Vector3D, param4:Vector3D, param5:BitmapData, param6:Boolean, param7:Boolean):void {
        var _loc11_:* = null;
        var _loc8_:* = NaN;
        var _loc9_:* = NaN;
        var _loc12_:Vector.<Number> = null;
        var _loc13_:int = obj3D_.vL_.length / 3;
        obj3D_.vL_.push(param1.x, param1.y, param1.z, param2.x, param2.y, param2.z, param3.x, param3.y, param3.z, param4.x, param4.y, param4.z);
        var _loc10_:Number = !!param6 ? Number(-(this.bI_ - this.tI_) / (1 - (this.bI_ - this.tI_) - (!!param7 ? this.bI_ - this.tI_ : 0))) : 0;
        obj3D_.uvts_.push(0, 0, 0, 1, 0, 0, 1, 1, 0, _loc10_, 1, 0);
        (_loc11_ = new ObjectFace3D(obj3D_, new <int>[_loc13_, _loc13_ + 1, _loc13_ + 2, _loc13_ + 3])).texture_ = param5;
        _loc11_.bitmapFill_.repeat = this.wallRepeat_;
        obj3D_.faces_.push(_loc11_);
        if (GraphicsFillExtra.getVertexBuffer(_loc11_.bitmapFill_) == null) {
            _loc8_ = 0;
            _loc9_ = 0;
            if (param6) {
                _loc8_ = _loc10_;
            }
            if (param7) {
                _loc9_ = Number(-_loc10_);
            }
            if (_loc9_ == 0 && _loc8_ == 0 && param7 && param4.x == -0.5) {
                _loc9_ = 0.34;
            }
            _loc12_ = Vector.<Number>([-0.5, 0.5, 0, 0, 0, 0.5, 0.5, 0, 1, 0, -0.5 + _loc8_, -0.5, 0, 0, 1, 0.5 + _loc9_, -0.5, 0, 1, 1]);
            GraphicsFillExtra.setVertexBuffer(_loc11_.bitmapFill_, _loc12_);
        }
    }

    protected function addBit(param1:Vector3D, param2:Vector3D, param3:Vector3D, param4:Vector3D, param5:BitmapData, param6:Vector3D, param7:Boolean, param8:Boolean = false, param9:Boolean = false):void {
        var _loc12_:* = null;
        var _loc11_:Vector.<Number> = null;
        var _loc10_:int = obj3D_.vL_.length / 3;
        obj3D_.vL_.push(param1.x, param1.y, param1.z, param2.x, param2.y, param2.z, param3.x, param3.y, param3.z, param4.x, param4.y, param4.z);
        if (param7) {
            obj3D_.uvts_.push(-0.5 + this.tI_, 0, 0, 0, 0, 0, 0, 0, 0, -0.5 + this.bI_, 1, 0);
        } else {
            obj3D_.uvts_.push(1, 0, 0, 1.5 - this.tI_, 0, 0, 0, 0, 0, 1, 1, 0);
        }
        (_loc12_ = new ObjectFace3D(obj3D_, new <int>[_loc10_, _loc10_ + 1, _loc10_ + 2, _loc10_ + 3])).texture_ = param5;
        _loc12_.bitmapFill_.repeat = this.wallRepeat_;
        _loc12_.normalL_ = param6;
        if (param8) {
            if (param9) {
                _loc11_ = Vector.<Number>([-0.75, 0.5, 0, 0, 0, -0.5, 0.5, 0, 1, 0, -0.75, -0.5, 0, 0, 1, -0.5, -0.5, 0, 1, 1]);
            } else {
                _loc11_ = Vector.<Number>([0.5, 0.5, 0, 0, 0, 0.75, 0.5, 0, 1, 0, 0.5, -0.5, 0, 0, 1, 0.75, -0.5, 0, 1, 1]);
            }
            GraphicsFillExtra.setVertexBuffer(_loc12_.bitmapFill_, _loc11_);
            obj3D_.faces_.push(_loc12_);
        }
    }

    protected function addTop(param1:Array, param2:Vector.<Number>, param3:BitmapData):void {
        var _loc4_:* = null;
        var _loc8_:int = 0;
        var _loc14_:ObjectFace3D = null;
        var _loc15_:Vector.<Number> = null;
        var _loc7_:int = 0;
        var _loc5_:* = null;
        var _loc10_:Array = null;
        var _loc12_:Array = null;
        var _loc9_:uint = param1.length;
        var _loc6_:int = 0;
        var _loc13_:int = obj3D_.vL_.length / 3;
        var _loc11_:Vector.<int> = new Vector.<int>();
        _loc8_ = 0;
        while (_loc8_ < _loc9_) {
            obj3D_.vL_.push(param1[_loc8_].x, param1[_loc8_].y, param1[_loc8_].z);
            _loc11_.push(_loc13_ + _loc8_);
            if (_loc8_ == 0) {
                obj3D_.uvts_.push(param2[0], param2[1], 0);
            } else if (_loc8_ == 1) {
                obj3D_.uvts_.push(param2[2], param2[3], 0);
            } else if (_loc8_ == param1.length - 1) {
                obj3D_.uvts_.push(param2[4], param2[5], 0);
            } else {
                obj3D_.uvts_.push(0, 0, 0);
            }
            _loc8_++;
        }
        (_loc4_ = new ObjectFace3D(obj3D_, _loc11_)).texture_ = param3;
        _loc4_.bitmapFill_.repeat = this.topRepeat_;
        obj3D_.faces_.push(_loc4_);
        if (_loc11_.length == 6) {
            (_loc14_ = new ObjectFace3D(obj3D_, _loc11_)).texture_ = param3;
            _loc14_.bitmapFill_.repeat = this.topRepeat_;
            obj3D_.faces_.push(_loc14_);
        }
        if (_loc11_.length == 4 && GraphicsFillExtra.getVertexBuffer(_loc4_.bitmapFill_) == null) {
            _loc15_ = new Vector.<Number>();
            _loc9_ = _loc11_.length;
            _loc8_ = 0;
            while (_loc8_ < _loc9_) {
                if (_loc8_ == 3) {
                    _loc7_ = 2;
                } else if (_loc8_ == 2) {
                    _loc7_ = 3;
                } else {
                    _loc7_ = _loc8_;
                }
                _loc15_.push(obj3D_.vL_[_loc11_[_loc7_] * 3], obj3D_.vL_[_loc11_[_loc7_] * 3 + 1] * -1, obj3D_.vL_[_loc11_[_loc7_] * 3 + 2], obj3D_.uvts_[_loc11_[_loc7_ != 2 ? _loc7_ : _loc7_ - 1] * 3], obj3D_.uvts_[_loc11_[_loc7_ != 2 ? _loc7_ : _loc7_ + 1] * 3 + 1]);
                _loc8_++;
            }
            GraphicsFillExtra.setVertexBuffer(_loc4_.bitmapFill_, _loc15_);
        } else if (_loc11_.length == 6 && GraphicsFillExtra.getVertexBuffer(_loc4_.bitmapFill_) == null) {
            _loc5_ = [0, 1, 5, 2];
            _loc10_ = [2, 3, 5, 4];
            _loc12_ = [5, 0, 2, 1];
            _loc9_ = 0;
            while (_loc9_ < 2) {
                if (_loc9_ == 1) {
                    _loc5_ = _loc10_;
                }
                _loc15_ = new Vector.<Number>();
                _loc7_ = 0;
                _loc6_ = 0;
                for each(_loc8_ in _loc5_) {
                    if (_loc9_ == 1) {
                        _loc6_ = _loc12_[_loc7_];
                    } else {
                        _loc6_ = _loc8_;
                    }
                    _loc15_.push(obj3D_.vL_[_loc11_[_loc8_] * 3], obj3D_.vL_[_loc11_[_loc8_] * 3 + 1] * -1, obj3D_.vL_[_loc11_[_loc8_] * 3 + 2], obj3D_.uvts_[_loc11_[_loc6_ != 2 ? _loc6_ : _loc6_ - 1] * 3], obj3D_.uvts_[_loc11_[_loc6_ != 2 ? _loc6_ : _loc6_ + 1] * 3 + 1]);
                    _loc7_++;
                }
                if (_loc9_ == 1) {
                    GraphicsFillExtra.setVertexBuffer(_loc14_.bitmapFill_, _loc15_);
                } else {
                    GraphicsFillExtra.setVertexBuffer(_loc4_.bitmapFill_, _loc15_);
                }
                _loc9_++;
            }
        }
    }
}
}
