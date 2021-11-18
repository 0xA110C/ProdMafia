package kabam.rotmg.account.web.services {
import com.company.assembleegameclient.util.GUID;

import flash.net.SharedObject;

import kabam.lib.tasks.BaseTask;
import kabam.rotmg.account.core.Account;
import kabam.rotmg.account.core.services.LoadAccountTask;
import kabam.rotmg.account.web.model.AccountData;
import kabam.rotmg.appengine.api.AppEngineClient;

public class WebLoadAccountTask extends BaseTask implements LoadAccountTask {


    [Inject]
    public var account:Account;

    [Inject]
    public var client:AppEngineClient;

    private var data:AccountData;

    public function WebLoadAccountTask() {
        super();
    }

    override protected function startTask():void {
        this.getAccountData();
        if (this.data.username) {
            this.setAccountDataThenComplete();
        } else {
            this.setGuestPasswordAndComplete();
        }
    }

    private function getAccountData():void {
        var _loc1_:Object = null;
        this.data = new AccountData();
        try {
            _loc1_ = SharedObject.getLocal("login", "/");
            _loc1_.data["GUID"] && (this.data.username = _loc1_.data["GUID"]);
            _loc1_.data["Password"] && (this.data.password = _loc1_.data["Password"]);
            _loc1_.data["Token"] && (this.data.token = _loc1_.data["Token"]);
            _loc1_.data["Secret"] && (this.data.secret = _loc1_.data["Secret"]);
            _loc1_.data["AccessToken"] && (this.data.accessToken = _loc1_.data["AccessToken"]);
            _loc1_.data["AccessTokenExpiry"] && (this.data.accessTokenExpiry = _loc1_.data["AccessTokenExpiry"]);
            if (_loc1_.data.hasOwnProperty("Name")) {
                this.data.name = _loc1_.data["Name"];
            }
        } catch (error:Error) {
            trace(error.message);
            data.username = null;
            data.password = null;
            data.token = null;
            data.secret = null;
            data.accessToken = null;
            data.accessTokenExpiry = 0;
        }
    }

    private function setAccountDataThenComplete():void {
        this.account.updateUser(this.data.username, this.data.password, this.data.token, this.data.secret, this.data.accessToken, this.data.accessTokenExpiry);
        this.account.verify(false);
        completeTask(true);
    }

    private function setGuestPasswordAndComplete():void {
        this.account.updateUser(GUID.create(), null, "", "");
        completeTask(true);
    }
}
}
