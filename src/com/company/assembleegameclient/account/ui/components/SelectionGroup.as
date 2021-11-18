package com.company.assembleegameclient.account.ui.components {
public class SelectionGroup {


    private var selectables:Vector.<Selectable>;

    private var selected:Selectable;

    public function SelectionGroup(param1:Vector.<Selectable>) {
        super();
        this.selectables = param1;
    }

    public function setSelected(param1:String):void {
        var _loc4_:* = null;
        var _loc5_:* = this.selectables;
        var _loc2_:int = 0;
        var _loc3_:* = this.selectables;
        for each(_loc4_ in this.selectables) {
            if (_loc4_.getValue() == param1) {
                this.replaceSelected(_loc4_);
                return;
            }
        }
    }

    public function getSelected():Selectable {
        return this.selected;
    }

    private function replaceSelected(param1:Selectable):void {
        if (this.selected != null) {
            this.selected.setSelected(false);
        }
        this.selected = param1;
        this.selected.setSelected(true);
    }
}
}
