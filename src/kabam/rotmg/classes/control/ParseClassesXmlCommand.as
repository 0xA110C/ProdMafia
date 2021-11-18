package kabam.rotmg.classes.control {
import kabam.rotmg.assets.model.CharacterTemplate;
import kabam.rotmg.classes.model.CharacterClass;
import kabam.rotmg.classes.model.CharacterClassStat;
import kabam.rotmg.classes.model.CharacterClassUnlock;
import kabam.rotmg.classes.model.CharacterSkin;
import kabam.rotmg.classes.model.CharacterSkinState;
import kabam.rotmg.classes.model.ClassesModel;

public class ParseClassesXmlCommand {


    [Inject]
    public var data:XML;

    [Inject]
    public var classes:ClassesModel;

    public function ParseClassesXmlCommand() {
        super();
    }

    public function execute():void {
        var _loc2_:* = null;
        var _loc1_:XMLList = this.data.Object;
        var _loc3_:int = 0;
        var _loc4_:* = _loc1_;
        for each(_loc2_ in _loc1_) {
            this.parseCharacterClass(_loc2_);
        }
    }

    private function parseCharacterClass(param1:XML):void {
        var _loc2_:int = param1.@type;
        var _loc3_:CharacterClass = this.classes.getCharacterClass(_loc2_);
        this.populateCharacter(_loc3_, param1);
    }

    private function populateCharacter(param1:CharacterClass, param2:XML):void {
        var _loc5_:* = null;
        param1.id = param2.@type;
        param1.name = param2.DisplayId == undefined ? param2.@id : param2.DisplayId;
        param1.description = param2.Description;
        param1.hitSound = param2.HitSound;
        param1.deathSound = param2.DeathSound;
        param1.bloodProb = param2.BloodProb;
        param1.slotTypes = this.parseIntList(param2.SlotTypes);
        param1.defaultEquipment = this.parseIntList(param2.Equipment);
        param1.hp = this.parseCharacterStat(param2, "MaxHitPoints");
        param1.mp = this.parseCharacterStat(param2, "MaxMagicPoints");
        param1.attack = this.parseCharacterStat(param2, "Attack");
        param1.defense = this.parseCharacterStat(param2, "Defense");
        param1.speed = this.parseCharacterStat(param2, "Speed");
        param1.dexterity = this.parseCharacterStat(param2, "Dexterity");
        param1.hpRegeneration = this.parseCharacterStat(param2, "HpRegen");
        param1.mpRegeneration = this.parseCharacterStat(param2, "MpRegen");
        param1.unlockCost = param2.UnlockCost;
        var _loc3_:int = 0;
        var _loc4_:* = param2.UnlockLevel;
        for each(_loc5_ in param2.UnlockLevel) {
            param1.unlocks.push(this.parseUnlock(_loc5_));
        }
        param1.skins.addSkin(this.makeDefaultSkin(param2), true);
    }

    private function makeDefaultSkin(param1:XML):CharacterSkin {
        var _loc2_:String = param1.AnimatedTexture.File;
        var _loc4_:int = param1.AnimatedTexture.Index;
        var _loc3_:CharacterSkin = new CharacterSkin();
        _loc3_.id = 0;
        _loc3_.name = "Skins.Classic";
        _loc3_.template = new CharacterTemplate(_loc2_, _loc4_);
        _loc3_.setState(CharacterSkinState.OWNED);
        _loc3_.setIsSelected(true);
        return _loc3_;
    }

    private function parseUnlock(param1:XML):CharacterClassUnlock {
        var _loc2_:CharacterClassUnlock = new CharacterClassUnlock();
        _loc2_.level = param1.@level;
        _loc2_.character = this.classes.getCharacterClass(param1.@type);
        return _loc2_;
    }

    private function parseCharacterStat(param1:XML, param2:String):CharacterClassStat {
        var _loc4_:* = null;
        var _loc3_:* = null;
        var _loc7_:* = null;
        var _loc8_:XML = param1[param2][0];
        var _loc5_:int = 0;
        var _loc6_:* = param1.LevelIncrease;
        for each(_loc3_ in param1.LevelIncrease) {
            if (_loc3_.text() == param2) {
                _loc4_ = _loc3_;
            }
        }
        (_loc7_ = new CharacterClassStat()).initial = int(_loc8_.toString());
        _loc7_.max = _loc8_.@max;
        _loc7_.rampMin = !!_loc4_ ? _loc4_.@min : 0;
        _loc7_.rampMax = !!_loc4_ ? _loc4_.@max : 0;
        return _loc7_;
    }

    private function parseIntList(param1:String):Vector.<int> {
        var _loc2_:int = 0;
        var _loc3_:Array = param1.split(",");
        var _loc5_:int = _loc3_.length;
        var _loc4_:Vector.<int> = new Vector.<int>(_loc5_, true);
        while (_loc2_ < _loc5_) {
            _loc4_[_loc2_] = int(_loc3_[_loc2_]);
            _loc2_++;
        }
        return _loc4_;
    }
}
}
