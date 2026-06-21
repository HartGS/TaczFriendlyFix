# TACZ Friendly Fire Fix

A Minecraft Forge mod for 1.20.1. Prevents TACZ (Timeless and Classics Zero) bullets from affecting same-team players: **no damage, no penetration consumed, no ignite**.

## Behavior

| Scenario | Result |
|----------|--------|
| Same team | Bullet passes through, no damage |
| Different team | Normal hit |
| Same team, friendly fire ON | Still no damage (intentional) |

## Dependency

| Dependency | Version |
|------------|---------|
| Forge | 47.x |
| Minecraft | 1.20.1 |
| TACZ (Timeless and Classics Zero) | 1.0+ |

## Build

### Prerequisites
- JDK 17+
- Deobfuscated TACZ jar and classpath (SRG mapped)

### Using build.ps1 (PowerShell)
```powershell
.\build.ps1 -Javac "path\to\javac.exe" -TaczBase "path\to\tacz_merge" -DeployDir "path\to\mods"
```

### Using compile.bat (CMD)
```cmd
set JAVAC=path\to\javac.exe
set TACZ_BASE=path\to\tacz_merge
compile.bat
```

Configure `JAVAC` and `TACZ_BASE` environment variables or edit the scripts directly.

## File Structure

```
TaczFriendlyFix/
├── .gitignore
├── README.md
├── build.ps1                    # PowerShell build script
├── compile.bat                  # CMD compile script
├── manifest.txt                 # JAR Manifest template
├── pack.mcmeta                  # Resource pack metadata
├── src_files.txt                # Source file list
├── tacz_friendly_fix.mixins.json # Mixin configuration
├── META-INF/
│   └── mods.toml                # Mod metadata (modId: tacz_friendly_fix)
└── merged_src/com/taczfriendlyfix/
    ├── TaczFriendlyFix.java         # @Mod entry point
    └── mixin/EntityUtilMixin.java   # Mixin: filters same-team entities
```

## License

All Rights Reserved.
