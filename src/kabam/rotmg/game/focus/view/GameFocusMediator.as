package kabam.rotmg.game.focus.view {
import com.company.assembleegameclient.game.GameSprite;
import com.company.assembleegameclient.objects.GameObject;

import flash.utils.Dictionary;

import kabam.rotmg.game.focus.control.SetGameFocusSignal;

import robotlegs.bender.bundles.mvcs.Mediator;

public class GameFocusMediator extends Mediator {


    [Inject]
    public var signal:SetGameFocusSignal;

    [Inject]
    public var view:GameSprite;

    public function GameFocusMediator() {
        super();
    }

    override public function initialize():void {
        this.signal.add(this.onSetGameFocus);
    }

    override public function destroy():void {
        this.signal.remove(this.onSetGameFocus);
    }

    private function onSetGameFocus(param1:String = ""):void {
        this.view.setFocus(this.getFocusById(param1));
    }

    private function getFocusById(param1:String):GameObject {
        var _loc6_:* = null;
        if (param1 == "") {
            return this.view.map.player_;
        }
        var _loc4_:Dictionary;
        var _loc5_:* = _loc4_ = this.view.map.goDict_;
        var _loc3_:int = 0;
        var _loc2_:* = _loc4_;
        for each(_loc6_ in _loc4_) {
            if (_loc6_.name_ == param1) {
                return _loc6_;
            }
        }
        return this.view.map.player_;
    }
}
}
