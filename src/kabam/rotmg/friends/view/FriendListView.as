package kabam.rotmg.friends.view {
import com.company.assembleegameclient.account.ui.TextInputField;
import com.company.assembleegameclient.ui.DeprecatedTextButton;
import com.company.assembleegameclient.ui.dialogs.DialogCloser;
import com.company.ui.BaseSimpleText;
import com.company.util.GraphicsUtil;

import flash.display.GraphicsPath;
import flash.display.GraphicsSolidFill;
import flash.display.GraphicsStroke;
import flash.display.IGraphicsData;
import flash.display.Sprite;
import flash.events.Event;
import flash.events.FocusEvent;
import flash.events.MouseEvent;

import io.decagames.rotmg.pets.utils.PetsViewAssetFactory;
import io.decagames.rotmg.social.model.FriendVO;

import kabam.rotmg.pets.view.components.DialogCloseButton;
import kabam.rotmg.text.view.TextFieldDisplayConcrete;
import kabam.rotmg.text.view.stringBuilder.LineBuilder;

import org.osflash.signals.Signal;

public class FriendListView extends Sprite implements DialogCloser {

    public static const TEXT_WIDTH:int = 500;

    public static const TEXT_HEIGHT:int = 500;

    public static const LIST_ITEM_WIDTH:int = 490;

    public static const LIST_ITEM_HEIGHT:int = 40;


    private const closeButton:DialogCloseButton = PetsViewAssetFactory.returnCloseButton(500);

    public var closeDialogSignal:Signal;

    public var actionSignal:Signal;

    public var tabSignal:Signal;

    public var _tabView:FriendTabView;

    public var _w:int;

    public var _h:int;

    private var graphicsData_:Vector.<IGraphicsData>;

    private var _friendTotalText:TextFieldDisplayConcrete;

    private var _friendDefaultText:TextFieldDisplayConcrete;

    private var _inviteDefaultText:TextFieldDisplayConcrete;

    private var _addButton:DeprecatedTextButton;

    private var _findButton:DeprecatedTextButton;

    private var _nameInput:TextInputField;

    private var _friendsContainer:FriendListContainer;

    private var _invitationsContainer:FriendListContainer;

    private var _currentServerName:String;

    private var backgroundFill_:GraphicsSolidFill;

    private var outlineFill_:GraphicsSolidFill;

    private var lineStyle_:GraphicsStroke;

    private var path_:GraphicsPath;

    public function FriendListView() {
        closeDialogSignal = new Signal();
        actionSignal = new Signal(String, String);
        tabSignal = new Signal(String);
        backgroundFill_ = new GraphicsSolidFill(3355443, 1);
        outlineFill_ = new GraphicsSolidFill(16777215, 1);
        lineStyle_ = new GraphicsStroke(2, false, "normal", "none", "round", 3, outlineFill_);
        path_ = new GraphicsPath(new Vector.<int>(), new Vector.<Number>());
        this.graphicsData_ = new <IGraphicsData>[lineStyle_, backgroundFill_, path_, GraphicsUtil.END_FILL, GraphicsUtil.END_STROKE];
        super();
    }

    public function init(param1:Vector.<FriendVO>, param2:Vector.<FriendVO>, param3:String):void {
        this._w = 500;
        addEventListener("removedFromStage", this.onRemovedFromStage);
        this._tabView = new FriendTabView(500, 500);
        this._tabView.tabSelected.add(this.onTabClicked);
        addChild(this._tabView);
        this.createFriendTab();
        this.createInvitationsTab();
        addChild(this.closeButton);
        this.drawBackground();
        this._currentServerName = param3;
        this.seedData(param1, param2);
        this._tabView.setSelectedTab(0);
    }

    public function destroy():void {
        while (numChildren > 0) {
            this.removeChildAt(numChildren - 1);
        }
        this._addButton.removeEventListener("click", this.onAddFriendClicked);
        this._addButton = null;
        this._tabView.destroy();
        this._tabView = null;
        this._nameInput.removeEventListener("focusIn", this.onFocusIn);
        this._nameInput = null;
        this._friendsContainer = null;
        this._invitationsContainer = null;
    }

    public function updateFriendTab(param1:Vector.<FriendVO>, param2:String):void {
        var _loc8_:int = 0;
        var _loc6_:* = null;
        var _loc4_:* = null;
        this._friendDefaultText.visible = param1.length <= 0;
        _loc8_ = this._friendsContainer.getTotal() - param1.length;
        while (_loc8_ > 0) {
            this._friendsContainer.removeChildAt(this._friendsContainer.getTotal() - 1);
            _loc8_--;
        }
        _loc8_ = 0;
        while (_loc8_ < this._friendsContainer.getTotal()) {
            if ((_loc6_ = param1.pop()) != null) {
                (_loc4_ = this._friendsContainer.getChildAt(_loc8_) as FListItem).update(_loc6_, param2);
            }
            _loc8_++;
        }
        var _loc7_:* = param1;
        var _loc3_:int = 0;
        var _loc5_:* = param1;
        for each(_loc6_ in param1) {
            (_loc4_ = new FriendListItem(_loc6_, 490, 40, param2)).actionSignal.add(this.onListItemAction);
            _loc4_.x = 2;
            this._friendsContainer.addListItem(_loc4_);
        }
        param1.length = 0;
        param1 = null;
    }

    public function updateInvitationTab(param1:Vector.<FriendVO>):void {
        var _loc7_:int = 0;
        var _loc6_:* = null;
        var _loc3_:* = null;
        this._tabView.showTabBadget(1, param1.length);
        this._inviteDefaultText.visible = param1.length == 0;
        _loc7_ = this._invitationsContainer.getTotal() - param1.length;
        while (_loc7_ > 0) {
            this._invitationsContainer.removeChildAt(this._invitationsContainer.getTotal() - 1);
            _loc7_--;
        }
        _loc7_ = 0;
        while (_loc7_ < this._invitationsContainer.getTotal()) {
            if ((_loc6_ = param1.pop()) != null) {
                _loc3_ = this._invitationsContainer.getChildAt(_loc7_) as FListItem;
                _loc3_.update(_loc6_, "");
            }
            _loc7_++;
        }
        var _loc2_:* = param1;
        var _loc4_:int = 0;
        var _loc5_:* = param1;
        for each(_loc6_ in param1) {
            _loc3_ = new InvitationListItem(_loc6_, 490, 40);
            _loc3_.actionSignal.add(this.onListItemAction);
            this._invitationsContainer.addListItem(_loc3_);
        }
        param1.length = 0;
        param1 = null;
    }

    public function getCloseSignal():Signal {
        return this.closeDialogSignal;
    }

    public function updateInput(param1:String, param2:Object = null):void {
        this._nameInput.setError(param1, param2);
    }

    private function createFriendTab():void {
        var _loc1_:Sprite = new Sprite();
        _loc1_.name = "Friends";
        this._nameInput = new TextInputField("Friend.AddTitle", false);
        this._nameInput.x = 3;
        this._nameInput.y = 0;
        this._nameInput.addEventListener("focusIn", this.onFocusIn);
        _loc1_.addChild(this._nameInput);
        this._addButton = new DeprecatedTextButton(14, "Friend.AddButton", 110);
        this._addButton.y = 30;
        this._addButton.x = 253;
        this._addButton.addEventListener("click", this.onAddFriendClicked);
        _loc1_.addChild(this._addButton);
        this._findButton = new DeprecatedTextButton(14, "Editor.Search", 110);
        this._findButton.y = 30;
        this._findButton.x = 380;
        this._findButton.addEventListener("click", this.onSearchFriendClicked);
        _loc1_.addChild(this._findButton);
        this._friendDefaultText = new TextFieldDisplayConcrete().setSize(18).setColor(16777215).setBold(true).setAutoSize("center");
        this._friendDefaultText.setStringBuilder(new LineBuilder().setParams("Friend.FriendDefaultText"));
        this._friendDefaultText.x = 250;
        this._friendDefaultText.y = 200;
        _loc1_.addChild(this._friendDefaultText);
        this._friendTotalText = new TextFieldDisplayConcrete().setSize(16).setColor(16777215).setBold(true).setAutoSize("center");
        this._friendTotalText.x = 400;
        this._friendTotalText.y = 0;
        _loc1_.addChild(this._friendTotalText);
        this._friendsContainer = new FriendListContainer(500, 390);
        this._friendsContainer.x = 3;
        this._friendsContainer.y = 80;
        _loc1_.addChild(this._friendsContainer);
        var _loc2_:BaseSimpleText = new BaseSimpleText(18, 16777215, false, 100, 26);
        _loc2_.setAlignment("center");
        _loc2_.text = "Friends";
        this._tabView.addTab(_loc2_, _loc1_);
    }

    private function createInvitationsTab():void {
        var _loc1_:* = null;
        _loc1_ = new Sprite();
        _loc1_.name = "Invitations";
        this._invitationsContainer = new FriendListContainer(500, 470);
        this._invitationsContainer.x = 3;
        _loc1_.addChild(this._invitationsContainer);
        this._inviteDefaultText = new TextFieldDisplayConcrete().setSize(18).setColor(16777215).setBold(true).setAutoSize("center");
        this._inviteDefaultText.setStringBuilder(new LineBuilder().setParams("Friend.FriendInvitationDefaultText"));
        this._inviteDefaultText.x = 250;
        this._inviteDefaultText.y = 200;
        _loc1_.addChild(this._inviteDefaultText);
        var _loc2_:BaseSimpleText = new BaseSimpleText(18, 16777215, false, 100, 26);
        _loc2_.text = "Invitations";
        _loc2_.setAlignment("center");
        this._tabView.addTab(_loc2_, _loc1_);
    }

    private function seedData(param1:Vector.<FriendVO>, param2:Vector.<FriendVO>):void {
        this._friendTotalText.setStringBuilder(new LineBuilder().setParams("Friend.TotalFriend", {"total": param1.length}));
        this.updateFriendTab(param1, this._currentServerName);
        this.updateInvitationTab(param2);
    }

    private function onTabClicked(param1:String):void {
        this.tabSignal.dispatch(param1);
    }

    private function onListItemAction(param1:String, param2:String):void {
        this.actionSignal.dispatch(param1, param2);
    }

    private function drawBackground():void {
        this._h = 508;
        x = 400 - this._w / 2;
        y = 300 - this._h / 2;
        graphics.clear();
        GraphicsUtil.clearPath(this.path_);
        GraphicsUtil.drawCutEdgeRect(-6, -6, this._w + 12, this._h + 12, 4, [1, 1, 1, 1], this.path_);
        graphics.drawGraphicsData(this.graphicsData_);
    }

    private function onFocusIn(param1:FocusEvent):void {
        this._nameInput.clearText();
        this._nameInput.clearError();
        this.actionSignal.dispatch("searchFriend", this._nameInput.text());
    }

    private function onAddFriendClicked(param1:MouseEvent):void {
        this.actionSignal.dispatch("/requestFriend", this._nameInput.text());
    }

    private function onSearchFriendClicked(param1:MouseEvent):void {
        this.actionSignal.dispatch("searchFriend", this._nameInput.text());
    }

    private function onRemovedFromStage(param1:Event):void {
        removeEventListener("removedFromStage", this.onRemovedFromStage);
        this.destroy();
    }
}
}
