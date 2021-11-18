package kabam.rotmg.core.commands {
import com.company.assembleegameclient.objects.ObjectLibrary;

import io.decagames.rotmg.pets.data.PetsModel;
import io.decagames.rotmg.pets.data.vo.PetVO;
import io.decagames.rotmg.pets.data.yard.PetYardEnum;

import robotlegs.bender.bundles.mvcs.Command;

public class UpdatePetsModelCommand extends Command {


    [Inject]
    public var model:PetsModel;

    [Inject]
    public var data:XML;

    public function UpdatePetsModelCommand() {
        super();
    }

    override public function execute():void {
        if ("PetYardType" in this.data.Account) {
            this.model.setPetYardType(this.parseYardFromXML());
        }
        if ("Pet" in this.data) {
            this.model.setActivePet(this.parsePetFromXML());
        }
    }

    private function parseYardFromXML():int {
        var _loc1_:* = null;
        var _loc2_:* = null;
        if (!(this.data.Account.PetYardType <= 5 && this.data.Account.PetYardType >= 0)) {
            _loc1_ = PetYardEnum.selectByOrdinal(1).value;
        } else {
            _loc1_ = PetYardEnum.selectByOrdinal(this.data.Account.PetYardType).value;
        }
        _loc2_ = ObjectLibrary.getXMLfromId(_loc1_);
        return _loc2_.@type;
    }

    private function parsePetFromXML():PetVO {
        var _loc1_:XMLList = this.data.Pet;
        var _loc2_:PetVO = this.model.getPetVO(_loc1_.@instanceId);
        _loc2_.apply(_loc1_[0]);
        return _loc2_;
    }
}
}
