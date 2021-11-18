package kabam.rotmg.messaging.impl.incoming {
import flash.utils.IDataInput;

public class Notification extends IncomingMessage {

    public static const STAT_INCREASE:int = 0;

    public static const SERVER_MESSAGE:int = 1;

    public static const ERROR_MESSAGE:int = 2;

    public static const NO_DISAPPEAR:int = 3;

    public static const UI_NOTIFICATION:int = 4;

    public static const QUEUE:int = 5;

    public static const OBJECT_STATUS_TEXT:int = 6;

    public static const DEATH:int = 7;

    public static const DUNGEON:int = 8;


    public var effect:int;

    public var extraValue:int;

    public var message:String;

    public var uiNotificationType:int;

    public var position:int;

    public var objectId_:int;

    public var color:int;

    public var pictureObjType:int;

    public function Notification(param1:uint, param2:Function) {
        super(param1, param2);
    }

    override public function parseFromInput(param1:IDataInput):void {
        this.effect = param1.readByte();
        this.extraValue = param1.readByte();
        if (this.effect != 5) {
            this.message = param1.readUTF();
        }
        switch (int(this.effect) - 4) {
            case 0:
                this.uiNotificationType = param1.readShort();
                break;
            case 1:
                this.objectId_ = param1.readInt();
                this.position = param1.readShort();
                break;
            case 2:
                this.objectId_ = param1.readInt();
                this.color = param1.readInt();
                break;
            case 3:
            case 4:
                this.pictureObjType = param1.readInt();
        }
    }

    override public function toString():String {
        return formatToString("NOTIFICATION", "objectId_", "message");
    }
}
}
