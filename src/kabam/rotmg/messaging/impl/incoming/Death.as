package kabam.rotmg.messaging.impl.incoming {
import flash.display.BitmapData;
import flash.utils.IDataInput;

import kabam.rotmg.messaging.impl.data.CompressedInt;

public class Death extends IncomingMessage {


    public var accountId_:String;

    public var charId_:int;

    public var gravestoneObjType:int;

    public var killedBy_:String;

    public var background:BitmapData;

    public function Death(param1:uint, param2:Function) {
        super(param1, param2);
    }

    override public function parseFromInput(param1:IDataInput):void {
        var _loc3_:int = 0;
        this.accountId_ = param1.readUTF();
        param1.readUnsignedShort();
        this.killedBy_ = param1.readUTF();
        this.gravestoneObjType = param1.readInt();
        var _loc2_:int = param1.readInt();
        _loc3_ = 0;
        while (_loc3_ < _loc2_) {
            CompressedInt.read(param1);
            _loc3_++;
        }
    }

    override public function toString():String {
        return formatToString("DEATH", "accountId_", "charId_", "killedBy_");
    }

    public function disposeBackground():void {
        this.background && this.background.dispose();
        this.background = null;
    }
}
}
