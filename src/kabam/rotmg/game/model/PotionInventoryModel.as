package kabam.rotmg.game.model {
import flash.utils.Dictionary;

import kabam.rotmg.ui.model.PotionModel;

import org.osflash.signals.Signal;

public class PotionInventoryModel {

    public static const HEALTH_POTION_ID:int = 2594;

    public static const HEALTH_POTION_SLOT:int = 1000000;

    public static const MAGIC_POTION_ID:int = 2595;

    public static const MAGIC_POTION_SLOT:int = 1000001;


    public var potionModels:Dictionary;

    public var updatePosition:Signal;

    public function PotionInventoryModel() {
        super();
        this.potionModels = new Dictionary();
        this.updatePosition = new Signal(int);
    }

    public static function getPotionSlot(param1:int):int {
        switch (int(param1) - 2594) {
            case 0:
                return 1000000;
            case 1:
                return 1000001;
            default:
                return 0;
        }
    }

    public function initializePotionModels(param1:XML):void {
        var _loc2_:int = 0;
        var _loc4_:* = null;
        var _loc8_:int = param1.PotionPurchaseCooldown;
        var _loc3_:int = param1.PotionPurchaseCostCooldown;
        var _loc10_:int = param1.MaxStackablePotions;
        var _loc6_:* = [];
        var _loc9_:* = param1.PotionPurchaseCosts.cost;
        var _loc7_:int = 0;
        var _loc5_:* = param1.PotionPurchaseCosts.cost;
        for each(_loc2_ in param1.PotionPurchaseCosts.cost) {
            _loc6_.push(_loc2_);
        }
        (_loc4_ = new PotionModel()).purchaseCooldownMillis = _loc8_;
        _loc4_.priceCooldownMillis = _loc3_;
        _loc4_.maxPotionCount = _loc10_;
        _loc4_.objectId = 2594;
        _loc4_.position = 0;
        _loc4_.costs = _loc6_;
        this.potionModels[_loc4_.position] = _loc4_;
        _loc4_.update.add(this.update);
        (_loc4_ = new PotionModel()).purchaseCooldownMillis = _loc8_;
        _loc4_.priceCooldownMillis = _loc3_;
        _loc4_.maxPotionCount = _loc10_;
        _loc4_.objectId = 2595;
        _loc4_.position = 1;
        _loc4_.costs = _loc6_;
        this.potionModels[_loc4_.position] = _loc4_;
        _loc4_.update.add(this.update);
    }

    public function getPotionModel(param1:uint):PotionModel {
        var _loc4_:* = undefined;
        var _loc5_:* = this.potionModels;
        var _loc2_:int = 0;
        var _loc3_:* = this.potionModels;
        for (_loc4_ in this.potionModels) {
            if (this.potionModels[_loc4_].objectId == param1) {
                return this.potionModels[_loc4_];
            }
        }
        return null;
    }

    private function update(param1:int):void {
        this.updatePosition.dispatch(param1);
    }
}
}
