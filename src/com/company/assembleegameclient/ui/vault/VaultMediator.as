package com.company.assembleegameclient.ui.vault {
import io.decagames.rotmg.ui.popups.signals.ClosePopupSignal;

import kabam.rotmg.ui.model.HUDModel;

import robotlegs.bender.bundles.mvcs.Mediator;

public class VaultMediator extends Mediator {


    [Inject]
    public var view:VaultView;

    [Inject]
    public var closePopupSignal:ClosePopupSignal;

    [Inject]
    public var hudModel:HUDModel;

    [Inject]
    public var vaultSlotUpdateSignal:VaultSlotUpdateSignal;

    public function VaultMediator() {
        super();
    }

    override public function initialize():void {
        this.view.init();
        this.vaultSlotUpdateSignal.add(this.updateSlot);
        this.redraw(this.hudModel.vaultContents, this.hudModel.giftContents, this.hudModel.potContents);
    }

    private function redraw(param1:Vector.<int>, param2:Vector.<int>, param3:Vector.<int>):void {
        switch (this.view.header.titleLabel.text) {
            case "Vault":
                this.view.redraw(param1);
                break;
            case "Gifts":
                this.view.redraw(param2);
                break;
            case "Potions":
                this.view.redraw(param3);
        }
    }

    private function updateSlot(param1:int, param2:int):void {
        this.view.updateSlot(param1, param2);
    }
}
}
