package com.company.assembleegameclient.map {
import com.company.assembleegameclient.objects.TextureDataConcrete;
import com.company.util.BitmapUtil;

import flash.display.BitmapData;
import flash.utils.Dictionary;

public class GroundLibrary {

    public static const propsLibrary_:Dictionary = new Dictionary();

    public static const xmlLibrary_:Dictionary = new Dictionary();

    public static const typeToTextureData_:Dictionary = new Dictionary();

    public static var defaultProps_:GroundProperties;

    public static var GROUND_CATEGORY:String = "Ground";

    public static var idToType_:Dictionary = new Dictionary();

    private static var tileTypeColorDict_:Dictionary = new Dictionary();


    public function GroundLibrary() {
        super();
    }

    public static function parseFromXML(param1:XML):void {
        var _loc6_:int = 0;
        var _loc4_:* = null;
        var _loc5_:* = param1.Ground;
        var _loc3_:int = 0;
        var _loc2_:* = param1.Ground;
        for each(_loc4_ in param1.Ground) {
            _loc6_ = _loc4_.@type;
            propsLibrary_[_loc6_] = new GroundProperties(_loc4_);
            xmlLibrary_[_loc6_] = _loc4_;
            typeToTextureData_[_loc6_] = new TextureDataConcrete(_loc4_);
            idToType_[_loc4_.@id] = _loc6_;
        }
        defaultProps_ = propsLibrary_[255];
    }

    public static function getIdFromType(param1:int):String {
        var _loc2_:GroundProperties = propsLibrary_[param1];
        if (_loc2_ == null) {
            return null;
        }
        return _loc2_.id_;
    }

    public static function getPropsFromId(param1:String):GroundProperties {
        return propsLibrary_[idToType_[param1]];
    }

    public static function getBitmapData(param1:int, param2:int = 0):BitmapData {
        if (param1 in typeToTextureData_) {
            return typeToTextureData_[param1].getTexture(param2);
        }
        return new BitmapData(8, 8, true, 0);
    }

    public static function getColor(param1:int):uint {
        var _loc2_:* = null;
        var _loc3_:* = 0;
        var _loc4_:* = null;
        if (!(param1 in tileTypeColorDict_)) {
            _loc2_ = xmlLibrary_[param1];
            if ("Color" in _loc2_) {
                _loc3_ = uint(_loc2_.Color);
            } else {
                _loc4_ = getBitmapData(param1);
                _loc3_ = uint(BitmapUtil.mostCommonColor(_loc4_));
            }
            tileTypeColorDict_[param1] = _loc3_;
        }
        return tileTypeColorDict_[param1];
    }
}
}
