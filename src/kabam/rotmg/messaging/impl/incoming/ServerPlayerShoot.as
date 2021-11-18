package kabam.rotmg.messaging.impl.incoming {
import flash.utils.IDataInput;

import kabam.rotmg.messaging.impl.data.WorldPosData;

public class ServerPlayerShoot extends IncomingMessage {


    public var bulletId_:uint;

    public var ownerId_:int;

    public var containerType_:int;

    public var startingPos_:WorldPosData;

    public var angle_:Number;

    public var damage_:int;

    public var projectileOwnerId:int;

    public var isMultiShotCreep:Boolean;

    public var shotCount:int;

    public var angleInc:Number;

    public function ServerPlayerShoot(param1:uint, param2:Function) {
        this.startingPos_ = new WorldPosData();
        super(param1, param2);
    }

    override public function parseFromInput(param1:IDataInput):void {
        this.bulletId_ = param1.readUnsignedByte();
        this.ownerId_ = param1.readInt();
        this.containerType_ = param1.readInt();
        this.startingPos_.parseFromInput(param1);
        this.angle_ = param1.readFloat();
        this.damage_ = param1.readShort();
        this.projectileOwnerId = param1.readInt();
        this.isMultiShotCreep = param1.readBoolean();
        if (param1.bytesAvailable > 0) {
            this.shotCount = param1.readByte();
            this.angleInc = param1.readFloat();
        } else {
            this.shotCount = 1;
            this.angleInc = 0;
        }
    }

    override public function toString():String {
        return formatToString("SERVERPLAYERSHOOT", "bulletId_", "ownerId_", "containerType_", "startingPos_", "angle_", "damage_", "projectileOwnerId", "isMultiShotCreep", "shotCount", "angleInc");
    }
}
}
