package kabam.rotmg.messaging.impl.outgoing {
import flash.utils.IDataOutput;

public class RedeemExaltationReward extends OutgoingMessage {


    public var item:int;

    public function RedeemExaltationReward(param1:uint, param2:Function) {
        super(param1, param2);
    }

    override public function writeToOutput(param1:IDataOutput):void {
        param1.writeInt(this.item);
    }

    override public function toString():String {
        return formatToString("REDEEM_EXALTATION_REWARD", "item");
    }
}
}
