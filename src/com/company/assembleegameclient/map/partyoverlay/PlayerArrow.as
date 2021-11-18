package com.company.assembleegameclient.map.partyoverlay {
import com.company.assembleegameclient.objects.Player;
import com.company.assembleegameclient.ui.menu.Menu;
import com.company.assembleegameclient.ui.menu.PlayerGroupMenu;
import com.company.assembleegameclient.ui.tooltip.PlayerGroupToolTip;

import flash.events.MouseEvent;

public class PlayerArrow extends GameObjectArrow {


    public function PlayerArrow() {
        super(16777215, 4179794, false);
    }

    protected function getMenu():Menu {
        var _loc1_:Player = go_ as Player;
        if (_loc1_ == null || _loc1_.map_ == null) {
            return null;
        }
        var _loc2_:Player = _loc1_.map_.player_;
        if (_loc2_ == null) {
            return null;
        }
        return new PlayerGroupMenu(_loc1_.map_, this.getFullPlayerVec());
    }

    private function getFullPlayerVec():Vector.<Player> {
        var _loc4_:* = null;
        var _loc5_:Vector.<Player> = new <Player>[go_ as Player];
        var _loc3_:* = extraGOs_;
        var _loc1_:int = 0;
        var _loc2_:* = extraGOs_;
        for each(_loc4_ in extraGOs_) {
            _loc5_.push(_loc4_ as Player);
        }
        return _loc5_;
    }

    override protected function onMouseOver(param1:MouseEvent):void {
        super.onMouseOver(param1);
        setToolTip(new PlayerGroupToolTip(this.getFullPlayerVec(), false));
    }

    override protected function onMouseOut(param1:MouseEvent):void {
        super.onMouseOut(param1);
        setToolTip(null);
    }
}
}
