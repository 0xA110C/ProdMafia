package kabam.rotmg.legends.model {
public class LegendsModel {


    private const map:Object = {};

    private var timespan:Timespan;

    public function LegendsModel() {
        timespan = Timespan.WEEK;
        super();
    }

    public function getTimespan():Timespan {
        return this.timespan;
    }

    public function setTimespan(param1:Timespan):void {
        this.timespan = param1;
    }

    public function hasLegendList():Boolean {
        return this.map[this.timespan.getId()] != null;
    }

    public function getLegendList():Vector.<Legend> {
        return this.map[this.timespan.getId()];
    }

    public function setLegendList(param1:Vector.<Legend>):void {
        this.map[this.timespan.getId()] = param1;
    }

    public function clear():void {
        var _loc4_:* = undefined;
        var _loc2_:* = this.map;
        var _loc1_:int = 0;
        var _loc3_:* = this.map;
        for (_loc4_ in this.map) {
            this.dispose(this.map[_loc4_]);
            delete this.map[_loc4_];
        }
    }

    private function dispose(param1:Vector.<Legend>):void {
        var _loc4_:* = null;
        var _loc5_:* = param1;
        var _loc2_:int = 0;
        var _loc3_:* = param1;
        for each(_loc4_ in param1) {
            _loc4_.character && this.removeLegendCharacter(_loc4_);
        }
    }

    private function removeLegendCharacter(param1:Legend):void {
        param1.character.dispose();
        param1.character = null;
    }
}
}
