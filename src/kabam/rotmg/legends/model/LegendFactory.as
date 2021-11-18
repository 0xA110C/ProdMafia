package kabam.rotmg.legends.model {
import com.company.util.ConversionUtil;

import kabam.rotmg.assets.services.CharacterFactory;
import kabam.rotmg.classes.model.CharacterClass;
import kabam.rotmg.classes.model.CharacterSkin;
import kabam.rotmg.classes.model.ClassesModel;
import kabam.rotmg.core.model.PlayerModel;

public class LegendFactory {


    [Inject]
    public var playerModel:PlayerModel;

    [Inject]
    public var classesModel:ClassesModel;

    [Inject]
    public var factory:CharacterFactory;

    private var ownAccountId:String;

    private var legends:Vector.<Legend>;

    public function LegendFactory() {
        super();
    }

    public function makeLegends(param1:XML):Vector.<Legend> {
        this.ownAccountId = this.playerModel.getAccountId();
        this.legends = new Vector.<Legend>(0);
        this.makeLegendsFromList(param1.FameListElem, false);
        this.makeLegendsFromList(param1.MyFameListElem, true);
        return this.legends;
    }

    public function makeLegend(param1:XML):Legend {
        var _loc7_:int = param1.ObjectType;
        var _loc3_:int = param1.Texture;
        var _loc9_:CharacterClass;
        var _loc4_:CharacterSkin = (_loc9_ = this.classesModel.getCharacterClass(_loc7_)).skins.getSkin(_loc3_);
        var _loc2_:int = "Tex1" in param1 ? param1.Tex1 : 0;
        var _loc5_:int = "Tex2" in param1 ? param1.Tex2 : 0;
        var _loc8_:int = !!_loc4_.is16x16 ? 50 : 100;
        var _loc6_:Legend;
        (_loc6_ = new Legend()).place = this.legends.length + 1;
        _loc6_.accountId = param1.@accountId;
        _loc6_.charId = param1.@charId;
        _loc6_.name = param1.Name;
        _loc6_.totalFame = param1.TotalFame;
        _loc6_.character = this.factory.makeIcon(_loc4_.template, _loc8_, _loc2_, _loc5_, _loc6_.place <= 10);
        _loc6_.equipmentSlots = _loc9_.slotTypes;
        _loc6_.equipment = ConversionUtil.toIntVector(param1.Equipment);
        return _loc6_;
    }

    private function makeLegendsFromList(param1:XMLList, param2:Boolean):void {
        var _loc7_:* = null;
        var _loc4_:* = null;
        var _loc3_:* = param1;
        var _loc5_:int = 0;
        var _loc6_:* = param1;
        for each(_loc4_ in param1) {
            if (!this.legendsContains(_loc4_)) {
                (_loc7_ = this.makeLegend(_loc4_)).isOwnLegend = _loc4_.@accountId == this.ownAccountId;
                _loc7_.isFocus = param2;
                this.legends.push(_loc7_);
            }
        }
    }

    private function legendsContains(param1:XML):Boolean {
        var _loc4_:* = null;
        var _loc5_:* = this.legends;
        var _loc2_:int = 0;
        var _loc3_:* = this.legends;
        for each(_loc4_ in this.legends) {
            if (_loc4_.accountId == param1.@accountId && _loc4_.charId == param1.@charId) {
                return true;
            }
        }
        return false;
    }
}
}
