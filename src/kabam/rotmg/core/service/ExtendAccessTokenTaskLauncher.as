package kabam.rotmg.core.service {
import com.company.assembleegameclient.parameters.Parameters;

import flash.net.SharedObject;

import kabam.lib.tasks.BaseTask;
import kabam.rotmg.account.core.Account;
import kabam.rotmg.account.web.signals.LoginSuccessSignal;
import kabam.rotmg.account.web.view.WebLoginDialog;
import kabam.rotmg.appengine.api.AppEngineClient;
import kabam.rotmg.dialogs.control.OpenDialogSignal;

public class ExtendAccessTokenTaskLauncher extends BaseTask {


    [Inject]
    public var client:AppEngineClient;

    [Inject]
    public var account:Account;

    [Inject]
    public var loginSuccess:LoginSuccessSignal;

    [Inject]
    public var webLoginDialog:WebLoginDialog;

    [Inject]
    public var openDialog:OpenDialogSignal;

    public function ExtendAccessTokenTaskLauncher() {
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
        }, true);
    }

    private function onComplete(param1:Boolean, param2:*):void {
        var _loc3_:* = null;
        if (param1) {
            _loc3_ = XML(param2);
            this.account.updateUser(this.account.getUserId(), this.account.getPassword(), this.account.getToken(), this.account.getSecret(), _loc3_.AccessToken, _loc3_.AccessTokenTimestamp + _loc3_.AccessTokenExpiration * 1000);
            completeTask(param1, param2);
        } else {
            this.client.complete.addOnce(this.onLoginComplete);
            if (this.account.getSecret() != "") {
                this.client.sendRequest("/account/verify", {
                    "game_net": "Unity",
                    "play_platform": "Unity",
                    "game_net_user_id": "",
                    "guid": this.account.getUserId(),
                    "secret": this.account.getSecret(),
                    "clientToken": Parameters.data.clientToken
                });
            } else {
                this.client.sendRequest("/account/verify", {
                    "game_net": "Unity",
                    "play_platform": "Unity",
                    "game_net_user_id": "",
                    "guid": this.account.getUserId(),
                    "password": this.account.getPassword(),
                    "clientToken": Parameters.data.clientToken
                });
            }
        }
    }

    private function onLoginComplete(param1:Boolean, param2:*):void {
        var _loc3_:* = null;
        if (param1) {
            _loc3_ = XML(param2);
            this.account.updateUser(this.account.getUserId(), this.account.getPassword(), this.account.getToken(), this.account.getSecret(), _loc3_.AccessToken, _loc3_.AccessTokenTimestamp + _loc3_.AccessTokenExpiration * 1000);
            completeTask(param1, param2);
            return;
        }
        SharedObject.getLocal("login", "/").clear();
        openDialog.dispatch(webLoginDialog);
        this.loginSuccess.add(this.onLoginDialogComplete);
    }

    private function onLoginDialogComplete(param1:Boolean, param2:*):void {
        var _loc3_:* = null;
        if (param1) {
            _loc3_ = XML(param2);
            this.account.updateUser(this.account.getUserId(), this.account.getPassword(), this.account.getToken(), this.account.getSecret(), _loc3_.AccessToken, _loc3_.AccessTokenTimestamp + _loc3_.AccessTokenExpiration * 1000);
        }
        completeTask(param1, param2);
    }
}
}
