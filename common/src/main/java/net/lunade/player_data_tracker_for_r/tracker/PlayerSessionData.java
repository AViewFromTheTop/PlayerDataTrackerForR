package net.lunade.player_data_tracker_for_r.tracker;

import net.minecraft.server.level.ServerPlayer;

public record PlayerSessionData(String playerName, long startTimestamp, long endTimestamp) {
	private static final long DEFAULT_END_TIMESTAMP = -1L;
	private static final String SEPARATOR = " ";

	public static PlayerSessionData createTemporary(ServerPlayer player) {
		return new PlayerSessionData(player.nameAndId().name(), System.currentTimeMillis(), DEFAULT_END_TIMESTAMP);
	}

	public boolean isUnfinished() {
		return this.endTimestamp == DEFAULT_END_TIMESTAMP;
	}

	public PlayerSessionData createWithEndTimestamp() {
		return new PlayerSessionData(this.playerName, this.startTimestamp, System.currentTimeMillis());
	}

	public String asLoggableString() {
		return this.playerName + SEPARATOR + this.startTimestamp + SEPARATOR + this.endTimestamp;
	}
}
