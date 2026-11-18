require("codecompanion").setup({
  adapters = {
    http = {
      bedrock = function()
        return require("codecompanion.adapters").extend("openai_compatible", {
          formatted_name = "Amazon Bedrock Mumbai",
          env = {
            url = "https://bedrock-runtime.ap-south-1.amazonaws.com",
            api_key = "file:C:/Users/baba/.config/secrets/bedrock-api-key",
            chat_url = "/openai/v1/chat/completions",
          },
          schema = {
            model = {
              default = "qwen.qwen3-next-80b-a3b",
              choices = {
                "qwen.qwen3-next-80b-a3b",
                "minimax.minimax-m2.5",
                "zai.glm-4.7",
                "zai.glm-4.7-flash",
                "deepseek.v3.2",
                "in.moonshotai.kimi-k3",
              },
            },
          },
        })
      end,
    },
  },
  interactions = {
    chat = { adapter = "bedrock" },
    inline = { adapter = "bedrock" },
  },
})
