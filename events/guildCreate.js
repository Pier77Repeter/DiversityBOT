const { Events } = require("discord.js");
const createDbData = require("../utils/createDbData");

module.exports = (client) => {
  client.on(Events.GuildCreate, async (guild) => {
    await createDbData(client, guild.id, undefined);
  });
};
