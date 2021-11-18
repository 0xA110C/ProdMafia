package kabam.rotmg.dailyLogin.view {
import flash.display.Sprite;

import kabam.rotmg.dailyLogin.model.CalendarDayModel;

public class CalendarView extends Sprite {


    public function CalendarView() {
        super();
    }

    public function init(param1:Vector.<CalendarDayModel>, param2:int, param3:int):void {
        var _loc5_:int = 0;
        var _loc8_:int = 0;
        var _loc10_:int = 0;
        var _loc9_:int = 0;
        var _loc11_:* = null;
        var _loc4_:* = null;
        var _loc12_:* = param1;
        var _loc7_:int = 0;
        var _loc6_:* = param1;
        for each(_loc11_ in param1) {
            _loc4_ = new CalendarDayBox(_loc11_, param2, _loc8_ + 1 == param3);
            addChild(_loc4_);
            _loc4_.x = _loc10_ * 70;
            if (_loc10_ > 0) {
                _loc4_.x += _loc10_ * 10;
            }
            _loc4_.y = _loc9_ * 70;
            if (_loc9_ > 0) {
                _loc4_.y += _loc9_ * 10;
            }
            _loc10_++;
            _loc8_++;
            if (_loc8_ % 7 == 0) {
                _loc10_ = 0;
                _loc9_++;
            }
        }
        _loc5_ = 550;
        this.x = (this.parent.width - _loc5_) / 2;
        this.y = 40;
    }
}
}
