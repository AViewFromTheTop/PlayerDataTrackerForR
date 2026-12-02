package net.lunade.player_data_tracker_for_r;

import net.fabricmc.loader.api.ModContainer;
import net.frozenblock.lib.entrypoint.api.FrozenModInitializer;

public final class PlayerDataTrackerForRFabric extends FrozenModInitializer {

	public PlayerDataTrackerForRFabric() {
		super(PlayerDataTrackerForRConstants.MOD_ID);
	}

	@Override
	public void onInitialize(String modId, ModContainer container) {
		PlayerDataTrackerForR.init();
	}
}
