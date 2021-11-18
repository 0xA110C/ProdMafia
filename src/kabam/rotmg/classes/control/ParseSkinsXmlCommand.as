package kabam.rotmg.classes.control {
import com.company.assembleegameclient.objects.ObjectLibrary;

import kabam.rotmg.assets.EmbeddedData;
import kabam.rotmg.assets.model.CharacterTemplate;
import kabam.rotmg.classes.model.CharacterClass;
import kabam.rotmg.classes.model.CharacterSkin;
import kabam.rotmg.classes.model.ClassesModel;

public class ParseSkinsXmlCommand {


    [Inject]
    public var model:ClassesModel;

    public function ParseSkinsXmlCommand() {
        super();
    }

    private static function parseNodeEquipment(param1:XML):void {
        var _loc5_:* = null;
        var _loc7_:* = null;
        var _loc6_:int = 0;
        var _loc3_:int = 0;
        _loc5_ = param1.children();
        var _loc4_:int = 0;
        var _loc2_:* = _loc5_;
        for each(_loc7_ in _loc5_) {
            if (_loc7_.attribute("skinType").length() != 0) {
                _loc6_ = _loc7_.@skinType;
                _loc3_ = 16766720;
                if (_loc7_.attribute("color").length() != 0) {
                    _loc3_ = _loc7_.@color;
                }
                ObjectLibrary.skinSetXMLDataLibrary_[_loc6_] = _loc7_;
            }
        }
    }

    public function execute():void {
        var _loc7_:* = null;
        var _loc5_:* = null;
        var _loc4_:* = null;
        _loc5_ = (_loc7_ = EmbeddedData.skinsXML).children();
        var _loc2_:int = 0;
        var _loc6_:* = _loc5_;
        for each(_loc4_ in _loc5_) {
            this.parseNode(_loc4_);
        }
        _loc5_ = (_loc7_ = EmbeddedData.skinsEquipmentSetsXML).children();
        var _loc3_:int = 0;
        var _loc1_:* = _loc5_;
        for each(_loc4_ in _loc5_) {
            parseNodeEquipment(_loc4_);
        }
    }

    private function parseNode(param1:XML):void {
        var _loc3_:String = param1.AnimatedTexture.File;
        var _loc5_:int = param1.AnimatedTexture.Index;
        var _loc4_:CharacterSkin;
        (_loc4_ = new CharacterSkin()).id = param1.@type;
        _loc4_.name = param1.DisplayId == undefined ? param1.@id : param1.DisplayId;
        _loc4_.unlockLevel = param1.UnlockLevel;
        if (param1.hasOwnProperty("NoSkinSelect")) {
            _loc4_.skinSelectEnabled = false;
        }
        if (param1.hasOwnProperty("UnlockSpecial")) {
            _loc4_.unlockSpecial = param1.UnlockSpecial;
        }
        _loc4_.template = new CharacterTemplate(_loc3_, _loc5_);
        if (_loc3_.indexOf("16") >= 0) {
            _loc4_.is16x16 = true;
        }
        var _loc2_:CharacterClass = this.model.getCharacterClass(param1.PlayerClassType);
        _loc2_.skins.addSkin(_loc4_);
    }
}
}
