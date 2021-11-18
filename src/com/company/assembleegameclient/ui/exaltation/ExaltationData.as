package com.company.assembleegameclient.ui.exaltation {
import flash.utils.Dictionary;

public class ExaltationData {

    public static var exaltsDict:Dictionary = new Dictionary();


    public function ExaltationData() {
        super();
    }

    public static function strToVal(param1:int, param2:String):int {
        switch (param2) {
            case "LIFE":
                return exaltsDict[param1][0];
            case "MANA":
                return exaltsDict[param1][1];
            case "ATT":
                return exaltsDict[param1][2];
            case "DEF":
                return exaltsDict[param1][3];
            case "SPD":
                return exaltsDict[param1][4];
            case "DEX":
                return exaltsDict[param1][5];
            case "VIT":
                return exaltsDict[param1][6];
            case "WIS":
                return exaltsDict[param1][7];
            default:
                return 0;
        }
    }
}
}
