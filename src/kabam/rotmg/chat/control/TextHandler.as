package kabam.rotmg.chat.control {
import com.company.assembleegameclient.objects.GameObject;
import com.company.assembleegameclient.objects.ObjectLibrary;
import com.company.assembleegameclient.objects.ObjectProperties;
import com.company.assembleegameclient.objects.Player;
import com.company.assembleegameclient.objects.TextureDataConcrete;
import com.company.assembleegameclient.parameters.Parameters;
import com.company.assembleegameclient.util.TimeUtil;

import flash.utils.Dictionary;

import io.decagames.rotmg.seasonalEvent.data.SeasonalEventModel;
import io.decagames.rotmg.social.model.SocialModel;

import kabam.rotmg.account.core.Account;
import kabam.rotmg.account.core.view.ConfirmEmailModal;
import kabam.rotmg.application.api.ApplicationSetup;
import kabam.rotmg.chat.model.ChatMessage;
import kabam.rotmg.chat.model.TellModel;
import kabam.rotmg.chat.view.ChatListItemFactory;
import kabam.rotmg.core.StaticInjectorContext;
import kabam.rotmg.dialogs.control.OpenDialogSignal;
import kabam.rotmg.game.model.AddSpeechBalloonVO;
import kabam.rotmg.game.model.GameModel;
import kabam.rotmg.game.signals.AddSpeechBalloonSignal;
import kabam.rotmg.game.signals.AddTextLineSignal;
import kabam.rotmg.language.model.StringMap;
import kabam.rotmg.messaging.impl.incoming.Text;
import kabam.rotmg.news.view.NewsTicker;
import kabam.rotmg.servers.api.ServerModel;
import kabam.rotmg.text.view.stringBuilder.LineBuilder;
import kabam.rotmg.ui.model.HUDModel;
import kabam.rotmg.ui.signals.RealmServerNameSignal;

public class TextHandler {


    private const dammahTexts:Vector.<String> = new <String>["No more! A steep price is to be paid for this brazen insolence in the face of my own grandeur!", "Greetings, dogged peons! I am Dammah, and I shall be your unmaker!", "Your uprising ends here. Lay down your feeble weapons and accept death.", "Do NOT interrupt me, impatient ones!", "I SAID DO NOT INTERRUPT ME! For this I shall hasten your end!"];

    private const NORMAL_SPEECH_COLORS:TextColors = new TextColors(14802908, 16777215, 5526612);

    private const ENEMY_SPEECH_COLORS:TextColors = new TextColors(5644060, 16549442, 13484223);

    private const TELL_SPEECH_COLORS:TextColors = new TextColors(2493110, 61695, 13880567);

    private const GUILD_SPEECH_COLORS:TextColors = new TextColors(4098560, 10944349, 13891532);

    [Inject]
    public var account:Account;

    [Inject]
    public var model:GameModel;

    [Inject]
    public var addTextLine:AddTextLineSignal;

    [Inject]
    public var addSpeechBalloon:AddSpeechBalloonSignal;

    [Inject]
    public var stringMap:StringMap;

    [Inject]
    public var tellModel:TellModel;

    [Inject]
    public var spamFilter:SpamFilter;

    [Inject]
    public var openDialogSignal:OpenDialogSignal;

    [Inject]
    public var hudModel:HUDModel;

    [Inject]
    public var socialModel:SocialModel;

    [Inject]
    public var setup:ApplicationSetup;

    [Inject]
    public var realmServerNameSignal:RealmServerNameSignal;

    [Inject]
    public var seasonalEventModel:SeasonalEventModel;

    private var similar:Dictionary;

    public function TextHandler() {
        var _loc1_:int = 0;
        var _loc3_:int = 0;
        var _loc4_:int = 0;
        var _loc5_:int = 0;
        var _loc2_:int = 0;
        super();
        if (similar == null) {
            _loc1_ = "w".charCodeAt(0);
            _loc3_ = "r".charCodeAt(0);
            _loc4_ = "g".charCodeAt(0);
            _loc5_ = "t".charCodeAt(0);
            _loc2_ = "o".charCodeAt(0);
            similar = new Dictionary(true);
            similar["Ŕ"] = _loc3_;
            similar["ŕ"] = _loc3_;
            similar["Ŗ"] = _loc3_;
            similar["ŗ"] = _loc3_;
            similar["Ř"] = _loc3_;
            similar["ř"] = _loc3_;
            similar["Ŵ"] = _loc1_;
            similar["ŵ"] = _loc1_;
            similar["Ţ"] = _loc5_;
            similar["ţ"] = _loc5_;
            similar["Ť"] = _loc5_;
            similar["ť"] = _loc5_;
            similar["Ŧ"] = _loc5_;
            similar["ŧ"] = _loc5_;
            similar["Ț"] = _loc5_;
            similar["ț"] = _loc5_;
            similar["†"] = _loc5_;
            similar["‡"] = _loc5_;
            similar["Ĝ"] = _loc4_;
            similar["ĝ"] = _loc4_;
            similar["Ğ"] = _loc4_;
            similar["ğ"] = _loc4_;
            similar["Ġ"] = _loc4_;
            similar["ġ"] = _loc4_;
            similar["Ģ"] = _loc4_;
            similar["ģ"] = _loc4_;
        }
    }

    public function execute(param1:Text):void {
        var _loc2_:* = null;
        var _loc10_:* = null;
        var _loc19_:int = 0;
        var _loc17_:* = undefined;
        var _loc16_:int = 0;
        var _loc15_:* = undefined;
        var _loc18_:Player;
        if (_loc18_ = this.hudModel.gameSprite.map.player_) {
            _loc2_ = _loc18_.name_.toLowerCase();
            _loc10_ = _loc18_.guildName_.toLowerCase();
            if (param1.text_.toLowerCase().indexOf(_loc2_) != -1 && Parameters.data.customName != "") {
                param1.text_ = param1.text_.replace(new RegExp(_loc2_, "gi"), Parameters.data.customName);
            }
            if (param1.text_.toLowerCase().indexOf(_loc10_) != -1 && Parameters.data.customGuildName != "") {
                param1.text_ = param1.text_.replace(new RegExp(_loc10_, "gi"), Parameters.data.customGuildName);
            }
            if (param1.cleanText_.toLowerCase().indexOf(_loc2_) != -1 && Parameters.data.customName != "") {
                param1.cleanText_ = param1.cleanText_.replace(new RegExp(_loc2_, "gi"), Parameters.data.customName);
            }
            if (param1.cleanText_.toLowerCase().indexOf(_loc10_) != -1 && Parameters.data.customGuildName != "") {
                param1.cleanText_ = param1.cleanText_.replace(new RegExp(_loc10_, "gi"), Parameters.data.customGuildName);
            }
        }
        var _loc9_:int = 0;
        var _loc6_:int = 0;
        var _loc3_:* = null;
        var _loc12_:* = null;
        var _loc5_:* = null;
        var _loc14_:* = null;
        var _loc11_:* = null;
        var _loc13_:* = null;
        if (Parameters.lowCPUMode && param1.recipient_.length == 0) {
            if (Parameters.data.hideLowCPUModeChat && param1.numStars_ > -1) {
                return;
            }
        }
        var _loc7_:* = param1.numStars_ == -1;
        var _loc4_:Boolean = param1.name_ != this.model.player.name_ && !_loc7_ && !this.isSpecialRecipientChat(param1.recipient_);
        if (param1.numStars_ < Parameters.data.chatStarRequirement && _loc4_) {
            return;
        }
        if (param1.recipient_ != "" && Parameters.data.chatFriend && !this.socialModel.isMyFriend(param1.recipient_)) {
            return;
        }
        if (!Parameters.data.chatAll && _loc4_) {
            if (!(param1.recipient_ == "*Guild*" && Parameters.data.chatGuild)) {
                if (!(param1.numStars_ < Parameters.data.chatStarRequirement && param1.recipient_ != "" && Parameters.data.chatWhisper)) {
                    if (!(param1.recipient_ != "" && Parameters.data.chatWhisper)) {
                        return;
                    }
                }
            }
        }
        if (this.useCleanString(param1)) {
            _loc3_ = param1.cleanText_;
            param1.cleanText_ = this.replaceIfSlashServerCommand(param1.cleanText_);
        } else {
            _loc3_ = param1.text_;
            param1.text_ = this.replaceIfSlashServerCommand(param1.text_);
        }
        if (_loc7_ && this.isToBeLocalized(_loc3_)) {
            _loc3_ = this.getLocalizedString(_loc3_);
            param1.text_ = param1.cleanText_ = _loc3_;
        }
        if (!_loc7_) {
            _loc14_ = getCustomMultiColors(param1.text_.toLowerCase());
            _loc19_ = 0;
            _loc17_ = Parameters.filtered;
            for each(var _loc8_ in Parameters.filtered) {
                if (_loc14_.indexOf(_loc8_) != -1) {
                    return;
                }
            }
            _loc16_ = 0;
            _loc15_ = Parameters.appendage;
            for each(_loc8_ in Parameters.appendage) {
                if (_loc14_.indexOf(_loc8_) != -1) {
                    return;
                }
            }
        } else if (param1.text_.indexOf("Current number of") != -1) {
            _loc11_ = "Enemies: " + param1.text_.substring(40, param1.text_.length - 1);
            this.hudModel.gameSprite.updateEnemyCounter(_loc11_);
            return;
        }
        if (param1.name_ == "Chancellor Dammah" && Parameters.data.ignoreDammah) {
            (ObjectLibrary.propsLibrary_[9635] as ObjectProperties).ignored = dammahTexts.indexOf(param1.text_) != -1;
        }
        if (param1.recipient_) {
            if (param1.recipient_ != this.model.player.name_ && !this.isSpecialRecipientChat(param1.recipient_)) {
                this.tellModel.push(param1.recipient_);
                this.tellModel.resetRecipients();
            } else if (param1.recipient_ == this.model.player.name_) {
                this.tellModel.push(param1.name_);
                this.tellModel.resetRecipients();
            }
        }
        if (_loc7_ && TextureDataConcrete.remoteTexturesUsed) {
            TextureDataConcrete.remoteTexturesUsed = false;
            if (this.setup.isServerLocal()) {
                _loc12_ = param1.name_;
                _loc5_ = param1.text_;
                param1.name_ = "";
                param1.text_ = "Remote Textures used in this build";
                this.addTextAsTextLine(param1);
                param1.name_ = _loc12_;
                param1.text_ = _loc5_;
            }
        }
        if (_loc7_) {
            if (param1.name_ == "" && param1.text_.indexOf("NexusPortal.") != -1) {
                this.dispatchServerName(param1.text_);
            }
            _loc9_ = -1;
            if (param1.text_ == "Please verify your email before chat" && this.hudModel != null && this.hudModel.gameSprite.map.name_ == "Nexus" && this.openDialogSignal != null) {
                this.openDialogSignal.dispatch(new ConfirmEmailModal());
            } else if (param1.name_ == "@ANNOUNCEMENT") {
                if (this.hudModel && this.hudModel.gameSprite && this.hudModel.gameSprite.newsTicker) {
                    this.hudModel.gameSprite.newsTicker.activateNewScrollText(param1.text_);
                } else {
                    NewsTicker.setPendingScrollText(param1.text_);
                }
            } else {
                _loc9_ = param1.text_.indexOf("Realm NexusPortal.");
                if (param1.text_.indexOf("Realm NexusPortal.") != -1) {
                    param1.text_ = param1.text_.substring(0, _loc9_) + param1.text_.substring(_loc9_ + "Realm NexusPortal.".length) + ".";
                }
            }
            if (Parameters.data.AutoResponder) {
                if (param1.name_ == "#Thessal the Mermaid Goddess" && param1.text_ == "Is King Alexander alive?") {
                    this.model.player.map_.gs_.gsc_.playerText("He lives and reigns and conquers the world");
                } else if (param1.name_ == "#Ghost of Skuld" && param1.text_.indexOf("\'READY\'") != -1) {
                    this.model.player.map_.gs_.gsc_.playerText("ready");
                } else if (param1.name_ == "#Computer" && param1.text_.indexOf("Password:") != -1) {
                    this.model.player.map_.gs_.gsc_.playerText("Dr Terrible");
                } else if (param1.name_ == "#Master Rat") {
                    if ((_loc13_ = getSplinterReply(param1.text_)) != "") {
                        this.hudModel.gameSprite.gsc_.playerText(_loc13_);
                    }
                }
            }
            if ((_loc6_ = Parameters.timerPhaseTimes[param1.text_]) > 0) {
                Parameters.timerActive = true;
                Parameters.phaseChangeAt = TimeUtil.getTrueTime() + _loc6_;
                Parameters.phaseName = Parameters.timerPhaseNames[param1.text_];
            }
        }
        if (_loc7_ || this.account.isRegistered() && (!Parameters.data.hidePlayerChat || this.isSpecialRecipientChat(param1.name_))) {
            this.addTextAsTextLine(param1);
        }
        if (param1.objectId_ >= 0) {
            this.showSpeechBaloon(param1, _loc3_);
        }
    }

    public function getSplinterReply(param1:String):String {
        var _loc2_:* = param1;
        var _loc3_:* = _loc2_;
        switch (_loc3_) {
            case "What time is it?":
                return "It\'s pizza time!";
            case "Where is the safest place in the world?":
                return "Inside my shell.";
            case "What is fast, quiet and hidden by the night?":
                return "A ninja of course!";
            case "How do you like your pizza?":
                return "Extra cheese, hold the anchovies.";
            case "Who did this to me?":
                return "Dr. Terrible, the mad scientist.";
            default:
                return "";
        }
    }

    public function addTextAsTextLine(param1:Text):void {
        var _loc2_:ChatMessage = new ChatMessage();
        _loc2_.name = param1.name_;
        _loc2_.objectId = param1.objectId_;
        _loc2_.numStars = param1.numStars_;
        _loc2_.recipient = param1.recipient_;
        _loc2_.isWhisper = param1.recipient_ && !this.isSpecialRecipientChat(param1.recipient_);
        _loc2_.isToMe = param1.recipient_ == this.model.player.name_;
        _loc2_.isFromSupporter = param1.isSupporter;
        var _loc3_:String = this.model.player.name_.toLowerCase();
        if (param1.name_.toLowerCase().indexOf(_loc3_) != -1 && Parameters.data.customName != "") {
            _loc2_.name = param1.name_.replace(new RegExp(_loc3_, "gi"), Parameters.data.customName);
        }
        if (param1.recipient_.toLowerCase().indexOf(_loc3_) != -1 && Parameters.data.customName != "") {
            _loc2_.recipient = param1.recipient_.replace(new RegExp(_loc3_, "gi"), Parameters.data.customName);
        }
        this.addMessageText(param1, _loc2_);
        this.addTextLine.dispatch(_loc2_);
    }

    public function addMessageText(param1:Text, param2:ChatMessage):void {
        var _loc3_:* = null;
        var _loc4_:* = param2;
        try {
            if (param1.text_.indexOf("\"key\":") != -1 && param1.text_.charAt(0) != "{") {
                param1.text_ = "{" + param1.text_ + "}";
            }
            _loc3_ = LineBuilder.fromJSON(param1.text_);
        } catch (error:Error) {
        }
        if (_loc3_) {
            _loc4_.text = _loc3_.key;
            _loc4_.tokens = _loc3_.tokens;
        } else {
            _loc4_.text = !!useCleanString(param1) ? param1.cleanText_ : param1.text_;
        }
    }

    private function isSpecialRecipientChat(param1:String):Boolean {
        return param1.length > 0 && (param1.charAt(0) == "#" || param1.charAt(0) == "*");
    }

    private function dispatchServerName(param1:String):void {
        var _loc2_:String = param1.substring(param1.indexOf(".") + 1);
        this.realmServerNameSignal.dispatch(_loc2_);
    }

    private function replaceIfSlashServerCommand(param1:String):String {
        var _loc2_:* = null;
        if (param1.substr(0, 7) == "74026S9") {
            _loc2_ = StaticInjectorContext.getInjector().getInstance(ServerModel);
            if (_loc2_ && _loc2_.getServer()) {
                return param1.replace("74026S9", _loc2_.getServer().name + ", ");
            }
        }
        return param1;
    }

    private function isToBeLocalized(param1:String):Boolean {
        return param1.indexOf("\"key\":") != -1;
    }

    private function getLocalizedString(param1:String):String {
        return LineBuilder.getLocalizedStringFromJSON(param1);
    }

    private function showSpeechBaloon(param1:Text, param2:String):void {
        var _loc7_:* = null;
        var _loc4_:Boolean = false;
        var _loc5_:Boolean = false;
        var _loc3_:* = null;
        var _loc6_:GameObject;
        if (_loc6_ = this.model.getGameObject(param1.objectId_)) {
            _loc7_ = this.getColors(param1, _loc6_);
            _loc4_ = ChatListItemFactory.isTradeMessage(param1.numStars_, param1.objectId_, param2);
            _loc5_ = ChatListItemFactory.isGuildMessage(param1.name_);
            _loc3_ = new AddSpeechBalloonVO(_loc6_, param2, param1.name_, _loc4_, _loc5_, _loc7_.back, 1, _loc7_.outline, 1, _loc7_.text, param1.bubbleTime_, false, true);
            this.addSpeechBalloon.dispatch(_loc3_);
        }
    }

    private function getColors(param1:Text, param2:GameObject):TextColors {
        if (param2.props_.isEnemy_) {
            return this.ENEMY_SPEECH_COLORS;
        }
        if (param1.recipient_ == "*Guild*") {
            return this.GUILD_SPEECH_COLORS;
        }
        if (param1.recipient_ != "") {
            return this.TELL_SPEECH_COLORS;
        }
        return this.NORMAL_SPEECH_COLORS;
    }

    private function useCleanString(param1:Text):Boolean {
        return Parameters.data.filterLanguage && param1.cleanText_.length > 0 && param1.objectId_ != this.model.player.objectId_;
    }

    private function getCustomMultiColors(param1:String):String {
        var _loc6_:int = 0;
        var _loc2_:int = 0;
        var _loc5_:* = null;
        var _loc3_:* = [];
        var _loc4_:int = param1.length;
        _loc2_ = 0;
        while (_loc2_ < _loc4_) {
            if ((_loc5_ = param1.charAt(_loc2_)) in similar) {
                _loc6_ = similar[_loc5_];
            } else {
                _loc6_ = param1.charCodeAt(_loc2_);
            }
            if (_loc6_ >= 48 && _loc6_ <= 57 || _loc6_ >= 97 && _loc6_ <= 122) {
                _loc3_.push(_loc6_);
            }
            _loc2_++;
        }
        return String.fromCharCode.apply(String, _loc3_);
    }
}
}
