package kabam.rotmg.messaging.impl {
import com.company.assembleegameclient.game.AGameSprite;
import com.company.assembleegameclient.objects.Pet;

import io.decagames.rotmg.pets.data.PetsModel;
import io.decagames.rotmg.pets.data.vo.PetVO;

import kabam.rotmg.messaging.impl.data.StatData;

public class PetUpdater {


    [Inject]
    public var petsModel:PetsModel;

    [Inject]
    public var gameSprite:AGameSprite;

    public function PetUpdater() {
        super();
    }

    public function updatePetVOs(param1:Pet, param2:Vector.<StatData>, param3:Boolean = true):void {
        var _loc4_:int = 0;
        var _loc10_:* = 0;
        var _loc8_:* = null;
        var _loc9_:* = null;
        if (!param3) {
            return;
        }
        var _loc7_:PetVO;
        if ((_loc7_ = param1.vo || this.createPetVO(param1, param2)) == null) {
            return;
        }
        var _loc5_:* = param2;
        var _loc6_:int = 0;
        var _loc11_:* = param2;
        for each(_loc9_ in param2) {
            _loc4_ = _loc9_.statValue_;
            if ((_loc10_ = uint(_loc9_.statType_)) == 80) {
                _loc7_.setSkin(_loc4_);
            } else if (_loc10_ == 81) {
                _loc7_.setID(_loc4_);
            } else if (_loc10_ == 82) {
                _loc7_.setName(_loc9_.strStatValue_);
            } else if (_loc10_ == 83) {
                _loc7_.setType(_loc4_);
            } else if (_loc10_ == 84) {
                _loc7_.setRarity(_loc4_);
            } else if (_loc10_ == 85) {
                _loc7_.setMaxAbilityPower(_loc4_);
            } else if (_loc10_ == 87) {
                (_loc8_ = _loc7_.abilityList[0]).points = _loc4_;
            } else if (_loc10_ == 88) {
                (_loc8_ = _loc7_.abilityList[1]).points = _loc4_;
            } else if (_loc10_ == 89) {
                (_loc8_ = _loc7_.abilityList[2]).points = _loc4_;
            } else if (_loc10_ == 90) {
                (_loc8_ = _loc7_.abilityList[0]).level = _loc4_;
            } else if (_loc10_ == 91) {
                (_loc8_ = _loc7_.abilityList[1]).level = _loc4_;
            } else if (_loc10_ == 92) {
                (_loc8_ = _loc7_.abilityList[2]).level = _loc4_;
            } else if (_loc10_ == 93) {
                (_loc8_ = _loc7_.abilityList[0]).type = _loc4_;
            } else if (_loc10_ == 94) {
                (_loc8_ = _loc7_.abilityList[1]).type = _loc4_;
            } else if (_loc10_ == 95) {
                (_loc8_ = _loc7_.abilityList[2]).type = _loc4_;
            }
            if (_loc8_) {
                _loc8_.updated.dispatch(_loc8_);
            }
        }
    }

    public function updatePet(param1:Pet, param2:Vector.<StatData>):void {
        var _loc6_:int = 0;
        var _loc5_:StatData = null;
        var _loc3_:int = 0;
        var _loc4_:* = param2;
        for each(_loc5_ in param2) {
            _loc6_ = _loc5_.statValue_;
            if (_loc5_.statType_ == 80) {
                param1.setSkin(_loc6_, false);
            }
            if (_loc5_.statType_ == 2) {
                param1.size_ = _loc6_;
            }
            if (_loc5_.statType_ == 29) {
                param1.condition_[0] = _loc6_;
            }
        }
    }

    private function createPetVO(param1:Pet, param2:Vector.<StatData>):PetVO {
        var _loc7_:* = null;
        var _loc4_:* = null;
        var _loc3_:* = param2;
        var _loc5_:int = 0;
        var _loc6_:* = param2;
        for each(_loc4_ in param2) {
            if (_loc4_.statType_ == 81) {
                _loc7_ = this.petsModel.getCachedVOOnly(_loc4_.statValue_);
                param1.vo = !!_loc7_ ? _loc7_ : (!!this.gameSprite.map.isPetYard ? this.petsModel.getPetVO(_loc4_.statValue_) : new PetVO(_loc4_.statValue_));
                return param1.vo;
            }
        }
        return null;
    }
}
}
