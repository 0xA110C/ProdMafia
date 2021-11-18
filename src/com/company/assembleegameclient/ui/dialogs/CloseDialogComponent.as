package com.company.assembleegameclient.ui.dialogs {
import flash.events.Event;

import org.osflash.signals.Signal;

public class CloseDialogComponent {


    private const closeSignal:Signal = new Signal();

    private var dialog:DialogCloser;

    private var types:Vector.<String>;

    public function CloseDialogComponent() {
        types = new Vector.<String>();
        super();
    }

    public function add(param1:DialogCloser, param2:String):void {
        this.dialog = param1;
        this.types.push(param2);
        param1.addEventListener(param2, this.onButtonType);
    }

    public function getCloseSignal():Signal {
        return this.closeSignal;
    }

    private function onButtonType(param1:Event):void {
        var _loc4_:* = null;
        var _loc5_:* = this.types;
        var _loc2_:int = 0;
        var _loc3_:* = this.types;
        for each(_loc4_ in this.types) {
            this.dialog.removeEventListener(_loc4_, this.onButtonType);
        }
        this.dialog.getCloseSignal().dispatch();
    }
}
}
