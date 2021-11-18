package kabam.rotmg.messaging.impl.outgoing {
import flash.utils.IDataOutput;

public class QueueCancel extends OutgoingMessage {


    public function QueueCancel(param1:uint, param2:Function) {
        super(param1, param2);
    }

    override public function writeToOutput(param1:IDataOutput):void {
    }

    override public function toString():String {
        return formatToString("QUEUE_CANCEL");
    }
}
}
