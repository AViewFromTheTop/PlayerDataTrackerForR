package net.lunade.player_data_tracker_for_r.tracker;

import net.frozenblock.lib.event.api.events.ServerPlayerEvents;
import net.frozenblock.lib.platform.ModLoader;
import net.frozenblock.lib.platform.api.attachment.DataAttachmentType;
import net.lunade.player_data_tracker_for_r.PlayerDataTrackerForRConstants;
import net.minecraft.resources.Identifier;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.nio.file.Path;

public final class PlayerSessionLogger {
	private static final String FILE_NAME = "PlayerDataTrackerForRData.txt";
	private static final Path LOG_FILE_PATH = ModLoader.getGameDir().resolve(FILE_NAME);
	private static final DataAttachmentType<PlayerSessionData> ATTACHMENT_TYPE = DataAttachmentType.create(
		Identifier.fromNamespaceAndPath(PlayerDataTrackerForRConstants.MOD_ID, "player_session_data"),
		builder -> {}
	);

	public static void init() {
		ServerPlayerEvents.JOIN.register(((server, player) -> ATTACHMENT_TYPE.set(player, PlayerSessionData.createTemporary(player))));

		ServerPlayerEvents.LEAVE.register(((server, player) -> {
			final PlayerSessionData sessionData = ATTACHMENT_TYPE.get(player);
			if (sessionData == null || !sessionData.isUnfinished()) return;

			final PlayerSessionData finishedSessionData = sessionData.createWithEndTimestamp();
			appendSessionData(finishedSessionData);
		}));
	}

	private static void appendSessionData(PlayerSessionData sessionData) {
		final File logFile = LOG_FILE_PATH.toFile();

		final boolean isFirstWrite;
		if (!logFile.exists()) {
			isFirstWrite = true;
			try {
				logFile.createNewFile();
			} catch (IOException e) {
				PlayerDataTrackerForRConstants.LOGGER.error("Unable to create " + FILE_NAME);
				return;
			}
		} else {
			isFirstWrite = false;
		}

		try (
			final FileWriter fileWriter = new FileWriter(logFile, true);
			final BufferedWriter writer = new BufferedWriter(fileWriter)
		) {
			if (!isFirstWrite) writer.newLine();
			writer.write(sessionData.asLoggableString());
		} catch (IOException e) {
			PlayerDataTrackerForRConstants.LOGGER.error("Unable to write to " + FILE_NAME);
		}
	}

	private PlayerSessionLogger() {}
}
