package net.lunade.player_data_tracker_for_r;

import net.lunade.player_data_tracker_for_r.tracker.PlayerSessionLogger;

public final class PlayerDataTrackerForR {

	public static void init() {
		PlayerSessionLogger.init();
	}

	private PlayerDataTrackerForR() {}
}
