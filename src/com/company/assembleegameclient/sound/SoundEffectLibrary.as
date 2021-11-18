package com.company.assembleegameclient.sound {
import com.company.assembleegameclient.parameters.Parameters;

import flash.events.Event;
import flash.events.IOErrorEvent;
import flash.media.Sound;
import flash.media.SoundChannel;
import flash.media.SoundTransform;
import flash.net.URLRequest;
import flash.utils.Dictionary;

public class SoundEffectLibrary {

    private static const URL_PATTERN:String = "{URLBASE}/sfx/{NAME}.mp3";

    public static var nameMap_:Dictionary = new Dictionary();

    private static var urlBase:String;

    private static var activeSfxList_:Dictionary = new Dictionary(true);


    public function SoundEffectLibrary() {
        super();
    }

    public static function load(param1:String):Sound {
        var _loc2_:* = nameMap_[param1] || makeSound(param1);
        nameMap_[param1] = _loc2_;
        return _loc2_;
    }

    public static function makeSound(param1:String):Sound {
        var _loc2_:Sound = new Sound();
        _loc2_.addEventListener("ioError", onIOError);
        _loc2_.load(makeSoundRequest(param1));
        return _loc2_;
    }

    public static function play(param1:String, param2:Number = 1, param3:Boolean = true):void {
        if (!Parameters.data.playSFX && param3 || !param3 && !Parameters.data.playPewPew) {
            return;
        }
        var _loc7_:* = null;
        var _loc5_:* = null;
        var _loc6_:Sound = load(param1);
        var _loc4_:Number = Parameters.data.SFXVolume * param2;
        try {
            _loc7_ = new SoundTransform(_loc4_);
            (_loc5_ = _loc6_.play(0, 0, _loc7_)).addEventListener("soundComplete", onSoundComplete, false, 0, true);
            activeSfxList_[_loc5_] = _loc4_;
        } catch (error:Error) {
        }
    }

    public static function updateVolume(param1:Number):void {
        var _loc4_:* = null;
        var _loc6_:* = null;
        var _loc5_:* = activeSfxList_;
        var _loc3_:int = 0;
        var _loc2_:* = activeSfxList_;
        for each(_loc4_ in activeSfxList_) {
            activeSfxList_[_loc4_] = param1;
            (_loc6_ = _loc4_.soundTransform).volume = !!Parameters.data.playSFX ? activeSfxList_[_loc4_] : 0;
            _loc4_.soundTransform = _loc6_;
        }
    }

    public static function updateTransform():void {
        var _loc4_:* = null;
        var _loc5_:* = null;
        var _loc3_:* = activeSfxList_;
        var _loc1_:int = 0;
        var _loc2_:* = activeSfxList_;
        for each(_loc4_ in activeSfxList_) {
            (_loc5_ = _loc4_.soundTransform).volume = !!Parameters.data.playSFX ? activeSfxList_[_loc4_] : 0;
            _loc4_.soundTransform = _loc5_;
        }
    }

    private static function getUrlBase():String {
        return "https://dangergun.github.io";
    }

    private static function makeSoundRequest(param1:String):URLRequest {
        urlBase = urlBase || getUrlBase();
        var _loc2_:String = "{URLBASE}/sfx/{NAME}.mp3".replace("{URLBASE}", urlBase).replace("{NAME}", param1);
        return new URLRequest(_loc2_);
    }

    public static function onIOError(param1:IOErrorEvent):void {
    }

    private static function onSoundComplete(param1:Event):void {
        var _loc2_:SoundChannel = param1.target as SoundChannel;
    }
}
}
