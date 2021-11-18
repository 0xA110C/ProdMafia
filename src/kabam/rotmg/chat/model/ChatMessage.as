package kabam.rotmg.chat.model {
public class ChatMessage {


    public var name:String;

    public var text:String;

    public var objectId:int = -1;

    public var numStars:int = -1;

    public var recipient:String = "";

    public var isToMe:Boolean;

    public var isWhisper:Boolean;

    public var tokens:Object;

    public var isFromSupporter:Boolean;

    public function ChatMessage() {
        super();
    }

    public static function make(param1:String, param2:String, param3:int = -1, param4:int = -1, param5:String = "", param6:Boolean = false, param7:Object = null, param8:Boolean = false, param9:Boolean = false):ChatMessage {
        var _loc10_:ChatMessage;
        (_loc10_ = new ChatMessage()).name = param1;
        _loc10_.text = param2;
        _loc10_.objectId = param3;
        _loc10_.numStars = param4;
        _loc10_.recipient = param5;
        _loc10_.isToMe = param6;
        _loc10_.isWhisper = param8;
        _loc10_.isFromSupporter = param9;
        _loc10_.tokens = param7 == null ? {} : param7;
        return _loc10_;
    }
}
}
