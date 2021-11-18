package com.company.assembleegameclient.screens {
import com.company.assembleegameclient.objects.ObjectLibrary;
import com.company.rotmg.graphics.ScreenGraphic;

import flash.display.Sprite;
import flash.events.Event;
import flash.events.MouseEvent;

import kabam.rotmg.core.model.PlayerModel;
import kabam.rotmg.game.view.CreditDisplay;
import kabam.rotmg.ui.view.components.ScreenBase;

import org.osflash.signals.Signal;

public class NewCharacterScreen extends Sprite {


    public var tooltip:Signal;

    public var close:Signal;

    public var selected:Signal;

    private var backButton_:TitleMenuOption;

    private var creditDisplay_:CreditDisplay;

    private var boxes_:Object;

    private var isInitialized:Boolean = false;

    public function NewCharacterScreen() {
        boxes_ = {};
        super();
        this.tooltip = new Signal(Sprite);
        this.selected = new Signal(int);
        this.close = new Signal();
        addChild(new ScreenBase());
        addChild(new AccountScreen());
        addChild(new ScreenGraphic());
    }

    public function initialize(param1:PlayerModel):void {
        var _loc2_:int = 0;
        var _loc5_:XML = null;
        var _loc3_:int = 0;
        var _loc4_:String = null;
        var _loc6_:Boolean = false;
        var _loc7_:CharacterBox = null;
        if (this.isInitialized) {
            return;
        }
        this.isInitialized = true;
        this.backButton_ = new TitleMenuOption("Screens.back", 36, false);
        this.backButton_.addEventListener("click", this.onBackClick);
        this.backButton_.setVerticalAlign("middle");
        addChild(this.backButton_);
        this.creditDisplay_ = new CreditDisplay();
        this.creditDisplay_.draw(param1.getCredits(), param1.getFame(), param1.getForgefire());
        addChild(this.creditDisplay_);
        _loc2_ = 0;
        while (_loc2_ < ObjectLibrary.playerChars_.length) {
            _loc3_ = (_loc5_ = ObjectLibrary.playerChars_[_loc2_]).@type;
            _loc4_ = _loc5_.@id;
            if (!param1.isClassAvailability(_loc4_, "unavailable")) {
                _loc6_ = param1.isClassAvailability(_loc4_, "unrestricted");
                (_loc7_ = new CharacterBox(_loc5_, param1.getCharStats()[_loc3_], param1, _loc6_)).x = 158 + 115 * (int(_loc2_ % 4)) + 70 - _loc7_.width / 2;
                _loc7_.y = 52 + 115 * (int(_loc2_ / 4));
                this.boxes_[_loc3_] = _loc7_;
                _loc7_.addEventListener("rollOver", this.onCharBoxOver);
                _loc7_.addEventListener("rollOut", this.onCharBoxOut);
                _loc7_.characterSelectClicked_.add(this.onCharBoxClick);
                addChild(_loc7_);
            }
            _loc2_++;
        }
        this.backButton_.x = stage.stageWidth / 2 - this.backButton_.width / 2;
        this.backButton_.y = 550;
        this.creditDisplay_.x = stage.stageWidth;
        this.creditDisplay_.y = 20;
    }

    public function updateCreditDisplay(param1:int, param2:int, param3:int):void {
        this.creditDisplay_.draw(param1, param2, param3);
    }

    public function update(param1:PlayerModel):void {
        var _loc6_:* = null;
        var _loc7_:int = 0;
        var _loc3_:* = null;
        var _loc4_:Boolean = false;
        var _loc2_:* = null;
        var _loc5_:int = 0;
        while (_loc5_ < ObjectLibrary.playerChars_.length) {
            _loc7_ = (_loc6_ = ObjectLibrary.playerChars_[_loc5_]).@type;
            _loc3_ = String(_loc6_.@id);
            if (!param1.isClassAvailability(_loc3_, "unavailable")) {
                _loc4_ = param1.isClassAvailability(_loc3_, "unrestricted");
                _loc2_ = this.boxes_[_loc7_];
                if (_loc2_) {
                    if (_loc4_ || param1.isLevelRequirementsMet(_loc7_)) {
                        _loc2_.unlock();
                    }
                }
            }
            _loc5_++;
        }
    }

    private function onBackClick(param1:Event):void {
        this.close.dispatch();
    }

    private function onCharBoxOver(param1:MouseEvent):void {
        var _loc2_:CharacterBox = param1.currentTarget as CharacterBox;
        _loc2_.setOver(true);
        this.tooltip.dispatch(_loc2_.getTooltip());
    }

    private function onCharBoxOut(param1:MouseEvent):void {
        var _loc2_:CharacterBox = param1.currentTarget as CharacterBox;
        _loc2_.setOver(false);
        this.tooltip.dispatch(null);
    }

    private function onCharBoxClick(param1:MouseEvent):void {
        this.tooltip.dispatch(null);
        var _loc2_:CharacterBox = param1.currentTarget.parent as CharacterBox;
        if (!_loc2_.available_) {
            return;
        }
        var _loc3_:int = _loc2_.objectType();
        var _loc4_:String = ObjectLibrary.typeToDisplayId_[_loc3_];
        this.selected.dispatch(_loc3_);
    }
}
}
