package kabam.rotmg.messaging.impl.outgoing {
import flash.utils.IDataOutput;

public class ChangeAllyShoot extends OutgoingMessage {


    public var toggle:int;

    public function ChangeAllyShoot(param1:uint, param2:Function) {
        super(param1, param2);
    }

    override public function writeToOutput(param1:IDataOutput):void {
        param1.writeInt(this.toggle);
    }

    override public function toString():String {
        return formatToString("CHANGE_ALLY_SHOOT", "toggle");
    }
}
}
