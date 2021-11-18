package kabam.rotmg.messaging.impl.outgoing {
import flash.utils.IDataOutput;

public class ShootAckCounter extends OutgoingMessage {


    public var time:int;

    public var amount:int;

    public function ShootAckCounter(param1:uint, param2:Function) {
        super(param1, param2);
    }

    override public function writeToOutput(param1:IDataOutput):void {
        param1.writeInt(this.time);
        param1.writeShort(this.amount);
    }

    override public function toString():String {
        return formatToString("SHOOTACK_COUNTER", "time", "amount");
    }
}
}
