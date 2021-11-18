package kabam.rotmg.messaging.impl.incoming {
import flash.utils.IDataInput;

import kabam.rotmg.messaging.impl.data.SlotObjectData;

public class ForgeResult extends IncomingMessage {


    public var success:Boolean;

    public var results:Vector.<SlotObjectData>;

    public function ForgeResult(param1:uint, param2:Function) {
        this.results = new Vector.<SlotObjectData>();
        super(param1, param2);
    }

    override public function parseFromInput(param1:IDataInput):void {
        var _loc3_:int = 0;
        this.success = param1.readBoolean();
        this.results.length = 0;
        var _loc2_:int = param1.readByte();
        _loc3_ = 0;
        while (_loc3_ < _loc2_) {
            this.results[_loc3_].parseFromInput(param1);
            _loc3_++;
        }
    }

    override public function toString():String {
        return formatToString("FORGE_RESULT", "success", "results");
    }
}
}
