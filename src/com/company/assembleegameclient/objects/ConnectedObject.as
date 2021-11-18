package com.company.assembleegameclient.objects {
import com.company.assembleegameclient.engine3d.Object3D;
import com.company.assembleegameclient.engine3d.ObjectFace3D;
import com.company.assembleegameclient.map.Camera;

import flash.display.GraphicsBitmapFill;
import flash.geom.Utils3D;
import flash.geom.Vector3D;
import flash.utils.Dictionary;

public class ConnectedObject extends GameObject {

    protected static const DOT_TYPE:int = 0;

    protected static const SHORT_LINE_TYPE:int = 1;

    protected static const L_TYPE:int = 2;

    protected static const LINE_TYPE:int = 3;

    protected static const T_TYPE:int = 4;

    protected static const CROSS_TYPE:int = 5;

    protected static const N0:Vector3D = new Vector3D(-1, -1, 0);

    protected static const N1:Vector3D = new Vector3D(0, -1, 0);

    protected static const N2:Vector3D = new Vector3D(1, -1, 0);

    protected static const N3:Vector3D = new Vector3D(1, 0, 0);

    protected static const N4:Vector3D = new Vector3D(1, 1, 0);

    protected static const N5:Vector3D = new Vector3D(0, 1, 0);

    protected static const N6:Vector3D = new Vector3D(-1, 1, 0);

    protected static const N7:Vector3D = new Vector3D(-1, 0, 0);

    protected static const N8:Vector3D = new Vector3D(0, 0, 1);

    private static var dict_:Dictionary = null;


    protected var rotation_:int = 0;

    public function ConnectedObject(param1:XML) {
        super(param1);
        hasShadow_ = false;
    }

    private static function init():void {
        dict_ = new Dictionary();
        initHelper(33686018, 0);
        initHelper(16908802, 1);
        initHelper(16843266, 2);
        initHelper(16908546, 3);
        initHelper(16843265, 4);
        initHelper(16843009, 5);
    }

    private static function getConnectedResults(param1:int):ConnectedResults {
        if (dict_ == null) {
            init();
        }
        var _loc2_:* = param1 & 252645135;
        return dict_[_loc2_];
    }

    private static function initHelper(param1:int, param2:int):void {
        var _loc3_:* = 0;
        var _loc4_:int = 0;
        while (_loc4_ < 4) {
            if (!dict_.hasOwnProperty(String(param1))) {
                dict_[param1] = new ConnectedResults(param2, _loc4_);
                _loc3_ = param1 & 255;
                param1 = param1 >> 8 | _loc3_ << 24;
            }
            _loc4_++;
        }
    }

    override public function draw(param1:Vector.<GraphicsBitmapFill>, param2:Camera, param3:int):void {
        var _loc7_:ObjectFace3D = null;
        var _loc6_:int = 0;
        var _loc5_:int = 0;
        var _loc4_:* = null;
        var _loc8_:* = null;
        if (obj3D_ == null) {
            this.rebuild3D();
        }
        Utils3D.projectVectors(param2.wToS_, obj3D_.vW_, obj3D_.vS_, obj3D_.uvts_);
        for each(_loc7_ in obj3D_.faces_) {
            _loc6_ = _loc7_.normalW_.x > 0.4 ? 1 : (Number(_loc7_.normalW_.x < -0.4 ? -1 : 0));
            _loc5_ = _loc7_.normalW_.y > 0.4 ? 1 : (Number(_loc7_.normalW_.y < -0.4 ? -1 : 0));
            _loc4_ = _loc7_.texture_;
            if (_loc6_ != 0 || _loc5_ != 0) {
                if ((_loc8_ = map_.lookupSquare(x_ + _loc6_, y_ + _loc5_)) == null || _loc8_.texture_ == null) {
                    _loc4_ = null;
                }
            }
            _loc7_.draw(param1, 0, _loc4_);
        }
    }

    public function rebuild3D():void {
        obj3D_ = new Object3D();
        var _loc1_:ConnectedResults = getConnectedResults(connectType_);
        if (_loc1_ == null) {
            obj3D_ = null;
            return;
        }
        this.rotation_ = _loc1_.rotation_;
        switch (int(_loc1_.type_)) {
            case 0:
                this.buildDot();
                break;
            case 1:
                this.buildShortLine();
                break;
            case 2:
                this.buildL();
                break;
            case 3:
                this.buildLine();
                break;
            case 4:
                this.buildT();
                break;
            case 5:
                this.buildCross();
                break;
            default:
                obj3D_ = null;
                return;
        }
        obj3D_.setPosition(x_, y_, 0, this.rotation_ * 90);
    }

    protected function buildDot():void {
    }

    protected function buildShortLine():void {
    }

    protected function buildL():void {
    }

    protected function buildLine():void {
    }

    protected function buildT():void {
    }

    protected function buildCross():void {
    }
}
}

class ConnectedResults {


    public var type_:int;

    public var rotation_:int;

    function ConnectedResults(param1:int, param2:int) {
        super();
        this.type_ = param1;
        this.rotation_ = param2;
    }
}
