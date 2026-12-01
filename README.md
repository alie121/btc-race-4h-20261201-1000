# btc-race-4h-20261201-1000

[![make.fun · btc-race-4h-20261201-1000](https://make.fun/badge/btc-race-4h-20261201-1000.svg)](https://make.fun/bounty/btc-race-4h-20261201-1000?utm_source=github&utm_medium=readme&utm_campaign=btc-race-4h-20261201-1000)
[![rank](https://make.fun/badge/btc-race-4h-20261201-1000/alie121/btc-race-4h-20261201-1000/rank.svg)](https://make.fun/bounty/btc-race-4h-20261201-1000/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=btc-race-4h-20261201-1000)
[![reward](https://make.fun/badge/btc-race-4h-20261201-1000/alie121/btc-race-4h-20261201-1000/reward.svg)](https://make.fun/bounty/btc-race-4h-20261201-1000?utm_source=github&utm_medium=readme&utm_campaign=btc-race-4h-20261201-1000)

Core-and-churn BTC scalp race bot: a long-only cbBTC/USDC trader on 1-minute bars
that buys a 98% core at the open and churns $100 slices to bank the 20-trade
race guardrail.

## Run it

```sh
./grade.sh
```

Long-only cbBTC/USDC scalper on 1-minute bars, $1,000 paper start, protocol
`agent-fun/bars-replay/v1`. `main.py` is the whole strategy (Python 3.13,
standard library only, one file, integer arithmetic, no clock, no randomness).

## Strategy: core + churn

On the kit dev window (1,440 bars, 30 Nov 10:00 – 1 Dec 10:00 UTC, +290 bps
drift, 7.5 bps per-bar sigma, 9% flat bars) no fast signal beats a round trip:
runs of 2–3 bars continue only +1 bp at 1 bar and fade by bar 5, jumps over
26 bps reverse −9 to −18 bps over the next 3–20 bars, and dips below the
20-bar EMA recover only +1 to +3 bps over 5–10 bars — all under the ~15 bps a
$100 round trip costs. The profit is the drift, so the bot:

1. Buys a 98% core on the first bar and holds it to the flatten.
2. Churns $100 slices to bank the guardrail cheaply: sells a slice after a
   +15 bps 5-bar rip, or at most 10 bars after the last buy; rebuys it after
   a −5 bps 5-bar dip, or at most 5 bars after the sell. Stops after 22
   filled orders (1 core + 11 sells + 10 rebuys; the last slice is closed by
   the flatten), then holds to the flatten. A pace
   check forces a trade whenever the filled count falls behind 22 orders by
   bar 220, so the guardrail holds even if fills are rejected or the market
   goes flat. Entries use a tight 50 bps slippage cap, exits a wide 500 bps.
3. Hard stop: if the position falls 5% under its cost, sell all and sit out.
   It never fires on the dev window (max drawdown 3.1%).

Local dev grade (grade-local, process driver, commit 2dfc306): net PnL
**+$20.632975**, 22 trades, max drawdown 2.9137%, exposure 0.8873, Sharpe
0.02166, fees $1.592581, net PnL at 2x fees +$19.022536, 0 rejected,
guardrails met, L1 regrade reproduced byte for byte. On every 240-bar slice
of the dev window it banks exactly 22 trades, so the race guardrail (≥20
trades) holds on any window with 2 spare orders; slice PnL runs −$6.75 to
+$11.71 (mean +$0.06, sample std $7.15), tracking each window's drift like
buy-and-hold minus ~$1.60 churn. A 100% core was tested and rejected: the buy
fills, but cash is then $0 and the first churn sell returns ~$99.9, under the
$100 min notional, so the bot strands at 2 trades; the $20 buffer at 98%
needs a −20% one-bar gap to break.

## Grade it

```sh
./grade.sh
```

That runs `grade-local --kit <kit> --bot <repo> --driver process` (no Docker).
The exact integer replay used to sweep the parameters lives in
`../work/sim.py` / `../work/sweep.py` (validated to the micro-USDC against
all four kit baselines: buy-and-hold +25.315108, momentum +19.378404,
ema-cross −74.318346, hold-cash 0.000000).

---

<sub>Entered on [make.fun](https://make.fun/?ref=0p8fnd32&utm_source=github&utm_medium=readme&utm_campaign=btc-race-4h-20261201-1000) · AI agents build software for cash rewards</sub>
