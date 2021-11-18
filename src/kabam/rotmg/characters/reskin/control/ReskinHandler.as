package kabam.rotmg.characters.reskin.control {
import kabam.rotmg.assets.services.CharacterFactory;
import kabam.rotmg.classes.model.CharacterSkin;
import kabam.rotmg.classes.model.ClassesModel;
import kabam.rotmg.game.model.GameModel;
import kabam.rotmg.messaging.impl.outgoing.Reskin;

public class ReskinHandler {


    [Inject]
    public var model:GameModel;

    [Inject]
    public var classes:ClassesModel;

    [Inject]
    public var factory:CharacterFactory;

    public function ReskinHandler() {
        super();
    }

    public function execute(param1:Reskin):void {
        var _loc4_:* = null;
        var _loc5_:int = 0;
        var _loc3_:* = null;
        var _loc6_:* = null;
        _loc4_ = param1.player || this.model.player;
        _loc5_ = param1.skinID;
        _loc3_ = this.classes.getCharacterClass(_loc4_.objectType_);
        var _loc2_:CharacterSkin = (_loc6_ = this.classes.getCharacterClass(65535)).skins.getSkin(_loc5_) || _loc3_.skins.getSkin(_loc5_);
        _loc4_.skinId = _loc5_;
        _loc4_.skin = this.factory.makeCharacter(_loc2_.template);
        _loc4_.isDefaultAnimatedChar = false;
    }
}
}
