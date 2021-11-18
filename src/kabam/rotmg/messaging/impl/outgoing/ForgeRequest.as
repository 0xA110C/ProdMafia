package kabam.rotmg.messaging.impl.outgoing {
import flash.utils.IDataOutput;

import kabam.rotmg.messaging.impl.data.SlotObjectData;

public class ForgeRequest extends OutgoingMessage {


    public var itemId:int;

    public var offers:Vector.<SlotObjectData>;

    public function ForgeRequest(param1:uint, param2:Function) {
        this.offers = new Vector.<SlotObjectData>();
        super(param1, param2);
    }

    override public function writeToOutput(param1:IDataOutput):void {
        var _loc2_:int = 0;
        param1.writeInt(this.itemId);
        var _loc3_:int = this.offers.length;
        param1.writeInt(_loc3_);
        _loc2_ = 0;
        while (_loc2_ < _loc3_) {
            this.offers[_loc2_].writeToOutput(param1);
            _loc2_++;
        }
    }

    override public function toString():String {
        return formatToString("FORGE_REQUEST", "itemId", "offers");
    }
}
}
