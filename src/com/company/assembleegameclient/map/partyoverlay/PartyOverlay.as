package com.company.assembleegameclient.map.partyoverlay {
import com.company.assembleegameclient.map.Camera;
import com.company.assembleegameclient.map.Map;
import com.company.assembleegameclient.objects.Party;

import flash.display.Sprite;
import flash.events.Event;

public class PartyOverlay extends Sprite {


    public var map_:Map;

    public var partyMemberArrows_:Vector.<PlayerArrow> = null;

    public var questArrow_:QuestArrow;

    public function PartyOverlay(param1:Map) {
        var _loc3_:* = null;
        var _loc2_:int = 0;
        super();
        this.map_ = param1;
        this.partyMemberArrows_ = new Vector.<PlayerArrow>(6, true);
        while (_loc2_ < 6) {
            _loc3_ = new PlayerArrow();
            this.partyMemberArrows_[_loc2_] = _loc3_;
            addChild(_loc3_);
            _loc2_++;
        }
        this.questArrow_ = new QuestArrow(this.map_);
        addChild(this.questArrow_);
        addEventListener("removedFromStage", this.onRemovedFromStage);
    }

    public function draw(param1:Camera, param2:int):void {
        var _loc8_:Number = NaN;
        var _loc5_:Number = NaN;
        var _loc11_:int = 0;
        var _loc9_:int = 0;
        var _loc6_:* = null;
        var _loc7_:* = null;
        var _loc4_:* = null;
        if (this.map_.player_ == null) {
            return;
        }
        var _loc10_:Party;
        var _loc3_:uint = (_loc10_ = this.map_.party_).members_.length;
        _loc11_ = 0;
        while (_loc11_ < 6) {
            if (!(_loc6_ = this.partyMemberArrows_[_loc11_]).mouseOver_) {
                if (_loc11_ >= _loc3_) {
                    _loc6_.setGameObject(null);
                } else if ((_loc7_ = _loc10_.members_[_loc11_]).drawn_ || _loc7_.map_ == null || _loc7_.dead_) {
                    _loc6_.setGameObject(null);
                } else {
                    _loc6_.setGameObject(_loc7_);
                    _loc9_ = 0;
                    while (_loc9_ < _loc11_) {
                        _loc4_ = this.partyMemberArrows_[_loc9_];
                        _loc8_ = _loc6_.x - _loc4_.x;
                        _loc5_ = _loc6_.y - _loc4_.y;
                        if (_loc8_ * _loc8_ + _loc5_ * _loc5_ < 64) {
                            if (!_loc4_.mouseOver_) {
                                _loc4_.addGameObject(_loc7_);
                            }
                            _loc6_.setGameObject(null);
                            break;
                        }
                        _loc9_++;
                    }
                    _loc6_.draw(param2, param1);
                }
            }
            _loc11_++;
        }
        if (!this.questArrow_.mouseOver_) {
            this.questArrow_.draw(param2, param1);
        }
    }

    private function onRemovedFromStage(param1:Event):void {
        GameObjectArrow.removeMenu();
    }
}
}
