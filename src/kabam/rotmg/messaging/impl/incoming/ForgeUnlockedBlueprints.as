package kabam.rotmg.messaging.impl.incoming {
import flash.utils.IDataInput;

import kabam.rotmg.messaging.impl.data.CompressedInt;

public class ForgeUnlockedBlueprints extends IncomingMessage {


    public var unlockedItems:Vector.<int>;

    public function ForgeUnlockedBlueprints(param1:uint, param2:Function) {
        this.unlockedItems = new Vector.<int>();
        super(param1, param2);
    }

    override public function parseFromInput(param1:IDataInput):void {
        var _loc3_:int = 0;
        var _loc2_:int = param1.readByte();
        _loc3_ = 0;
        while (_loc3_ < _loc2_) {
            this.unlockedItems.push(CompressedInt.read(param1));
            _loc3_++;
        }
    }

    override public function toString():String {
        return formatToString("FORGE_UNLOCKED_BLUEPRINTS", "unlockedItems");
    }
}
}
