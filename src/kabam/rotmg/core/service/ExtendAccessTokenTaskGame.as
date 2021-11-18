package kabam.rotmg.core.service {
import com.company.assembleegameclient.parameters.Parameters;

import kabam.lib.tasks.BaseTask;
import kabam.rotmg.account.core.Account;
import kabam.rotmg.appengine.api.AppEngineClient;

public class ExtendAccessTokenTaskGame extends BaseTask {


    [Inject]
    public var client:AppEngineClient;

    [Inject]
    public var account:Account;

    public function ExtendAccessTokenTaskGame() {
        super();
    }

    override protected function startTask():void {
        this.client.setMaxRetries(2);
        this.client.complete.addOnce(this.onComplete);
        this.client.sendRequest("/account/extendAccessToken", {
            "clientToken": Parameters.data.clientToken,
            "currentToken": this.account.getAccessToken(),
            "game_net": "Unity",
            "play_platform": "Unity",
            "game_net_user_id": ""
        }, false);
    }

    private function onComplete(param1:Boolean, param2:*):void {
        var _loc3_:* = null;
        if (param1) {
            _loc3_ = XML(param2);
            this.account.updateUser(this.account.getUserId(), this.account.getPassword(), this.account.getToken(), this.account.getSecret(), _loc3_.AccessToken, _loc3_.AccessTokenTimestamp + _loc3_.AccessTokenExpiration * 1000);
        }
        completeTask(param1, param2);
    }
}
}
