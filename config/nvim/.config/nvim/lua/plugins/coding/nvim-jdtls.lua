local plug = {
  "mfussenegger/nvim-jdtls",
  ft = "java",
  dependencies = { "saghen/blink.cmp", "mfussenegger/nvim-dap" },
}

function plug.config()
  local jdtls = require("jdtls")

  local function attach()
    local root = vim.fs.root(0, {
      "mvnw", -- Maven wrapper.
      "gradlew", -- Gradle wrapper.
      "settings.gradle", -- Gradle project settings.
      "settings.gradle.kts", -- Gradle settings written in Kotlin.
    }) or vim.fs.root(0, {
      "pom.xml", -- Maven build file.
      "build.gradle", -- Gradle build file.
      "build.gradle.kts", -- Gradle build file written in Kotlin.
      ".git", -- Git repository root.
    }) or vim.fs.dirname(vim.api.nvim_buf_get_name(0))

    if not root then
      return
    end

    local workspace = vim.fn.stdpath("cache") .. "/jdtls/" .. vim.fn.sha256(root)

    jdtls.start_or_attach({
      cmd = { "jdtls", "-data", workspace },
      root_dir = root,
      init_options = {
        bundles = vim.fn.glob(vim.fn.expand("~/.local/share/dap/java-debug/*.jar"), true, true),
      },
      capabilities = require("blink.cmp").get_lsp_capabilities(),
      settings = {
        java = {
          configuration = {
            updateBuildConfiguration = "automatic",
          },
          signatureHelp = {
            enabled = true,
          },
          format = {
            enabled = true,
            settings = {
              url = vim.fn.stdpath("config") .. "/formatter/java-format.xml",
              profile = "Java120",
            },
          },
        },
      },

      on_attach = function(_, bufnr)
        vim.keymap.set("n", "<leader>jo", jdtls.organize_imports, {
          buffer = bufnr,
          desc = "Java: organize imports",
        })
      end,
    })
  end

  vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("JavaLsp", { clear = true }),
    pattern = "java",
    callback = attach,
  })

  attach()
end

return plug
