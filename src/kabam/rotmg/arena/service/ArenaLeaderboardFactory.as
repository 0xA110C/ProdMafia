package kabam.rotmg.arena.service {
import com.company.util.ConversionUtil;

import io.decagames.rotmg.pets.data.vo.PetVO;

import kabam.rotmg.arena.model.ArenaLeaderboardEntry;
import kabam.rotmg.arena.model.CurrentArenaRunModel;
import kabam.rotmg.assets.services.CharacterFactory;
import kabam.rotmg.classes.model.CharacterClass;
import kabam.rotmg.classes.model.CharacterSkin;
import kabam.rotmg.classes.model.ClassesModel;

public class ArenaLeaderboardFactory {


    [Inject]
    public var classesModel:ClassesModel;

    [Inject]
    public var factory:CharacterFactory;

    [Inject]
    public var currentRunModel:CurrentArenaRunModel;

    public function ArenaLeaderboardFactory() {
        super();
    }

    public function makeEntries(param1:XMLList):Vector.<ArenaLeaderboardEntry> {
        var _loc7_:* = null;
        var _loc6_:Vector.<ArenaLeaderboardEntry> = new Vector.<ArenaLeaderboardEntry>();
        var _loc3_:int = 1;
        var _loc2_:* = param1;
        var _loc4_:int = 0;
        var _loc5_:* = param1;
        for each(_loc7_ in param1) {
            _loc6_.push(this.makeArenaEntry(_loc7_, _loc3_));
            _loc3_++;
        }
        _loc6_ = this.removeDuplicateUser(_loc6_);
        return this.addCurrentRun(_loc6_);
    }

    private function addCurrentRun(param1:Vector.<ArenaLeaderboardEntry>):Vector.<ArenaLeaderboardEntry> {
        var _loc2_:int = 0;
        var _loc5_:* = undefined;
        var _loc4_:int = 0;
        var _loc8_:* = undefined;
        var _loc6_:Boolean = false;
        var _loc3_:Boolean = false;
        var _loc9_:* = null;
        var _loc7_:Vector.<ArenaLeaderboardEntry> = new Vector.<ArenaLeaderboardEntry>();
        if (this.currentRunModel.hasEntry()) {
            _loc6_ = false;
            _loc3_ = false;
            _loc4_ = 0;
            _loc8_ = param1;
            _loc2_ = 0;
            _loc5_ = param1;
            for each(_loc9_ in param1) {
                if (!_loc6_ && this.currentRunModel.entry.isBetterThan(_loc9_)) {
                    this.currentRunModel.entry.rank = _loc9_.rank;
                    _loc7_.push(this.currentRunModel.entry);
                    _loc6_ = true;
                }
                if (_loc9_.isPersonalRecord) {
                    _loc3_ = true;
                }
                if (_loc6_) {
                    _loc9_.rank = Number(_loc9_.rank) + 1;
                }
                _loc7_.push(_loc9_);
            }
            if (_loc7_.length < 20 && !_loc6_ && !_loc3_) {
                this.currentRunModel.entry.rank = _loc7_.length + 1;
                _loc7_.push(this.currentRunModel.entry);
            }
        }
        return _loc7_.length > 0 ? _loc7_ : param1;
    }

    private function removeDuplicateUser(param1:Vector.<ArenaLeaderboardEntry>):Vector.<ArenaLeaderboardEntry> {
        var _loc2_:int = 0;
        var _loc5_:* = undefined;
        var _loc4_:int = 0;
        var _loc8_:* = undefined;
        var _loc6_:Boolean = false;
        var _loc3_:* = null;
        var _loc9_:* = null;
        var _loc7_:int = -1;
        if (this.currentRunModel.hasEntry()) {
            _loc6_ = false;
            _loc3_ = this.currentRunModel.entry;
            _loc4_ = 0;
            _loc8_ = param1;
            _loc2_ = 0;
            _loc5_ = param1;
            for each(_loc9_ in param1) {
                if (_loc9_.isPersonalRecord && _loc3_.isBetterThan(_loc9_)) {
                    _loc7_ = _loc9_.rank - 1;
                    _loc6_ = true;
                } else if (_loc6_) {
                    _loc9_.rank = _loc9_.rank - 1;
                }
            }
        }
        if (_loc7_ != -1) {
            param1.splice(_loc7_, 1);
        }
        return param1;
    }

    private function makeArenaEntry(param1:XML, param2:int):ArenaLeaderboardEntry {
        var _loc8_:* = null;
        var _loc6_:* = null;
        var _loc4_:ArenaLeaderboardEntry;
        (_loc4_ = new ArenaLeaderboardEntry()).isPersonalRecord = "IsPersonalRecord" in param1;
        _loc4_.runtime = param1.Time;
        _loc4_.name = param1.PlayData.CharacterData.Name;
        _loc4_.rank = "Rank" in param1 ? param1.Rank : param2;
        var _loc5_:int = param1.PlayData.CharacterData.Texture;
        var _loc11_:int = param1.PlayData.CharacterData.Class;
        var _loc3_:CharacterClass = this.classesModel.getCharacterClass(_loc11_);
        var _loc9_:CharacterSkin = _loc3_.skins.getSkin(_loc5_);
        var _loc7_:int = "Tex1" in param1.PlayData.CharacterData ? param1.PlayData.CharacterData.Tex1 : 0;
        var _loc10_:int = "Tex2" in param1.PlayData.CharacterData ? param1.PlayData.CharacterData.Tex2 : 0;
        _loc4_.playerBitmap = this.factory.makeIcon(_loc9_.template, !!_loc9_.is16x16 ? 50 : 100, _loc7_, _loc10_);
        _loc4_.equipment = ConversionUtil.toIntVector(param1.PlayData.CharacterData.Inventory);
        _loc4_.slotTypes = _loc3_.slotTypes;
        _loc4_.guildName = param1.PlayData.CharacterData.GuildName;
        _loc4_.guildRank = param1.PlayData.CharacterData.GuildRank;
        _loc4_.currentWave = param1.WaveNumber;
        if ("Pet" in param1.PlayData) {
            _loc8_ = new PetVO();
            _loc6_ = new XML(param1.PlayData.Pet);
            _loc8_.apply(_loc6_);
            _loc4_.pet = _loc8_;
        }
        return _loc4_;
    }
}
}
