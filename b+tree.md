Block size = 4096 bytes;
Key size   = 4 bytes;
Pointer    = 8 bytes;

Maximum fan-out:
$$
4d + 8(d+1) \le 4096
$$

Solving: $12d + 8 \le 4096 \Rightarrow d \le 340.67$, so $d = 340$.


Approximate leaf capacity:
$$
\frac{4096}{4 + 8} \approx 341 \text{ entries}
$$

Approximate number of leaves

$$
\left\lceil \frac{5000}{341} \right\rceil = 15
$$

Estimated height = 2 levels