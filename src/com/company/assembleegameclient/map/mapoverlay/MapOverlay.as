package com.company.assembleegameclient.map.mapoverlay {
import com.company.assembleegameclient.map.Camera;
import com.company.assembleegameclient.parameters.Parameters;

import flash.display.Sprite;

import kabam.rotmg.game.view.components.QueuedStatusText;
import kabam.rotmg.game.view.components.QueuedStatusTextList;

public class MapOverlay extends Sprite {


    private const speechBalloons:Object = {};

    private const queuedText:Object = {};

    public function MapOverlay() {
        super();
        mouseEnabled = true;
        mouseChildren = true;
    }

    public function addSpeechBalloon(param1:SpeechBalloon):void {
        var _loc2_:int = param1.go_.objectId_;
        var _loc3_:SpeechBalloon = this.speechBalloons[_loc2_];
        if (_loc3_ && contains(_loc3_)) {
            removeChild(_loc3_);
        }
        this.speechBalloons[_loc2_] = param1;
        addChild(param1);
    }

    public function addStatusText(param1:CharacterStatusText):void {
        if (Parameters.lowCPUMode && param1.go_ != param1.go_.map_.player_) {
            return;
        }
        addChild(param1);
    }

    public function addQueuedText(param1:QueuedStatusText):void {
        if (Parameters.lowCPUMode && param1.go_ != param1.go_.map_.player_) {
            return;
        }
        var _loc2_:int = param1.go_.objectId_;
        var _loc3_:QueuedStatusTextList = this.makeQueuedStatusTextList();
        _loc3_.append(param1);
    }

    public function draw(param1:Camera, param2:int):void {
        var _loc3_:* = null;
        var _loc4_:int = 0;
        while (_loc4_ < numChildren) {
            _loc3_ = getChildAt(_loc4_) as IMapOverlayElement;
            if (!_loc3_ || _loc3_.draw(param1, param2)) {
                _loc4_++;
            } else {
                _loc3_.dispose();
                _loc3_ = null;
            }
        }
    }

    private function makeQueuedStatusTextList():QueuedStatusTextList {
        var _loc1_:QueuedStatusTextList = new QueuedStatusTextList();
        _loc1_.target = this;
        return _loc1_;
    }
}
}
