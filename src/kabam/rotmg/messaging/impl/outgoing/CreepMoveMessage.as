package kabam.rotmg.messaging.impl.outgoing {
import flash.utils.IDataOutput;

import kabam.rotmg.messaging.impl.data.WorldPosData;

public class CreepMoveMessage extends OutgoingMessage {


    public var objId:int;

    public var pos:WorldPosData;

    public var hold:Boolean;

    public function CreepMoveMessage(param1:uint, param2:Function) {
        super(param1, param2);
    }

    override public function writeToOutput(param1:IDataOutput):void {
        param1.writeInt(this.objId);
        this.pos.writeToOutput(param1);
        param1.writeBoolean(this.hold);
    }
}
}
