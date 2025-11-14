require("dotenv").config();

module.exports = ({ env }) => ({
  host: env("HOST", "0.0.0.0"),
  port: env.int("PORT", 1337),
  app: {
    keys: [
      process.env.APP_KEY1,
      process.env.APP_KEY2,
      process.env.APP_KEY3,
      process.env.APP_KEY4,
    ],
  },
  webhooks: {
    populateRelations: env.bool("WEBHOOKS_POPULATE_RELATIONS", false),
  },
});
