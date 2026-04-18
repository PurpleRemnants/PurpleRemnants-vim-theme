return function(hi, c, opts)
  -- ── DevIcon* highlight groups ───────────────────────────────────────────────
  -- These re-apply on every variant switch, keeping icon colors in sync.

  -- Lua
  hi(0, "DevIconLua",         { fg = c.func })
  hi(0, "DevIconVim",         { fg = c.purple })
  hi(0, "DevIconNvim",        { fg = c.purple })

  -- JavaScript / TypeScript
  hi(0, "DevIconJs",          { fg = c.yellow })
  hi(0, "DevIconMjs",         { fg = c.yellow })
  hi(0, "DevIconCjs",         { fg = c.yellow })
  hi(0, "DevIconJsx",         { fg = c.yellow })
  hi(0, "DevIconTs",          { fg = c.blue })
  hi(0, "DevIconMts",         { fg = c.blue })
  hi(0, "DevIconCts",         { fg = c.blue })
  hi(0, "DevIconTsx",         { fg = c.blue })

  -- Python
  hi(0, "DevIconPy",          { fg = c.blue })
  hi(0, "DevIconPyw",         { fg = c.blue })

  -- Systems
  hi(0, "DevIconRs",          { fg = c.number })
  hi(0, "DevIconGo",          { fg = c.cyan_bright })
  hi(0, "DevIconC",           { fg = c.blue })
  hi(0, "DevIconH",           { fg = c.blue })
  hi(0, "DevIconCpp",         { fg = c.func })
  hi(0, "DevIconCc",          { fg = c.func })
  hi(0, "DevIconCxx",         { fg = c.func })
  hi(0, "DevIconHpp",         { fg = c.func })
  hi(0, "DevIconCs",          { fg = c.func })
  hi(0, "DevIconJava",        { fg = c.red })
  hi(0, "DevIconRb",          { fg = c.red })
  hi(0, "DevIconPhp",         { fg = c.fg_muted })
  hi(0, "DevIconSwift",       { fg = c.number })
  hi(0, "DevIconKt",          { fg = c.func })
  hi(0, "DevIconKts",         { fg = c.func })
  hi(0, "DevIconDart",        { fg = c.blue })
  hi(0, "DevIconZig",         { fg = c.yellow })

  -- Data / config
  hi(0, "DevIconJson",        { fg = c.green })
  hi(0, "DevIconJsonc",       { fg = c.green })
  hi(0, "DevIconYaml",        { fg = c.green })
  hi(0, "DevIconYml",         { fg = c.green })
  hi(0, "DevIconToml",        { fg = c.green })
  hi(0, "DevIconXml",         { fg = c.red })
  hi(0, "DevIconEnv",         { fg = c.yellow })
  hi(0, "DevIconLock",        { fg = c.fg_subtle })

  -- Web
  hi(0, "DevIconHtml",        { fg = c.red })
  hi(0, "DevIconHtm",         { fg = c.red })
  hi(0, "DevIconCss",         { fg = c.type })
  hi(0, "DevIconScss",        { fg = c.type })
  hi(0, "DevIconSass",        { fg = c.type })
  hi(0, "DevIconLess",        { fg = c.type })

  -- Docs / text
  hi(0, "DevIconMd",          { fg = c.cyan_bright })
  hi(0, "DevIconMdx",         { fg = c.cyan_bright })
  hi(0, "DevIconTxt",         { fg = c.fg_muted })
  hi(0, "DevIconPdf",         { fg = c.red })
  hi(0, "DevIconReadme",      { fg = c.cyan_bright })

  -- Shell
  hi(0, "DevIconSh",          { fg = c.green })
  hi(0, "DevIconBash",        { fg = c.green })
  hi(0, "DevIconZsh",         { fg = c.green })
  hi(0, "DevIconFish",        { fg = c.green })

  -- Images
  hi(0, "DevIconPng",         { fg = c.type })
  hi(0, "DevIconJpg",         { fg = c.type })
  hi(0, "DevIconJpeg",        { fg = c.type })
  hi(0, "DevIconGif",         { fg = c.type })
  hi(0, "DevIconSvg",         { fg = c.type })
  hi(0, "DevIconIco",         { fg = c.type })
  hi(0, "DevIconWebp",        { fg = c.type })

  -- Archives
  hi(0, "DevIconZip",         { fg = c.yellow })
  hi(0, "DevIconGz",          { fg = c.yellow })
  hi(0, "DevIconTar",         { fg = c.yellow })
  hi(0, "DevIconXz",          { fg = c.yellow })
  hi(0, "DevIconBz2",         { fg = c.yellow })
  hi(0, "DevIconRar",         { fg = c.yellow })

  -- Git / tooling (names must match the `name` field in the setup() call below)
  hi(0, "DevIconGitIgnore",      { fg = c.red })
  hi(0, "DevIconGitAttributes",  { fg = c.red })
  hi(0, "DevIconGitConfig",      { fg = c.red })
  hi(0, "DevIconDockerfile",     { fg = c.blue })
  hi(0, "DevIconDockerCompose",  { fg = c.blue })
  hi(0, "DevIconMakefile",       { fg = c.green })
  hi(0, "DevIconPackageJson",    { fg = c.green })
  hi(0, "DevIconPackageLock",    { fg = c.fg_subtle })
  hi(0, "DevIconYarnLock",       { fg = c.fg_subtle })
  hi(0, "DevIconTsconfig",       { fg = c.blue })
  hi(0, "DevIconLicense",        { fg = c.fg_muted })
  hi(0, "DevIconEnvLocal",       { fg = c.yellow })
  hi(0, "DevIconCargo",          { fg = c.number })

  -- ── nvim-web-devicons icon setup ────────────────────────────────────────────
  -- Configures icon glyphs (● ◆ ▪) using the active palette's hex colors.
  -- Skipped if `opts.icons = false` or if nvim-web-devicons is not installed.

  if opts.icons == false then return end

  local ok, devicons = pcall(require, "nvim-web-devicons")
  if not ok then return end

  devicons.setup({
    color_icons = true,
    default = true,
    override_by_extension = {
      -- languages
      lua   = { icon = "●", color = c.func,       name = "Lua" },
      vim   = { icon = "●", color = c.purple,     name = "Vim" },
      js    = { icon = "●", color = c.yellow,     name = "Js" },
      mjs   = { icon = "●", color = c.yellow,     name = "Mjs" },
      cjs   = { icon = "●", color = c.yellow,     name = "Cjs" },
      jsx   = { icon = "●", color = c.yellow,     name = "Jsx" },
      ts    = { icon = "●", color = c.blue,       name = "Ts" },
      mts   = { icon = "●", color = c.blue,       name = "Mts" },
      cts   = { icon = "●", color = c.blue,       name = "Cts" },
      tsx   = { icon = "●", color = c.blue,       name = "Tsx" },
      py    = { icon = "●", color = c.blue,       name = "Py" },
      pyw   = { icon = "●", color = c.blue,       name = "Pyw" },
      rs    = { icon = "●", color = c.number,     name = "Rs" },
      go    = { icon = "●", color = c.cyan_bright,name = "Go" },
      c     = { icon = "●", color = c.blue,       name = "C" },
      h     = { icon = "●", color = c.blue,       name = "H" },
      cpp   = { icon = "●", color = c.func,       name = "Cpp" },
      cc    = { icon = "●", color = c.func,       name = "Cc" },
      cxx   = { icon = "●", color = c.func,       name = "Cxx" },
      hpp   = { icon = "●", color = c.func,       name = "Hpp" },
      cs    = { icon = "●", color = c.func,       name = "Cs" },
      java  = { icon = "●", color = c.red,        name = "Java" },
      rb    = { icon = "●", color = c.red,        name = "Rb" },
      php   = { icon = "●", color = c.fg_muted,   name = "Php" },
      swift = { icon = "●", color = c.number,     name = "Swift" },
      kt    = { icon = "●", color = c.func,       name = "Kt" },
      kts   = { icon = "●", color = c.func,       name = "Kts" },
      dart  = { icon = "●", color = c.blue,       name = "Dart" },
      zig   = { icon = "●", color = c.yellow,     name = "Zig" },
      -- web
      html  = { icon = "●", color = c.red,        name = "Html" },
      htm   = { icon = "●", color = c.red,        name = "Htm" },
      css   = { icon = "●", color = c.type,       name = "Css" },
      scss  = { icon = "●", color = c.type,       name = "Scss" },
      sass  = { icon = "●", color = c.type,       name = "Sass" },
      less  = { icon = "●", color = c.type,       name = "Less" },
      -- shell
      sh    = { icon = "●", color = c.green,      name = "Sh" },
      bash  = { icon = "●", color = c.green,      name = "Bash" },
      zsh   = { icon = "●", color = c.green,      name = "Zsh" },
      fish  = { icon = "●", color = c.green,      name = "Fish" },
      -- config / data
      json  = { icon = "◆", color = c.green,      name = "Json" },
      jsonc = { icon = "◆", color = c.green,      name = "Jsonc" },
      yaml  = { icon = "◆", color = c.green,      name = "Yaml" },
      yml   = { icon = "◆", color = c.green,      name = "Yml" },
      toml  = { icon = "◆", color = c.green,      name = "Toml" },
      xml   = { icon = "◆", color = c.red,        name = "Xml" },
      env   = { icon = "◆", color = c.yellow,     name = "Env" },
      lock  = { icon = "◆", color = c.fg_subtle,  name = "Lock" },
      -- archives
      zip   = { icon = "◆", color = c.yellow,     name = "Zip" },
      gz    = { icon = "◆", color = c.yellow,     name = "Gz" },
      tar   = { icon = "◆", color = c.yellow,     name = "Tar" },
      xz    = { icon = "◆", color = c.yellow,     name = "Xz" },
      bz2   = { icon = "◆", color = c.yellow,     name = "Bz2" },
      rar   = { icon = "◆", color = c.yellow,     name = "Rar" },
      -- text / docs
      md    = { icon = "▪", color = c.cyan_bright, name = "Md" },
      mdx   = { icon = "▪", color = c.cyan_bright, name = "Mdx" },
      txt   = { icon = "▪", color = c.fg_muted,   name = "Txt" },
      pdf   = { icon = "▪", color = c.red,        name = "Pdf" },
      -- images
      png   = { icon = "▪", color = c.type,       name = "Png" },
      jpg   = { icon = "▪", color = c.type,       name = "Jpg" },
      jpeg  = { icon = "▪", color = c.type,       name = "Jpeg" },
      gif   = { icon = "▪", color = c.type,       name = "Gif" },
      svg   = { icon = "▪", color = c.type,       name = "Svg" },
      ico   = { icon = "▪", color = c.type,       name = "Ico" },
      webp  = { icon = "▪", color = c.type,       name = "Webp" },
    },
    override = {
      [".gitignore"]          = { icon = "◆", color = c.red,        name = "GitIgnore" },
      [".gitattributes"]      = { icon = "◆", color = c.red,        name = "GitAttributes" },
      [".gitconfig"]          = { icon = "◆", color = c.red,        name = "GitConfig" },
      [".env"]                = { icon = "◆", color = c.yellow,     name = "Env" },
      [".env.local"]          = { icon = "◆", color = c.yellow,     name = "EnvLocal" },
      ["Dockerfile"]          = { icon = "◆", color = c.blue,       name = "Dockerfile" },
      ["docker-compose.yml"]  = { icon = "◆", color = c.blue,       name = "DockerCompose" },
      ["docker-compose.yaml"] = { icon = "◆", color = c.blue,       name = "DockerCompose" },
      ["Makefile"]            = { icon = "◆", color = c.green,      name = "Makefile" },
      ["package.json"]        = { icon = "◆", color = c.green,      name = "PackageJson" },
      ["package-lock.json"]   = { icon = "◆", color = c.fg_subtle,  name = "PackageLock" },
      ["yarn.lock"]           = { icon = "◆", color = c.fg_subtle,  name = "YarnLock" },
      ["tsconfig.json"]       = { icon = "◆", color = c.blue,       name = "Tsconfig" },
      ["Cargo.toml"]          = { icon = "◆", color = c.number,     name = "Cargo" },
      ["README.md"]           = { icon = "▪", color = c.cyan_bright, name = "Readme" },
      ["LICENSE"]             = { icon = "▪", color = c.fg_muted,   name = "License" },
    },
  })
end
