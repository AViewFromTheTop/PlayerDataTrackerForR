package net.lunade.player_data_tracker_for_r;

import net.neoforged.bus.api.IEventBus;
import net.neoforged.fml.common.Mod;

@Mod(PlayerDataTrackerForRConstants.MOD_ID)
public final class PlayerDataTrackerForRNeoForge {

	public PlayerDataTrackerForRNeoForge(IEventBus modBus) {
		PlayerDataTrackerForR.init();
	}
}
