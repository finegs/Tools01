-- lua/plugins/cmake.lua
return {
  {
    "Civitasv/cmake-tools.nvim",
    lazy = true,
    ft = { "c", "cpp", "objc", "objcpp", "cuda", "proto", "cmake" },
    opts = {
      cmake_command = "cmake",
      cmake_build_directory = "build/${variant:buildType}",
      cmake_generate_options = { "-DCMAKE_EXPORT_COMPILE_COMMANDS=1" },
      cmake_soft_link_compile_commands = true,
      cmake_compile_commands_from_lsp = false,
      cmake_kits_path = nil,
      cmake_variants_message = {
        short = { show = true },
        long = { show = true },
      },
      cmake_dap_configuration = {
        name = "Launch target (cmake-tools)",
        type = "codelldb",
        request = "launch",
        stopOnEntry = false,
        runInTerminal = false,
      },
      cmake_executor = {
        name = "quickfix",
        opts = {},
        default_opts = {
          quickfix = {
            show = "always",
            position = "belowright",
            size = 10,
            encoding = "utf-8",
            auto_close_when_success = true,
          },
        },
      },
      cmake_runner = {
        name = "terminal",
        opts = {},
        default_opts = {
          terminal = {
            name = "Main Terminal",
            prefix_name = "[CMake]",
            split_direction = "horizontal",
            split_size = 11,
            single_terminal_per_instance = true,
            single_terminal_per_tab = true,
            keep_terminal_static_location = true,
            start_insert = false,
            focus = false,
          },
        },
      },
      cmake_notifications = {
        runner = { enabled = true },
        executor = { enabled = true },
        spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" },
      },
    },
    keys = {
      { "<leader>cg", "<cmd>CMakeGenerate<cr>", desc = "CMake: Generate" },
      { "<leader>cb", "<cmd>CMakeBuild<cr>", desc = "CMake: Build" },
      { "<leader>cr", "<cmd>CMakeRun<cr>", desc = "CMake: Run Target" },
      { "<leader>cd", "<cmd>CMakeDebug<cr>", desc = "CMake: Debug Target" },
      { "<leader>cx", "<cmd>CMakeStop<cr>", desc = "CMake: Stop Execution" },
      { "<leader>ct", "<cmd>CMakeSelectTarget<cr>", desc = "CMake: Select Target" },
      { "<leader>cs", "<cmd>CMakeSelectBuildType<cr>", desc = "CMake: Select Build Type" },
      { "<leader>ck", "<cmd>CMakeSelectKit<cr>", desc = "CMake: Select Kit" },
      { "<leader>cC", "<cmd>CMakeClean<cr>", desc = "CMake: Clean Build Dir" },
    },
  },
}
