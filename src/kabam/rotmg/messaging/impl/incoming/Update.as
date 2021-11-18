package kabam.rotmg.messaging.impl.incoming {
import com.company.assembleegameclient.util.FreeList;

import flash.utils.IDataInput;

import kabam.rotmg.messaging.impl.data.CompressedInt;
import kabam.rotmg.messaging.impl.data.GroundTileData;
import kabam.rotmg.messaging.impl.data.ObjectData;

public class Update extends IncomingMessage {


    public var tiles_:Vector.<GroundTileData>;

    public var newObjs_:Vector.<ObjectData>;

    public var drops_:Vector.<int>;

    public function Update(param1:uint, param2:Function) {
        this.tiles_ = new Vector.<GroundTileData>();
        this.newObjs_ = new Vector.<ObjectData>();
        this.drops_ = new Vector.<int>();
        super(param1, param2);
    }

    override public function parseFromInput(param1:IDataInput):void {
        var _loc4_:int = CompressedInt.read(param1);
        var _loc2_:uint = this.tiles_.length;
        var _loc3_:* = _loc4_;
        while (_loc3_ < _loc2_) {
            FreeList.deleteObject(this.tiles_[_loc3_]);
            _loc3_++;
        }
        this.tiles_.length = Math.min(_loc4_, _loc2_);
        while (this.tiles_.length < _loc4_) {
            this.tiles_.push(FreeList.newObject(GroundTileData) as GroundTileData);
        }
        _loc3_ = 0;
        while (_loc3_ < _loc4_) {
            this.tiles_[_loc3_].parseFromInput(param1);
            _loc3_++;
        }
        this.newObjs_.length = 0;
        _loc4_ = CompressedInt.read(param1);
        _loc2_ = this.newObjs_.length;
        _loc3_ = _loc4_;
        while (_loc3_ < _loc2_) {
            FreeList.deleteObject(this.newObjs_[_loc3_]);
            _loc3_++;
        }
        this.newObjs_.length = Math.min(_loc4_, _loc2_);
        while (this.newObjs_.length < _loc4_) {
            this.newObjs_.push(FreeList.newObject(ObjectData) as ObjectData);
        }
        _loc3_ = 0;
        while (_loc3_ < _loc4_) {
            this.newObjs_[_loc3_].parseFromInput(param1);
            _loc3_++;
        }
        this.drops_.length = 0;
        _loc4_ = CompressedInt.read(param1);
        _loc3_ = 0;
        while (_loc3_ < _loc4_) {
            this.drops_.push(CompressedInt.read(param1));
            _loc3_++;
        }
    }

    override public function toString():String {
        return formatToString("UPDATE", "tiles_", "newObjs_", "drops_");
    }
}
}
