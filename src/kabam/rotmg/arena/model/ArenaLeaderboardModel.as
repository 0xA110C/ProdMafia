package kabam.rotmg.arena.model {
public class ArenaLeaderboardModel {

    public static const FILTERS:Vector.<ArenaLeaderboardFilter> = Vector.<ArenaLeaderboardFilter>([new ArenaLeaderboardFilter("ArenaLeaderboard.allTime", "alltime"), new ArenaLeaderboardFilter("ArenaLeaderboard.weekly", "weekly"), new ArenaLeaderboardFilter("ArenaLeaderbaord.yourRank", "personal")]);


    public function ArenaLeaderboardModel() {
        super();
    }

    public function clearFilters():void {
        var _loc4_:* = null;
        var _loc2_:* = FILTERS;
        var _loc1_:int = 0;
        var _loc3_:* = FILTERS;
        for each(_loc4_ in FILTERS) {
            _loc4_.clearEntries();
        }
    }
}
}
