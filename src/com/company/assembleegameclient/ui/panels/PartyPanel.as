package com.company.assembleegameclient.ui.panels {
import com.company.assembleegameclient.game.GameSprite;
import com.company.assembleegameclient.objects.Party;
import com.company.assembleegameclient.objects.Player;
import com.company.assembleegameclient.ui.PlayerGameObjectListItem;
import com.company.assembleegameclient.ui.menu.PlayerMenu;
import com.company.assembleegameclient.util.TimeUtil;
import com.company.util.MoreColorUtil;

import flash.display.DisplayObjectContainer;
import flash.events.Event;
import flash.events.MouseEvent;
import flash.geom.ColorTransform;

import kabam.rotmg.text.view.TextFieldDisplayConcrete;
import kabam.rotmg.text.view.stringBuilder.StaticStringBuilder;

public class PartyPanel extends Panel {


    public var menuLayer:DisplayObjectContainer;

    public var memberPanels:Vector.<PlayerGameObjectListItem>;

    public var mouseOver_:Boolean;

    public var menu:PlayerMenu;

    private var prevLen:int;

    private var mapData:TextFieldDisplayConcrete;

    public function PartyPanel(param1:GameSprite) {
        memberPanels = new Vector.<PlayerGameObjectListItem>(6, true);
        super(param1);
        var _loc2_:String = param1.map.maxPlayers == 1 ? "" : " (" + param1.map.playerLength + "/" + param1.map.maxPlayers + ")";
        this.mapData = new TextFieldDisplayConcrete().setStringBuilder(new StaticStringBuilder(param1.map.name_ + _loc2_)).setSize(12).setBold(true).setColor(16777215).setAutoSize("center");
        this.mapData.transform.colorTransform = MoreColorUtil.darkCT;
        this.mapData.x = 93;
        this.mapData.y = -5;
        addChild(this.mapData);
        this.prevLen = param1.map.playerLength;
        this.memberPanels[0] = this.createPartyMemberPanel(0, 15);
        this.memberPanels[1] = this.createPartyMemberPanel(100, 15);
        this.memberPanels[2] = this.createPartyMemberPanel(0, 40);
        this.memberPanels[3] = this.createPartyMemberPanel(100, 40);
        this.memberPanels[4] = this.createPartyMemberPanel(0, 65);
        this.memberPanels[5] = this.createPartyMemberPanel(100, 65);
        addEventListener("addedToStage", this.onAddedToStage, false, 0, true);
        addEventListener("removedFromStage", this.onRemovedFromStage, false, 0, true);
    }

    override public function draw():void {
        var _loc2_:* = null;
        var _loc4_:* = null;
        var _loc8_:* = null;
        var _loc7_:Number = NaN;
        var _loc6_:int = 0;
        var _loc1_:int = 0;
        var _loc3_:int = 0;
        var _loc5_:Party = gs_.map.party_;
        if (gs_.map.playerLength != this.prevLen) {
            this.mapData.setText(gs_.map.name_ + (gs_.map.maxPlayers == 1 ? "" : " (" + gs_.map.playerLength + "/" + gs_.map.maxPlayers + ")"));
            this.prevLen = gs_.map.playerLength;
        }
        if (_loc5_ == null) {
            for each(_loc2_ in this.memberPanels) {
                _loc2_.clear();
            }
            return;
        }
        while (_loc3_ < 6) {
            if (this.mouseOver_ || this.menu != null && this.menu.parent != null) {
                _loc4_ = this.memberPanels[_loc3_].go as Player;
            } else {
                _loc4_ = _loc5_.members_[_loc3_];
            }
            if (_loc4_ != null && _loc4_.map_ == null) {
                _loc4_ = null;
            }
            _loc8_ = null;
            if (_loc4_ != null) {
                if (_loc4_.hp_ < _loc4_.maxHP_ * 0.2) {
                    if (_loc1_ == 0) {
                        _loc1_ = TimeUtil.getTrueTime();
                    }
                    _loc7_ = int(Math.abs(Math.sin(_loc1_ / 200)) * 10) / 10;
                    _loc6_ = 128;
                    _loc8_ = new ColorTransform(1, 1, 1, 1, _loc7_ * _loc6_, -_loc7_ * _loc6_, -_loc7_ * _loc6_);
                }
                if (!_loc4_.starred_) {
                    if (_loc8_ != null) {
                        _loc8_.concat(MoreColorUtil.darkCT);
                    } else {
                        _loc8_ = MoreColorUtil.darkCT;
                    }
                }
            }
            this.memberPanels[_loc3_].draw(_loc4_, _loc8_);
            _loc3_++;
        }
    }

    public function dispose():void {
        this.menuLayer = null;
        this.menu = null;
        this.memberPanels = null;
        removeEventListener("addedToStage", this.onAddedToStage);
        removeEventListener("removedFromStage", this.onRemovedFromStage);
    }

    private function createPartyMemberPanel(param1:int, param2:int):PlayerGameObjectListItem {
        var _loc3_:PlayerGameObjectListItem = new PlayerGameObjectListItem(16777215, false, null);
        addChild(_loc3_);
        _loc3_.x = param1 - 5;
        _loc3_.y = param2 - 8;
        return _loc3_;
    }

    private function removeMenu():void {
        if (this.menu != null) {
            this.menu.remove();
            this.menu = null;
        }
    }

    private function onAddedToStage(param1:Event):void {
        var _loc4_:* = null;
        var _loc5_:* = this.memberPanels;
        var _loc2_:int = 0;
        var _loc3_:* = this.memberPanels;
        for each(_loc4_ in this.memberPanels) {
            _loc4_.addEventListener("mouseOver", this.onMouseOver, false, 0, true);
            _loc4_.addEventListener("mouseOut", this.onMouseOut, false, 0, true);
            _loc4_.addEventListener("mouseDown", this.onMouseDown);
        }
    }

    private function onRemovedFromStage(param1:Event):void {
        var _loc4_:* = null;
        this.removeMenu();
        var _loc5_:* = this.memberPanels;
        var _loc2_:int = 0;
        var _loc3_:* = this.memberPanels;
        for each(_loc4_ in this.memberPanels) {
            _loc4_.removeEventListener("mouseOver", this.onMouseOver);
            _loc4_.removeEventListener("mouseOut", this.onMouseOut);
            _loc4_.removeEventListener("mouseDown", this.onMouseDown);
        }
    }

    private function onMouseOver(param1:MouseEvent):void {
        if (this.menu != null && this.menu.parent != null) {
            return;
        }
        var _loc2_:PlayerGameObjectListItem = param1.currentTarget as PlayerGameObjectListItem;
        var _loc3_:Player = _loc2_.go as Player;
        if (_loc3_ == null || _loc3_.texture == null) {
            return;
        }
        this.mouseOver_ = true;
    }

    private function onMouseOut(param1:MouseEvent):void {
        this.mouseOver_ = false;
    }

    private function onMouseDown(param1:MouseEvent):void {
        this.removeMenu();
        var _loc2_:PlayerGameObjectListItem = param1.currentTarget as PlayerGameObjectListItem;
        _loc2_.setEnabled(false);
        this.menu = new PlayerMenu();
        this.menu.init(gs_, _loc2_.go as Player);
        this.menuLayer.addChild(this.menu);
        this.menu.addEventListener("removedFromStage", this.onMenuRemoved);
    }

    private function onMenuRemoved(param1:Event):void {
        var _loc4_:* = null;
        var _loc6_:* = null;
        var _loc5_:* = this.memberPanels;
        var _loc3_:int = 0;
        var _loc2_:* = this.memberPanels;
        for each(_loc4_ in this.memberPanels) {
            if (_loc6_ = _loc4_ as PlayerGameObjectListItem) {
                _loc6_.setEnabled(true);
            }
        }
        param1.currentTarget.removeEventListener("removedFromStage", this.onMenuRemoved);
    }
}
}
