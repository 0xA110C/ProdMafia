package com.company.assembleegameclient.screens {
import com.company.assembleegameclient.parameters.Parameters;

import flash.display.Sprite;
import flash.events.MouseEvent;

import kabam.rotmg.servers.api.Server;

public class ServerBoxes extends Sprite {


    private var boxes_:Vector.<ServerBox>;

    private var _isChallenger:Boolean;

    public function ServerBoxes(param1:Vector.<Server>, param2:Boolean = false) {
        var _loc4_:int = 0;
        boxes_ = new Vector.<ServerBox>();
        var _loc10_:* = null;
        var _loc3_:* = null;
        var _loc7_:* = null;
        super();
        this._isChallenger = param2;
        (_loc10_ = new ServerBox(null)).setSelected(true);
        _loc10_.x = 0;
        _loc10_.addEventListener("mouseDown", this.onMouseDown);
        addChild(_loc10_);
        this.boxes_.push(_loc10_);
        var _loc5_:Server = makeLocalhostServer();
        _loc10_ = new ServerBox(_loc5_);
        if (_loc5_.name == Parameters.data.preferredServer) {
            this.setSelected(_loc10_);
        }
        _loc10_.x = 388;
        _loc10_.addEventListener("mouseDown", this.onMouseDown);
        addChild(_loc10_);
        this.boxes_.push(_loc10_);
        _loc4_ = 2;
        _loc7_ = Parameters.data.preferredServer;
        Parameters.paramServerJoinedOnce = false;
        var _loc9_:* = param1;
        var _loc8_:int = 0;
        var _loc6_:* = param1;
        for each(_loc3_ in param1) {
            if (_loc3_.address != "127.0.0.1") {
                _loc10_ = new ServerBox(_loc3_);
                if (_loc3_.name == _loc7_) {
                    this.setSelected(_loc10_);
                }
                _loc10_.x = _loc4_ % 2 * 388;
                _loc10_.y = int(_loc4_ / 2) * 56;
                _loc10_.addEventListener("mouseDown", this.onMouseDown);
                addChild(_loc10_);
                this.boxes_.push(_loc10_);
                _loc4_++;
            }
        }
    }

    public static function makeLocalhostServer():Server {
        return new Server().setName("Proxy").setAddress("127.0.0.1").setPort(2050).setLatLong(Infinity, Infinity).setUsage(0).setIsAdminOnly(false);
    }

    private function setSelected(param1:ServerBox):void {
        var _loc4_:* = null;
        var _loc5_:* = this.boxes_;
        var _loc2_:int = 0;
        var _loc3_:* = this.boxes_;
        for each(_loc4_ in this.boxes_) {
            _loc4_.setSelected(false);
        }
        param1.setSelected(true);
    }

    private function onMouseDown(param1:MouseEvent):void {
        var _loc3_:ServerBox = param1.currentTarget as ServerBox;
        if (_loc3_ == null) {
            return;
        }
        this.setSelected(_loc3_);
        var _loc2_:String = _loc3_.value_;
        Parameters.data.preferredServer = _loc2_;
        Parameters.save();
    }
}
}
