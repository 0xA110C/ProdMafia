package kabam.rotmg.core.service {
import kabam.lib.tasks.BaseTask;
import kabam.rotmg.account.core.Account;
import kabam.rotmg.account.web.signals.LoginSuccessSignal;
import kabam.rotmg.account.web.view.WebLoginDialog;
import kabam.rotmg.appengine.api.AppEngineClient;
import kabam.rotmg.core.StaticInjectorContext;
import kabam.rotmg.dialogs.control.OpenDialogSignal;

public class CheckForLoginTask extends BaseTask {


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

    public function CheckForLoginTask() {
        super();
    }

    override protected function startTask():void {
        var _loc1_:Account = StaticInjectorContext.getInjector().getInstance(Account);
        if (_loc1_.getAccessToken() != null && _loc1_.getAccessToken() != "" && _loc1_.getAccessToken() != undefined) {
            completeTask(true, "");
            return;
        }
        openDialog.dispatch(webLoginDialog);
        this.loginSuccess.add(this.onComplete);
    }

    private function onComplete():void {
        completeTask(true, "");
    }
}
}
