package kabam.rotmg.messaging.impl.incoming {
import flash.utils.IDataInput;

import kabam.rotmg.messaging.impl.data.CompressedInt;

public class QuestObjId extends IncomingMessage {


    public var objectId_:int;

    public var extraQuestObjIds:Vector.<int>;

    public function QuestObjId(param1:uint, param2:Function) {
        this.extraQuestObjIds = new Vector.<int>();
        super(param1, param2);
    }

    override public function parseFromInput(param1:IDataInput):void {
        var _loc3_:int = 0;
        this.objectId_ = param1.readInt();
        var _loc2_:int = CompressedInt.read(param1);
        _loc3_ = 0;
        while (_loc3_ < _loc2_) {
            this.extraQuestObjIds.push(CompressedInt.read(param1));
            _loc3_++;
        }
    }

    override public function toString():String {
        return formatToString("QUESTOBJID", "objectId_", "extraQuestObjIds");
    }
}
}
