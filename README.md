# Lucid SAR
a parabolic SAR indicator, written in Pine Script by Casey Bowman, based on section II of J. Welles Wilder, Jr.'s book “New Concepts in Technical Trading Systems” (1978) 

For more information, see [Lucid SAR](https://www.tradingview.com/script/OkACQQgL-Lucid-SAR/)

## Build for TradingView

Convert Pine Script files with imports into standalone files:

```bash
# Run everything
./bin/import_files.sh all

# Or step by step
./bin/import_files.sh install    # Install Rust (once)
./bin/import_files.sh build      # Build tool
./bin/import_files.sh process    # Create files
```

Output files go to `target/` folder. Copy them to TradingView Pine Editor.cid SAR
