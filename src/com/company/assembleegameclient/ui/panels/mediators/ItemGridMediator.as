package com.company.assembleegameclient.ui.panels.mediators {
import com.company.assembleegameclient.map.Map;
import com.company.assembleegameclient.objects.Container;
import com.company.assembleegameclient.objects.GameObject;
import com.company.assembleegameclient.objects.ObjectLibrary;
import com.company.assembleegameclient.objects.OneWayContainer;
import com.company.assembleegameclient.objects.Player;
import com.company.assembleegameclient.parameters.Parameters;
import com.company.assembleegameclient.sound.SoundEffectLibrary;
import com.company.assembleegameclient.ui.panels.itemgrids.ContainerGrid;
import com.company.assembleegameclient.ui.panels.itemgrids.InventoryGrid;
import com.company.assembleegameclient.ui.panels.itemgrids.ItemGrid;
import com.company.assembleegameclient.ui.panels.itemgrids.itemtiles.InteractiveItemTile;
import com.company.assembleegameclient.ui.panels.itemgrids.itemtiles.ItemTile;
import com.company.assembleegameclient.ui.panels.itemgrids.itemtiles.ItemTileEvent;
import com.company.assembleegameclient.ui.tooltip.ToolTip;
import com.company.assembleegameclient.util.DisplayHierarchy;

import flash.utils.getTimer;

import io.decagames.rotmg.pets.data.PetsModel;
import io.decagames.rotmg.ui.popups.modal.ModalPopup;

import kabam.rotmg.chat.model.ChatMessage;
import kabam.rotmg.core.model.MapModel;
import kabam.rotmg.core.model.PlayerModel;
import kabam.rotmg.core.signals.ShowTooltipSignal;
import kabam.rotmg.game.model.PotionInventoryModel;
import kabam.rotmg.game.signals.AddTextLineSignal;
import kabam.rotmg.game.view.components.TabStripView;
import kabam.rotmg.messaging.impl.GameServerConnection;
import kabam.rotmg.ui.model.HUDModel;
import kabam.rotmg.ui.model.TabStripModel;
import kabam.rotmg.ui.view.components.PotionSlotView;

import robotlegs.bender.bundles.mvcs.Mediator;

public class ItemGridMediator extends Mediator {


    [Inject]
    public var view:ItemGrid;

    [Inject]
    public var mapModel:MapModel;

    [Inject]
    public var playerModel:PlayerModel;

    [Inject]
    public var potionInventoryModel:PotionInventoryModel;

    [Inject]
    public var hudModel:HUDModel;

    [Inject]
    public var tabStripModel:TabStripModel;

    [Inject]
    public var showToolTip:ShowTooltipSignal;

    [Inject]
    public var petsModel:PetsModel;

    [Inject]
    public var addTextLine:AddTextLineSignal;

    public function ItemGridMediator() {
        super();
    }

    override public function initialize():void {
        this.view.addEventListener("ITEM_MOVE", this.onTileMove);
        this.view.addEventListener("ITEM_SHIFT_CLICK", this.onShiftClick);
        this.view.addEventListener("ITEM_DOUBLE_CLICK", this.onDoubleClick);
        this.view.addEventListener("ITEM_CTRL_CLICK", this.onCtrlClick);
        this.view.addToolTip.add(this.onAddToolTip);
    }

    override public function destroy():void {
        super.destroy();
    }

    private function onAddToolTip(param1:ToolTip):void {
        this.showToolTip.dispatch(param1);
    }

    private function canSwapItems(param1:InteractiveItemTile, param2:InteractiveItemTile):Boolean {
        if (!param1.canHoldItem(param2.getItemId())) {
            return false;
        }
        if (!param2.canHoldItem(param1.getItemId())) {
            return false;
        }
        if (ItemGrid(param2.parent).owner is OneWayContainer) {
            return false;
        }
        if (param1.blockingItemUpdates || param2.blockingItemUpdates) {
            return false;
        }
        return true;
    }

    private function dropItem(param1:InteractiveItemTile):void {
        var _loc7_:* = null;
        var _loc4_:* = undefined;
        var _loc5_:int = 0;
        var _loc2_:int = 0;
        var _loc6_:Boolean = ObjectLibrary.isSoulbound(param1.itemSprite.itemId);
        var _loc3_:Boolean = ObjectLibrary.isDropTradable(param1.itemSprite.itemId);
        var _loc8_:Container;
        if (!(_loc8_ = this.view.owner as Container) && this.view.owner != this.view.curPlayer) {
            return;
        }
        if (this.view.owner == this.view.curPlayer || _loc8_ && _loc8_.ownerId_ == this.view.curPlayer.accountId_ && !_loc6_) {
            if ((_loc7_ = this.mapModel.currentInteractiveTarget as Container) && !(!_loc7_.canHaveSoulbound_ && !_loc3_ || _loc7_.canHaveSoulbound_ && _loc7_.isLoot_ && _loc3_)) {
                _loc5_ = (_loc4_ = _loc7_.equipment_).length;
                _loc2_ = 0;
                while (_loc2_ < _loc5_) {
                    if (_loc4_[_loc2_] < 0) {
                        break;
                    }
                    _loc2_++;
                }
                if (_loc2_ < _loc5_) {
                    this.dropWithoutDestTile(param1, _loc7_, _loc2_);
                } else {
                    GameServerConnection.instance.invDrop(this.view.owner, param1.tileId, param1.getItemId());
                }
            } else {
                GameServerConnection.instance.invDrop(this.view.owner, param1.tileId, param1.getItemId());
            }
        } else if (_loc8_.canHaveSoulbound_ && _loc8_.isLoot_ && _loc3_) {
            GameServerConnection.instance.invDrop(this.view.owner, param1.tileId, param1.getItemId());
        }
        param1.setItem(-1);
    }

    private function swapItemTiles(param1:ItemTile, param2:ItemTile):Boolean {
        if (!GameServerConnection.instance || !this.view.interactive || !param1 || !param2) {
            return false;
        }
        GameServerConnection.instance.invSwap(this.view.curPlayer, this.view.owner, param1.tileId, param1.itemSprite.itemId, param2.ownerGrid.owner, param2.tileId, param2.itemSprite.itemId);
        var _loc3_:int = param1.getItemId();
        param1.setItem(param2.getItemId());
        param2.setItem(_loc3_);
        param1.updateUseability(this.view.curPlayer);
        param2.updateUseability(this.view.curPlayer);
        return true;
    }

    private function dropWithoutDestTile(param1:ItemTile, param2:Container, param3:int):void {
        if (!GameServerConnection.instance || !this.view.interactive || !param1 || !param2) {
            return;
        }
        GameServerConnection.instance.invSwap(this.view.curPlayer, this.view.owner, param1.tileId, param1.itemSprite.itemId, param2, param3, -1);
        param1.setItem(-1);
    }

    private function equipOrUseContainer(param1:InteractiveItemTile):void {
        var _loc2_:GameObject = param1.ownerGrid.owner;
        var _loc3_:Player = this.view.curPlayer;
        if (this.view.curPlayer.nextAvailableInventorySlot() != -1 || this.view.curPlayer.numberOfAvailableSlots() <= 0) {
            GameServerConnection.instance.invSwap(_loc3_, this.view.owner, param1.tileId, param1.itemSprite.itemId, this.view.curPlayer, this.view.curPlayer.nextAvailableInventorySlot(), -1);
        } else {
            GameServerConnection.instance.useItem_new(_loc2_, param1.tileId);
        }
        param1.setItem(-1);
    }

    private function equipOrUseInventory(param1:InteractiveItemTile):void {
        var _loc2_:GameObject = param1.ownerGrid.owner;
        var _loc3_:Player = this.view.curPlayer;
        var _loc4_:int;
        if (((_loc4_ = ObjectLibrary.getMatchingSlotIndex(param1.getItemId(), _loc3_)) != -1) && this.view.curPlayer.nextAvailableInventorySlot() != -1) {
            GameServerConnection.instance.invSwap(_loc3_, _loc2_, param1.tileId, param1.getItemId(), _loc3_, _loc4_, _loc3_.equipment_[_loc4_]);
        } else {
            GameServerConnection.instance.useItem_new(_loc2_, param1.tileId);
        }
        param1.setItem(-1);
    }

    private function swapTooSoon():Boolean {
        var _local_1:int = getTimer();
        if ((this.view.curPlayer.lastSwap_ + 600) > _local_1) {
            SoundEffectLibrary.play("error");
            return (true);
        }
        this.view.curPlayer.lastSwap_ = _local_1;
        return (false);
    }

    private function onTileMove(param1:ItemTileEvent):void {
        var _loc10_:* = null;
        var _loc7_:Boolean = false;
        var _loc3_:Boolean = false;
        var _loc6_:* = null;
        var _loc9_:* = null;
        var _loc2_:PotionSlotView = null;
        var _loc4_:int = 0;
        var _loc5_:InteractiveItemTile = param1.tile;
        var _loc8_:*;
        if (this.swapTooSoon()) {
            _loc5_.resetItemPosition();
            return;
        }
        if ((_loc8_ = DisplayHierarchy.getParentWithTypeArray(_loc5_.getDropTarget(), TabStripView, InteractiveItemTile, PotionSlotView, Map)) is InteractiveItemTile) {
            if ((_loc6_ = _loc8_ as InteractiveItemTile).tileId > this.view.curPlayer.lockedSlot.length - 1 || this.view.curPlayer.lockedSlot[_loc6_.tileId] == 0) {
                if (this.canSwapItems(_loc5_, _loc6_)) {
                    this.swapItemTiles(_loc5_, _loc6_);
                }
            } else {
                this.addTextLine.dispatch(ChatMessage.make("*Error*", "You cannot put items into this slot right now."));
            }
        } else if (_loc8_ is TabStripView) {
            _loc9_ = _loc8_ as TabStripView;
            if ((_loc4_ = _loc5_.ownerGrid.curPlayer.nextAvailableInventorySlot()) != -1) {
                GameServerConnection.instance.invSwap(this.view.curPlayer, _loc5_.ownerGrid.owner, _loc5_.tileId, _loc5_.itemSprite.itemId, this.view.curPlayer, _loc4_, -1);
                _loc5_.setItem(-1);
                _loc5_.updateUseability(this.view.curPlayer);
            }
        } else if (_loc8_ is PotionSlotView) {
            _loc2_ = _loc8_ as PotionSlotView;
            if (_loc2_) {
                _loc10_ = ObjectLibrary.propsLibrary_[_loc5_.itemSprite.itemId];
                _loc7_ = false;
                switch (int(_loc2_.position)) {
                    case 0:
                        if (this.view.curPlayer.quickSlotItem2 == _loc5_.itemSprite.itemId || this.view.curPlayer.quickSlotItem3 == _loc5_.itemSprite.itemId) {
                            _loc7_ = true;
                        }
                        break;
                    case 1:
                        if (this.view.curPlayer.quickSlotItem1 == _loc5_.itemSprite.itemId || this.view.curPlayer.quickSlotItem3 == _loc5_.itemSprite.itemId) {
                            _loc7_ = true;
                        }
                        break;
                    case 2:
                        if (this.view.curPlayer.quickSlotItem1 == _loc5_.itemSprite.itemId || this.view.curPlayer.quickSlotItem2 == _loc5_.itemSprite.itemId) {
                            _loc7_ = true;
                            break;
                        }
                }
                _loc3_ = _loc2_.objectType != -1 && _loc2_.objectType != _loc5_.itemSprite.itemId;
                if (_loc10_.maxQuickStack == -1 || _loc2_.itemCount >= _loc10_.maxQuickStack || _loc3_ && _loc2_.itemCount > 1 || _loc7_) {
                    _loc5_.resetItemPosition();
                    return;
                }
                GameServerConnection.instance.invSwapRaw(this.view.curPlayer.x_, this.view.curPlayer.y_, _loc5_.ownerGrid.owner.objectId_, _loc5_.tileId, _loc5_.itemSprite.itemId, this.view.curPlayer.objectId_, 1000000 + _loc2_.position, _loc2_.objectType);
                _loc2_.setData(!!_loc3_ ? 1 : Number(_loc2_.itemCount + 1), _loc10_.maxQuickStack, _loc5_.itemSprite.itemId);
                switch (int(_loc2_.position)) {
                    case 0:
                        this.view.curPlayer.quickSlotItem1 = _loc5_.itemSprite.itemId;
                        this.view.curPlayer.quickSlotCount1 = _loc2_.itemCount;
                        break;
                    case 1:
                        this.view.curPlayer.quickSlotItem2 = _loc5_.itemSprite.itemId;
                        this.view.curPlayer.quickSlotCount2 = _loc2_.itemCount;
                        break;
                    case 2:
                        this.view.curPlayer.quickSlotItem3 = _loc5_.itemSprite.itemId;
                        this.view.curPlayer.quickSlotCount3 = _loc2_.itemCount;
                }
                _loc5_.setItem(-1);
                _loc5_.updateUseability(this.view.curPlayer);
            }
        } else if (_loc8_ is Map || this.hudModel.gameSprite.map.mouseX < 600) {
            this.dropItem(_loc5_);
        }
        _loc5_.resetItemPosition();
    }

    private function onShiftClick(param1:ItemTileEvent):void {
        var _loc2_:InteractiveItemTile = param1.tile;
        if (_loc2_.ownerGrid is InventoryGrid || _loc2_.ownerGrid is ContainerGrid) {
            GameServerConnection.instance.useItem_new(_loc2_.ownerGrid.owner, _loc2_.tileId);
            _loc2_.setItem(-1);
        }
    }

    private function onCtrlClick(param1:ItemTileEvent):void {
        var _loc2_:* = null;
        var _loc3_:int = 0;
        if (this.swapTooSoon()) {
            return;
        }
        if (Parameters.data.inventorySwap) {
            _loc2_ = param1.tile;
            if (_loc2_.ownerGrid is InventoryGrid) {
                _loc3_ = _loc2_.ownerGrid.curPlayer.swapInventoryIndex(this.tabStripModel.currentSelection);
                if (_loc3_ != -1) {
                    GameServerConnection.instance.invSwap(this.view.curPlayer, _loc2_.ownerGrid.owner, _loc2_.tileId, _loc2_.itemSprite.itemId, this.view.curPlayer, _loc3_, -1);
                    _loc2_.setItem(-1);
                    _loc2_.updateUseability(this.view.curPlayer);
                }
            }
        }
    }

    private function onDoubleClick(param1:ItemTileEvent):void {
        var _loc2_:InteractiveItemTile = param1.tile;
        if (this.swapTooSoon()) return;

        if (_loc2_.ownerGrid is ContainerGrid || _loc2_.ownerGrid is ModalPopup) {
            this.equipOrUseContainer(_loc2_);
        } else {
            this.equipOrUseInventory(_loc2_);
        }
        this.view.refreshTooltip();
    }
}
}
