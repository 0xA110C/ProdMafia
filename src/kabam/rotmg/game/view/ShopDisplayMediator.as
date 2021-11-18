package kabam.rotmg.game.view {
import com.company.assembleegameclient.parameters.Parameters;
import com.company.assembleegameclient.ui.tooltip.TextToolTip;

import kabam.rotmg.core.signals.HideTooltipsSignal;
import kabam.rotmg.core.signals.ShowTooltipSignal;
import kabam.rotmg.packages.model.PackageInfo;
import kabam.rotmg.packages.services.PackageModel;
import kabam.rotmg.tooltips.HoverTooltipDelegate;

import robotlegs.bender.bundles.mvcs.Mediator;

public class ShopDisplayMediator extends Mediator {


    [Inject]
    public var view:ShopDisplay;

    [Inject]
    public var packageBoxModel:PackageModel;

    [Inject]
    public var showTooltipSignal:ShowTooltipSignal;

    [Inject]
    public var hideTooltipSignal:HideTooltipsSignal;

    private var toolTip:TextToolTip = null;

    private var hoverTooltipDelegate:HoverTooltipDelegate;

    public function ShopDisplayMediator() {
        super();
    }

    override public function initialize():void {
        var _loc6_:* = null;
        if (this.view.shopButton && this.view.isOnNexus) {
            this.view.shopButton.addEventListener("click", this.view.onShopClick);
            this.toolTip = new TextToolTip(3552822, 10197915, null, "Click to open!", 95);
            this.hoverTooltipDelegate = new HoverTooltipDelegate();
            this.hoverTooltipDelegate.setShowToolTipSignal(this.showTooltipSignal);
            this.hoverTooltipDelegate.setHideToolTipsSignal(this.hideTooltipSignal);
            this.hoverTooltipDelegate.setDisplayObject(this.view.shopButton);
            this.hoverTooltipDelegate.tooltip = this.toolTip;
        }
        var _loc3_:Vector.<PackageInfo> = this.packageBoxModel.getTargetingBoxesForGrid().concat(this.packageBoxModel.getBoxesForGrid());
        var _loc4_:Date;
        (_loc4_ = new Date()).setTime(Parameters.data["packages_indicator"]);
        var _loc5_:* = _loc3_;
        var _loc2_:int = 0;
        var _loc1_:* = _loc3_;
        for each(_loc6_ in _loc3_) {
            if (_loc6_ != null && (!_loc6_.endTime || _loc6_.getSecondsToEnd() > 0)) {
                if (_loc6_.isNew() && (_loc6_.startTime.getTime() > _loc4_.getTime() || !Parameters.data["packages_indicator"])) {
                    this.view.newIndicator(true);
                }
            }
        }
    }
}
}
