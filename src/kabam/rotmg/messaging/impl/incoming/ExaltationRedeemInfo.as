package kabam.rotmg.messaging.impl.incoming {
import flash.utils.IDataInput;

public class ExaltationRedeemInfo extends IncomingMessage {


    public function ExaltationRedeemInfo(param1:uint, param2:Function) {
        super(param1, param2);
    }

    override public function parseFromInput(param1:IDataInput):void {
    }

    override public function toString():String {
        return formatToString("EXALTATION_REDEEM_INFO");
    }
}
}
