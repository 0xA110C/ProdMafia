package kabam.rotmg.messaging.impl.incoming {
import flash.utils.IDataInput;

public class ExaltationBonusChanged extends IncomingMessage {


    public var objType:int;

    public var attackProgress:int;

    public var defenseProgress:int;

    public var speedProgress:int;

    public var dexterityProgress:int;

    public var vitalityProgress:int;

    public var wisdomProgress:int;

    public var healthProgress:int;

    public var manaProgress:int;

    public function ExaltationBonusChanged(param1:uint, param2:Function) {
        super(param1, param2);
    }

    override public function parseFromInput(param1:IDataInput):void {
        this.objType = param1.readShort();
        this.dexterityProgress = param1.readByte();
        this.speedProgress = param1.readByte();
        this.vitalityProgress = param1.readByte();
        this.wisdomProgress = param1.readByte();
        this.defenseProgress = param1.readByte();
        this.attackProgress = param1.readByte();
        this.manaProgress = param1.readByte();
        this.healthProgress = param1.readByte();
    }

    override public function toString():String {
        return formatToString("EXALTATION_BONUS_CHANGED", "objType", "attackProgress", "defenseProgress", "speedProgress", "dexterityProgress", "vitalityProgress", "wisdomProgress", "healthProgress", "manaProgress");
    }
}
}
