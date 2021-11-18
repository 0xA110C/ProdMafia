package kabam.rotmg.account.securityQuestions.view {
import com.company.assembleegameclient.account.ui.Frame;
import com.company.assembleegameclient.account.ui.TextInputField;

import kabam.rotmg.text.view.stringBuilder.LineBuilder;

public class SecurityQuestionsDialog extends Frame {


    private const minQuestionLength:int = 3;

    private const maxQuestionLength:int = 50;

    private var errors:Array;

    private var fields:Array;

    private var questionsList:Array;

    public function SecurityQuestionsDialog(param1:Array, param2:Array) {
        errors = [];
        this.questionsList = param1;
        super("SecurityQuestionsDialog.title", "Cancel", "SecurityQuestionsDialog.save");
        this.createAssets();
        if (param1.length == param2.length) {
            this.updateAnswers(param2);
        }
    }

    override public function disable():void {
        super.disable();
        titleText_.setStringBuilder(new LineBuilder().setParams("SecurityQuestionsDialog.savingInProgress"));
    }

    public function updateAnswers(param1:Array):void {
        var _loc6_:* = null;
        var _loc4_:int = 1;
        var _loc5_:* = this.fields;
        var _loc3_:int = 0;
        var _loc2_:* = this.fields;
        for each(_loc6_ in this.fields) {
            _loc6_.inputText_.text = param1[_loc4_ - 1];
            _loc4_++;
        }
    }

    public function clearErrors():void {
        var _loc4_:* = null;
        titleText_.setStringBuilder(new LineBuilder().setParams("SecurityQuestionsDialog.title"));
        titleText_.setColor(11776947);
        this.errors = [];
        var _loc2_:* = this.fields;
        var _loc1_:int = 0;
        var _loc3_:* = this.fields;
        for each(_loc4_ in this.fields) {
            _loc4_.setErrorHighlight(false);
        }
    }

    public function areQuestionsValid():Boolean {
        var _loc4_:* = null;
        var _loc2_:* = this.fields;
        var _loc1_:int = 0;
        var _loc3_:* = this.fields;
        for each(_loc4_ in this.fields) {
            if (_loc4_.inputText_.length < 3) {
                this.errors.push("SecurityQuestionsDialog.tooShort");
                _loc4_.setErrorHighlight(true);
                return false;
            }
            if (_loc4_.inputText_.length > 50) {
                this.errors.push("SecurityQuestionsDialog.tooLong");
                _loc4_.setErrorHighlight(true);
                return false;
            }
        }
        return true;
    }

    public function displayErrorText():void {
        var _loc1_:String = this.errors.length == 1 ? this.errors[0] : "WebRegister.multiple_errors_message";
        this.setError(_loc1_);
    }

    public function dispose():void {
        this.errors = null;
        this.fields = null;
        this.questionsList = null;
    }

    public function getAnswers():Array {
        var _loc4_:* = null;
        var _loc5_:* = [];
        var _loc3_:* = this.fields;
        var _loc1_:int = 0;
        var _loc2_:* = this.fields;
        for each(_loc4_ in this.fields) {
            _loc5_.push(_loc4_.inputText_.text);
        }
        return _loc5_;
    }

    public function setError(param1:String):void {
        titleText_.setStringBuilder(new LineBuilder().setParams(param1, {"min": 3}));
        titleText_.setColor(16549442);
    }

    private function createAssets():void {
        var _loc4_:* = null;
        var _loc6_:* = null;
        var _loc3_:int = 1;
        this.fields = [];
        var _loc5_:* = this.questionsList;
        var _loc2_:int = 0;
        var _loc1_:* = this.questionsList;
        for each(_loc4_ in this.questionsList) {
            (_loc6_ = new TextInputField(_loc4_, false, 240)).nameText_.setTextWidth(240);
            _loc6_.nameText_.setSize(12);
            _loc6_.nameText_.setWordWrap(true);
            _loc6_.nameText_.setMultiLine(true);
            addTextInputField(_loc6_);
            _loc6_.inputText_.tabEnabled = true;
            _loc6_.inputText_.tabIndex = _loc3_;
            _loc6_.inputText_.maxChars = 50;
            _loc3_++;
            this.fields.push(_loc6_);
        }
        rightButton_.tabIndex = _loc3_ + 1;
        rightButton_.tabEnabled = true;
    }
}
}
