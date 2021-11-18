package kabam.rotmg.appengine.impl {
import kabam.rotmg.appengine.api.AppEngineClient;

import org.osflash.signals.OnceSignal;

public class SimpleAppEngineClient implements AppEngineClient {


    private var isEncrypted:Boolean;

    private var maxRetries:int;

    private var dataFormat:String;

    public var loader:AppEngineRetryLoader;

    public function SimpleAppEngineClient() {
        super();
        this.loader = new AppEngineRetryLoader();
        this.isEncrypted = true;
        this.maxRetries = 0;
        this.dataFormat = "text";
    }

    public function get complete():OnceSignal {
        return this.loader.complete;
    }

    public function setDataFormat(param1:String):void {
        this.loader.setDataFormat(param1);
    }

    public function setSendEncrypted(param1:Boolean):void {
        this.isEncrypted = param1;
    }

    public function setMaxRetries(param1:int):void {
        this.loader.setMaxRetries(param1);
    }

    public function sendRequest(param1:String, param2:Object, param3:Boolean = false):void {
        this.loader.sendRequest(this.makeURL(param1), param2, param3);
    }

    public function requestInProgress():Boolean {
        return this.loader.isInProgress();
    }

    private function makeURL(param1:String):String {
        if (param1.charAt(0) != "/") {
            param1 = "/" + param1;
        }
        return "https://www.realmofthemadgod.com" + param1;
    }
}
}
