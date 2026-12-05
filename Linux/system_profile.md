# System Profile

## System Information

| Component | Specification |
|---|---|
| Operating system | Ubuntu 24.04.5 LTS (Noble Numbat) on WSL2 |
| Kernel | Linux 6.18.58.1-microsoft-standard-WSL2, x86_64 |

## CPU Information

| Component | Specification |
|---|---|
| CPU model | 12th Gen Intel Core i3-1215U |
| CPU cores | 4 physical cores; 8 logical CPUs |

## Memory Information

| Component | Specification |
|---|---|
| Installed host RAM | 7.7 GiB (Windows-reported) |
| WSL RAM | 3.7 GiB total; 3.3 GiB available in the sampled reading |
| WSL swap | 1.0 GiB total |

## Storage Information

| Component | Specification |
|---|---|
| Primary physical storage | 512 GB NVMe SSD, model NVMe P41PL NVMe SOLIDIGM (Windows-reported) |
| Windows C: volume | 162 GB total; 142 GB used; 21 GB available (captured sample) |
| Windows D: volume | 293 GB total; 14 GB used; 280 GB available (captured sample) |

Memory and volume usage are readings from the time recorded and can change. The physical SSD model and media type were read from Windows device information; WSL itself presents virtualized storage devices.

## Binary Number Representation

### Decimal 75 to binary using repeated division by 2

Divide by 2 repeatedly and record each remainder:

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Read the remainders from bottom to top: **75₁₀ = 1001011₂**.

### Binary 110101 to decimal using positional weights

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|---|---:|---:|---:|---:|---:|---:|
| Position weight | 2⁵ = 32 | 2⁴ = 16 | 2³ = 8 | 2² = 4 | 2¹ = 2 | 2⁰ = 1 |
| Contribution | 32 | 16 | 0 | 4 | 0 | 1 |

Add the contributions: **32 + 16 + 0 + 4 + 0 + 1 = 53**, so **110101₂ = 53₁₀**.

### Why computers use binary

Computers use binary because electronic circuits can reliably represent two states, on (1) and off (0).
