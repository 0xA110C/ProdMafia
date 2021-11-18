package kabam.rotmg.messaging.impl.incoming {
import flash.utils.IDataInput;

import kabam.rotmg.messaging.impl.data.SlotObjectData;

public class InvResult extends IncomingMessage {


    public var result:Boolean;

    public var fromResultData:SlotObjectData;

    public var toResultData:SlotObjectData;

    public function InvResult(param1:uint, param2:Function) {
        this.fromResultData = new SlotObjectData();
        this.toResultData = new SlotObjectData();
        super(param1, param2);
    }

    override public function parseFromInput(param1:IDataInput):void {
        this.result = param1.readBoolean();
        this.fromResultData.parseFromInput(param1);
        this.toResultData.parseFromInput(param1);
    }

    override public function toString():String {
        return formatToString("INVRESULT", "result", "fromResultData", "toResultData");
    }
}
}
