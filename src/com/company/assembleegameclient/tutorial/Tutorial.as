package com.company.assembleegameclient.tutorial {
import com.company.assembleegameclient.game.GameSprite;
import com.company.assembleegameclient.parameters.Parameters;
import com.company.assembleegameclient.util.TimeUtil;
import com.company.util.PointUtil;

import flash.display.Shape;
import flash.display.Sprite;
import flash.events.Event;
import flash.filters.BlurFilter;

import kabam.rotmg.assets.EmbeddedData;

public class Tutorial extends Sprite {

    public static const NEXT_ACTION:String = "Next";

    public static const MOVE_FORWARD_ACTION:String = "MoveForward";

    public static const MOVE_BACKWARD_ACTION:String = "MoveBackward";

    public static const ROTATE_LEFT_ACTION:String = "RotateLeft";

    public static const ROTATE_RIGHT_ACTION:String = "RotateRight";

    public static const MOVE_LEFT_ACTION:String = "MoveLeft";

    public static const MOVE_RIGHT_ACTION:String = "MoveRight";

    public static const UPDATE_ACTION:String = "Update";

    public static const ATTACK_ACTION:String = "Attack";

    public static const DAMAGE_ACTION:String = "Damage";

    public static const KILL_ACTION:String = "Kill";

    public static const SHOW_LOOT_ACTION:String = "ShowLoot";

    public static const TEXT_ACTION:String = "Text";

    public static const SHOW_PORTAL_ACTION:String = "ShowPortal";

    public static const ENTER_PORTAL_ACTION:String = "EnterPortal";

    public static const NEAR_REQUIREMENT:String = "Near";

    public static const EQUIP_REQUIREMENT:String = "Equip";


    public var gs_:GameSprite;

    public var steps_:Vector.<Step>;

    public var currStepId_:int = 0;

    private var darkBox_:Sprite;

    private var boxesBack_:Shape;

    private var boxes_:Shape;

    private var tutorialMessage_:TutorialMessage = null;

    private var lastTrackingStepTimestamp:uint;

    public function Tutorial(param1:GameSprite) {
        steps_ = new Vector.<Step>();
        darkBox_ = new Sprite();
        boxesBack_ = new Shape();
        boxes_ = new Shape();
        var _loc4_:* = null;
        var _loc6_:* = null;
        super();
        this.gs_ = param1;
        this.lastTrackingStepTimestamp = TimeUtil.getTrueTime();
        var _loc5_:* = EmbeddedData.tutorialXML.Step;
        var _loc3_:int = 0;
        var _loc2_:* = EmbeddedData.tutorialXML.Step;
        for each(_loc4_ in EmbeddedData.tutorialXML.Step) {
            this.steps_.push(new Step(_loc4_));
        }
        addChild(this.boxesBack_);
        addChild(this.boxes_);
        (_loc6_ = this.darkBox_.graphics).clear();
        _loc6_.beginFill(0, 0.1);
        _loc6_.drawRect(0, 0, 800, 600);
        _loc6_.endFill();
        Parameters.data.needsTutorial = false;
        Parameters.save();
        addEventListener("addedToStage", this.onAddedToStage);
        addEventListener("removedFromStage", this.onRemovedFromStage);
    }

    function doneAction(param1:String):void {
        var _loc14_:* = undefined;
        var _loc10_:* = undefined;
        var _loc8_:* = undefined;
        var _loc4_:* = undefined;
        var _loc9_:* = undefined;
        var _loc12_:Boolean = false;
        var _loc6_:* = null;
        var _loc2_:Number = NaN;
        var _loc5_:* = null;
        var _loc11_:* = null;
        if (this.currStepId_ >= this.steps_.length) {
            return;
        }
        var _loc7_:Step = this.steps_[this.currStepId_];
        if (param1 != _loc7_.action_) {
            return;
        }
        var _loc3_:* = _loc7_.reqs_;
        var _loc13_:int = 0;
        var _loc15_:* = _loc7_.reqs_;
        for each(_loc5_ in _loc7_.reqs_) {
            _loc11_ = this.gs_.map.player_;
            switch (_loc14_ = _loc8_ = _loc5_.type_) {
                case "Near":
                    _loc12_ = false;
                    _loc8_ = 0;
                    _loc4_ = this.gs_.map.goDict_;
                    _loc14_ = 0;
                    _loc10_ = this.gs_.map.goDict_;
                    for each(_loc6_ in this.gs_.map.goDict_) {
                        if (_loc6_.objectType_ == _loc5_.objectType_) {
                            _loc2_ = PointUtil.distanceXY(_loc6_.x_, _loc6_.y_, _loc11_.x_, _loc11_.y_);
                            if (_loc2_ <= _loc5_.radius_) {
                                _loc12_ = true;
                                break;
                            }
                        }
                    }
                    if (!_loc12_) {
                        break;
                    }
                    continue;
                case "Equip":
                    break;
                default:
                    trace("ERROR: unrecognized req: " + _loc5_.type_);
                    continue;
            }
            if (_loc11_.equipment_[_loc5_.slot_] != _loc5_.objectType_) {
                break;
            }
        }
        _loc9_ = this;
        this.currStepId_++;
        this.draw();
    }

    private function draw():void {
    }

    private function onAddedToStage(param1:Event):void {
        addEventListener("enterFrame", this.onEnterFrame);
        this.draw();
    }

    private function onRemovedFromStage(param1:Event):void {
        removeEventListener("enterFrame", this.onEnterFrame);
    }

    private function onEnterFrame(param1:Event):void {
        var _loc15_:int = 0;
        var _loc23_:* = undefined;
        var _loc9_:int = 0;
        var _loc25_:* = undefined;
        var _loc13_:int = 0;
        var _loc29_:* = undefined;
        var _loc7_:int = 0;
        var _loc27_:* = undefined;
        var _loc4_:int = 0;
        var _loc5_:* = undefined;
        var _loc2_:* = undefined;
        var _loc21_:* = undefined;
        var _loc28_:int = 0;
        var _loc20_:* = undefined;
        var _loc26_:int = 0;
        var _loc14_:* = undefined;
        var _loc17_:int = 0;
        var _loc11_:* = null;
        var _loc22_:Boolean = false;
        var _loc24_:* = null;
        var _loc8_:int = 0;
        var _loc12_:* = null;
        var _loc19_:* = null;
        var _loc10_:* = null;
        var _loc6_:Boolean = false;
        var _loc16_:* = null;
        var _loc18_:Number = NaN;
        var _loc3_:Number = Math.abs(Math.sin(TimeUtil.getTrueTime() / 300));
        this.boxesBack_.filters = [new BlurFilter(5 + _loc3_ * 5, 5 + _loc3_ * 5)];
        this.boxes_.graphics.clear();
        this.boxesBack_.graphics.clear();
        _loc17_ = 0;
        while (_loc17_ < this.steps_.length) {
            _loc11_ = this.steps_[_loc17_];
            _loc22_ = true;
            _loc4_ = 0;
            _loc5_ = _loc11_.reqs_;
            _loc15_ = 0;
            _loc23_ = _loc11_.reqs_;
            for each(_loc24_ in _loc11_.reqs_) {
                _loc10_ = this.gs_.map.player_;
                _loc2_ = _loc24_.type_;
                if ("Near" !== _loc2_) {
                    trace("ERROR: unrecognized req: " + _loc24_.type_);
                } else {
                    _loc6_ = false;
                    _loc2_ = 0;
                    _loc21_ = this.gs_.map.goDict_;
                    _loc9_ = 0;
                    _loc25_ = this.gs_.map.goDict_;
                    for each(_loc16_ in this.gs_.map.goDict_) {
                        if (!(_loc16_.objectType_ != _loc24_.objectType_ || _loc24_.objectName_ != "" && _loc16_.name_ != _loc24_.objectName_)) {
                            if ((_loc18_ = PointUtil.distanceXY(_loc16_.x_, _loc16_.y_, _loc10_.x_, _loc10_.y_)) <= _loc24_.radius_) {
                                _loc6_ = true;
                                break;
                            }
                        }
                    }
                    if (!_loc6_) {
                        _loc22_ = false;
                    }
                }
            }
            if (!_loc22_) {
                _loc11_.satisfiedSince_ = 0;
            } else {
                if (_loc11_.satisfiedSince_ == 0) {
                    _loc11_.satisfiedSince_ = TimeUtil.getTrueTime();
                }
                _loc8_ = TimeUtil.getTrueTime() - _loc11_.satisfiedSince_;
                _loc28_ = 0;
                _loc20_ = _loc11_.uiDrawBoxes_;
                _loc13_ = 0;
                _loc29_ = _loc11_.uiDrawBoxes_;
                for each(_loc12_ in _loc11_.uiDrawBoxes_) {
                    _loc12_.draw(5 * _loc3_, this.boxes_.graphics, _loc8_);
                    _loc12_.draw(6 * _loc3_, this.boxesBack_.graphics, _loc8_);
                }
                _loc26_ = 0;
                _loc14_ = _loc11_.uiDrawArrows_;
                _loc7_ = 0;
                _loc27_ = _loc11_.uiDrawArrows_;
                for each(_loc19_ in _loc11_.uiDrawArrows_) {
                    _loc19_.draw(5 * _loc3_, this.boxes_.graphics, _loc8_);
                    _loc19_.draw(6 * _loc3_, this.boxesBack_.graphics, _loc8_);
                }
            }
            _loc17_++;
        }
    }
}
}
