# Tinh tay 13 x 11, W = 4

| cnt | mplier | mplier[0] | mcand     | acc truoc | acc sau |
|-----|--------|-----------|-----------|-----------|---------|
| 0   | 1011   | 1         | 0000 1101 | 0000 0000 | 00001101|
| 1   | 0101   | 1         | 00011010  | 00001101  | 00100111|
| 2   | 0010   | 0         | 00110100  | 00100111  | 00100111|
| 3   | 0001   | 1         | 01101000  | 00100111  | 10001111|

Ket qua p = 143
mcand cần 8 bit vì ở cnt = 3, mcand = 0110 1000 (104), cần nhiều hơn 4 bit.
cnt cần 2 bit với W = 4; cần 4 bit với W = 16.
## Doi chieu dang song 3 x 0x8001, W = 16

- Canh len nhan yeu cau (req_valid = req_ready = 1): 925 ns
- Canh len lam resp_valid len 1: 1085 ns
- So canh clock giua hai thoi diem tren: 16
- Canh len nhan yeu cau ke tiep (phep nhan thu 7): 1105 ns
- acc khi cnt = 0, cnt = 1, cnt = 15: 0x00000000, 0x00000003, 0x00000003
- p khi resp_valid = 1: 0x00018003
- Khop voi make trace tung chu ky? co
