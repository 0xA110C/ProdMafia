package com.company.assembleegameclient.ui {
import com.company.assembleegameclient.objects.GameObject;
import com.company.assembleegameclient.objects.Player;
import com.company.assembleegameclient.ui.tooltip.PlayerToolTip;
import com.company.util.MoreColorUtil;

import flash.events.Event;
import flash.events.MouseEvent;
import flash.geom.ColorTransform;

import kabam.rotmg.core.signals.HideTooltipsSignal;
import kabam.rotmg.core.signals.ShowTooltipSignal;
import kabam.rotmg.tooltips.HoverTooltipDelegate;
import kabam.rotmg.tooltips.TooltipAble;

public class PlayerGameObjectListItem extends GameObjectListItem implements TooltipAble {


    public const hoverTooltipDelegate:HoverTooltipDelegate = new HoverTooltipDelegate();

    private var enabled:Boolean = true;

    private var starred:Boolean = false;

    public function PlayerGameObjectListItem(param1:uint, param2:Boolean, param3:GameObject) {
        super(param1, param2, param3);
        var _loc4_:Player;
        if (_loc4_ = param3 as Player) {
            this.starred = _loc4_.starred_;
        }
        addEventListener("addedToStage", this.onAddedToStage, false, 0, true);
        addEventListener("removedFromStage", this.onRemovedFromStage, false, 0, true);
    }

    override public function draw(param1:GameObject, param2:ColorTransform = null):void {
        var _loc3_:Player = param1 as Player;
        if (_loc3_ && this.starred != _loc3_.starred_) {
            transform.colorTransform = param2 || MoreColorUtil.identity;
            this.starred = _loc3_.starred_;
        }
        super.draw(param1, param2);
    }

    public function setEnabled(param1:Boolean):void {
        if (this.enabled != param1 && Player(go) != null) {
            this.enabled = param1;
            this.hoverTooltipDelegate.tooltip = !!this.enabled ? new PlayerToolTip(Player(go)) : null;
            if (!this.enabled) {
                this.hoverTooltipDelegate.getShowToolTip().dispatch(this.hoverTooltipDelegate.tooltip);
            }
        }
    }

    public function setShowToolTipSignal(param1:ShowTooltipSignal):void {
        this.hoverTooltipDelegate.setShowToolTipSignal(param1);
    }

    public function getShowToolTip():ShowTooltipSignal {
        return this.hoverTooltipDelegate.getShowToolTip();
    }

    public function setHideToolTipsSignal(param1:HideTooltipsSignal):void {
        this.hoverTooltipDelegate.setHideToolTipsSignal(param1);
    }

    public function getHideToolTips():HideTooltipsSignal {
        return this.hoverTooltipDelegate.getHideToolTips();
    }

    private function onAddedToStage(param1:Event):void {
        addEventListener("mouseOver", this.onMouseOver, false, 0, true);
        this.hoverTooltipDelegate.setDisplayObject(this);
        addEventListener("rightClick", this.onRightClick, false, 0, true);
    }

    private function onRemovedFromStage(param1:Event):void {
        removeEventListener("mouseOver", this.onMouseOver);
        removeEventListener("addedToStage", this.onAddedToStage);
        removeEventListener("removedFromStage", this.onRemovedFromStage);
        removeEventListener("rightClick", this.onRightClick);
    }

    private function onRightClick(param1:MouseEvent):void {
        if (this.go.map_.isNexus) {
            this.go.map_.gs_.gsc_.requestTrade(go.name_);
        } else {
            this.go.map_.gs_.gsc_.teleport(go.objectId_);
        }
    }

    private function onMouseOver(param1:MouseEvent):void {
        this.hoverTooltipDelegate.tooltip = !!this.enabled ? new PlayerToolTip(Player(go)) : null;
    }
}
}
