package kabam.rotmg.classes.model {
import org.osflash.signals.Signal;

public class ClassesModel {

    public static const WIZARD_ID:int = 782;


    public const selected:Signal = new Signal(CharacterClass);

    private const map:Object = {};

    private const classes:Vector.<CharacterClass> = new Vector.<CharacterClass>(0);

    private var count:uint = 0;

    private var selectedChar:CharacterClass;

    public function ClassesModel() {
        super();
    }

    public function resetCharacterSkinsSelection():void {
        var _loc4_:* = null;
        var _loc2_:* = this.classes;
        var _loc1_:int = 0;
        var _loc3_:* = this.classes;
        for each(_loc4_ in this.classes) {
            _loc4_.resetSkin();
        }
    }

    public function getCount():uint {
        return this.count;
    }

    public function getClassAtIndex(param1:int):CharacterClass {
        return this.classes[param1];
    }

    public function getCharacterClass(param1:int):CharacterClass {
        var _loc2_:* = this.map[param1] || this.makeCharacterClass();
        this.map[param1] = _loc2_;
        return _loc2_;
    }

    public function getSelected():CharacterClass {
        return this.selectedChar || this.getCharacterClass(782);
    }

    public function getCharacterSkin(param1:int):CharacterSkin {
        var _loc4_:* = null;
        var _loc6_:* = null;
        var _loc5_:* = this.classes;
        var _loc3_:int = 0;
        var _loc2_:* = this.classes;
        for each(_loc6_ in this.classes) {
            if ((_loc4_ = _loc6_.skins.getSkin(param1)) != _loc6_.skins.getDefaultSkin()) {
                break;
            }
        }
        return _loc4_;
    }

    private function makeCharacterClass():CharacterClass {
        var _loc1_:CharacterClass = new CharacterClass();
        _loc1_.selected.add(this.onClassSelected);
        this.count = this.classes.push(_loc1_);
        return _loc1_;
    }

    private function onClassSelected(param1:CharacterClass):void {
        if (this.selectedChar != param1) {
            this.selectedChar && this.selectedChar.setIsSelected(false);
            this.selectedChar = param1;
            this.selected.dispatch(param1);
        }
    }
}
}
