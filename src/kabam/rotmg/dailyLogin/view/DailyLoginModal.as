package kabam.rotmg.dailyLogin.view {
import com.company.assembleegameclient.ui.DeprecatedTextButtonStatic;
import com.company.assembleegameclient.util.TextureRedrawer;
import com.company.util.AssetLibrary;

import flash.display.Bitmap;
import flash.display.BitmapData;
import flash.display.DisplayObject;
import flash.display.Sprite;
import flash.filters.DropShadowFilter;
import flash.geom.Rectangle;

import kabam.rotmg.dailyLogin.config.CalendarSettings;
import kabam.rotmg.dailyLogin.model.DailyLoginModel;
import kabam.rotmg.mysterybox.components.MysteryBoxSelectModal;
import kabam.rotmg.pets.view.components.DialogCloseButton;
import kabam.rotmg.pets.view.components.PopupWindowBackground;
import kabam.rotmg.text.view.TextFieldDisplayConcrete;
import kabam.rotmg.text.view.stringBuilder.LineBuilder;
import kabam.rotmg.text.view.stringBuilder.StaticStringBuilder;

public class DailyLoginModal extends Sprite {


    public var closeButton:DialogCloseButton;

    public var claimButton:DeprecatedTextButtonStatic;

    private var content:Sprite;

    private var calendarView:CalendarView;

    private var titleTxt:TextFieldDisplayConcrete;

    private var serverTimeTxt:TextFieldDisplayConcrete;

    private var modalRectangle:Rectangle;

    private var daysLeft:int = 300;

    private var tabs:CalendarTabsView;

    public function DailyLoginModal() {
        closeButton = new DialogCloseButton();
        calendarView = new CalendarView();
        super();
    }

    public function init(param1:DailyLoginModel):void {
        this.daysLeft = param1.daysLeftToCalendarEnd;
        this.modalRectangle = CalendarSettings.getCalendarModalRectangle(param1.overallMaxDays, this.daysLeft < 3);
        this.content = new Sprite();
        addChild(this.content);
        this.createModalBox();
        this.tabs = new CalendarTabsView();
        addChild(this.tabs);
        this.tabs.y = 70;
        if (this.daysLeft < 3) {
            this.tabs.y += 20;
        }
        this.centerModal();
    }

    public function showLegend(param1:Boolean):void {
        var _loc5_:* = null;
        var _loc4_:* = null;
        var _loc2_:* = null;
        (_loc5_ = new Sprite()).y = this.modalRectangle.height - 55;
        var _loc6_:TextFieldDisplayConcrete;
        (_loc6_ = new TextFieldDisplayConcrete().setSize(16).setColor(16777215).setTextWidth(this.modalRectangle.width).setHorizontalAlign("left")).setStringBuilder(new StaticStringBuilder(!!param1 ? "- Reward ready to claim. Click on day to claim reward." : "- Reward ready to claim."));
        var _loc7_:TextFieldDisplayConcrete;
        (_loc7_ = new TextFieldDisplayConcrete().setSize(16).setColor(16777215).setTextWidth(this.modalRectangle.width).setHorizontalAlign("left")).setStringBuilder(new StaticStringBuilder("- Item claimed already."));
        _loc6_.x = 20;
        _loc6_.y = 0;
        _loc7_.x = 20;
        _loc7_.y = 20;
        var _loc3_:BitmapData = AssetLibrary.getImageFromSet("lofiInterface", 52);
        _loc3_.colorTransform(new Rectangle(0, 0, _loc3_.width, _loc3_.height), CalendarSettings.GREEN_COLOR_TRANSFORM);
        _loc3_ = TextureRedrawer.redraw(_loc3_, 40, true, 0);
        (_loc4_ = new Bitmap(_loc3_)).x = -Math.round(_loc4_.width / 2) + 10;
        _loc4_.y = -Math.round(_loc4_.height / 2) + 9;
        _loc5_.addChild(_loc4_);
        _loc3_ = AssetLibrary.getImageFromSet("lofiInterfaceBig", 11);
        _loc3_ = TextureRedrawer.redraw(_loc3_, 20, true, 0);
        _loc2_ = new Bitmap(_loc3_);
        _loc2_.x = -Math.round(_loc2_.width / 2) + 10;
        _loc2_.y = -Math.round(_loc2_.height / 2) + 30;
        _loc5_.addChild(_loc2_);
        _loc5_.addChild(_loc6_);
        _loc5_.addChild(_loc7_);
        if (!param1) {
            this.addClaimButton();
            _loc5_.x = 20 + this.claimButton.width + 10;
        } else {
            _loc5_.x = 20;
        }
        addChild(_loc5_);
    }

    public function addCloseButton():void {
        this.closeButton.y = 4;
        this.closeButton.x = this.modalRectangle.width - this.closeButton.width - 5;
        addChild(this.closeButton);
    }

    public function addTitle(param1:String):void {
        this.titleTxt = this.getText(param1, 0, 6, true).setSize(18);
        this.titleTxt.setColor(16768512);
        addChild(this.titleTxt);
    }

    public function showServerTime(param1:String, param2:String):void {
        var _loc3_:* = null;
        this.serverTimeTxt = new TextFieldDisplayConcrete().setSize(14).setColor(16777215).setTextWidth(this.modalRectangle.width);
        this.serverTimeTxt.setStringBuilder(new StaticStringBuilder("Server time: " + param1 + ", ends on: " + param2));
        this.serverTimeTxt.x = 20;
        if (this.daysLeft < 3) {
            _loc3_ = new TextFieldDisplayConcrete().setSize(14).setColor(16711680).setTextWidth(this.modalRectangle.width);
            _loc3_.setStringBuilder(new StaticStringBuilder("Calendar will soon end, remember to claim before it ends."));
            _loc3_.x = 20;
            _loc3_.y = 40;
            this.serverTimeTxt.y = 60;
            this.calendarView.y = 90;
            addChild(_loc3_);
        } else {
            this.calendarView.y = 70;
            this.serverTimeTxt.y = 40;
        }
        addChild(this.serverTimeTxt);
    }

    public function getText(param1:String, param2:int, param3:int, param4:Boolean = false):TextFieldDisplayConcrete {
        var _loc5_:TextFieldDisplayConcrete;
        (_loc5_ = new TextFieldDisplayConcrete().setSize(16).setColor(16777215).setTextWidth(this.modalRectangle.width)).setBold(true);
        if (param4) {
            _loc5_.setStringBuilder(new StaticStringBuilder(param1));
        } else {
            _loc5_.setStringBuilder(new LineBuilder().setParams(param1));
        }
        _loc5_.setWordWrap(true);
        _loc5_.setMultiLine(true);
        _loc5_.setAutoSize("center");
        _loc5_.setHorizontalAlign("center");
        _loc5_.filters = [new DropShadowFilter(0, 0, 0)];
        _loc5_.x = param2;
        _loc5_.y = param3;
        return _loc5_;
    }

    private function addClaimButton():void {
        this.claimButton = new DeprecatedTextButtonStatic(16, "Go & Claim");
        this.claimButton.textChanged.addOnce(this.alignClaimButton);
        addChild(this.claimButton);
    }

    private function alignClaimButton():void {
        this.claimButton.x = 20;
        this.claimButton.y = this.modalRectangle.height - this.claimButton.height - 20;
        if (this.daysLeft < 3) {
        }
    }

    private function createModalBox():void {
        var _loc1_:DisplayObject = new MysteryBoxSelectModal.backgroundImageEmbed();
        _loc1_.width = this.modalRectangle.width - 1;
        _loc1_.height = this.modalRectangle.height - 27;
        _loc1_.y = 27;
        _loc1_.alpha = 0.95;
        this.content.addChild(_loc1_);
        this.content.addChild(this.makeModalBackground(this.modalRectangle.width, this.modalRectangle.height));
    }

    private function makeModalBackground(param1:int, param2:int):PopupWindowBackground {
        var _loc3_:PopupWindowBackground = new PopupWindowBackground();
        _loc3_.draw(param1, param2, 1);
        return _loc3_;
    }

    private function centerModal():void {
        this.x = Main.STAGE.stageWidth / 2 - this.width / 2;
        this.y = Main.STAGE.stageHeight / 2 - this.height / 2;
        this.tabs.x = 20;
    }
}
}
