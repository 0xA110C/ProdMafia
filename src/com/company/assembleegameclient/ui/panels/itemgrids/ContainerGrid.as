package com.company.assembleegameclient.ui.panels.itemgrids {
import com.company.assembleegameclient.objects.GameObject;
import com.company.assembleegameclient.objects.Player;
import com.company.assembleegameclient.ui.panels.itemgrids.itemtiles.InteractiveItemTile;

public class ContainerGrid extends ItemGrid {


    private const NUM_SLOTS:uint = 8;

    private var tiles:Vector.<InteractiveItemTile>;

    private var ignoreDraw:Boolean;

    public function ContainerGrid(param1:GameObject, param2:Player, param3:Boolean = false, param4:Boolean = false) {
        super(param1, param2, 0, param4);
        this.ignoreDraw = param3;
        if (this.ignoreDraw) {
            return;
        }
        var _loc6_:* = null;
        var _loc5_:int = 0;
        this.tiles = new Vector.<InteractiveItemTile>(8);
        while (_loc5_ < 8) {
            _loc6_ = new InteractiveItemTile(_loc5_ + indexOffset, this, interactive);
            addToGrid(_loc6_, 2, _loc5_);
            this.tiles[_loc5_] = _loc6_;
            _loc5_++;
        }
    }

    override public function setItems(param1:Vector.<int>, param2:int = 0):void {
        var _loc3_:Boolean = false;
        var _loc4_:int = 0;
        var _loc5_:int = 0;
        if (param1) {
            _loc3_ = false;
            _loc4_ = param1.length;
            _loc5_ = 0;
            while (_loc5_ < 8) {
                if (_loc5_ + indexOffset < _loc4_) {
                    if (this.tiles[_loc5_].setItem(param1[_loc5_ + indexOffset])) {
                        _loc3_ = true;
                    }
                } else if (this.tiles[_loc5_].setItem(-1)) {
                    _loc3_ = true;
                }
                _loc5_++;
            }
            if (_loc3_) {
                refreshTooltip();
            }
        }
    }

    public function addTile(param1:InteractiveItemTile, param2:int):void {
        add(param1, param2);
    }

    public function updateTile(param1:InteractiveItemTile, param2:int):void {
        update(param1, param2);
    }
}
}
