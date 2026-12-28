# Kennedy Approach - Zmienne i funkcje

## Zmienne w K.PRG

### Akumulatory (16-bit)
| Adres | Opis |
|-------|------|
| $862C-$862D | Wartość min (2 bajty) |
| $862E-$862F | Wartość max (2 bajty) |
| $8630-$8631 | Akumulator główny (2 bajty) |
| $8632-$8633 | Akumulator pomocniczy (2 bajty) |
| $8634-$8635 | Rejestr czasowy (2 bajty) |

### Indeksy
| Adres | Opis |
|-------|------|
| $8652 | Indeks X zapisany |
| $8653 | Indeks Y zapisany |

### Flagi
| Adres | Opis |
|-------|------|
| $8654 | Flaga |
| $8656 | Flaga |
| $8657 | Flaga |
| $865A | Flaga |
| $865B | Flaga |

### Adresy
| Adres | Opis |
|-------|------|
| $8658 | Baza adresu |
| $8659 | Limit |

### Tabele
| Adres | Opis |
|-------|------|
| $8660-$8661 | Tabela danych (2 bajty) |
| $8662-$8663 | Tabela danych (2 bajty) |

## Stałe w K.PRG

| Adres | Opis |
|-------|------|
| $8BF9-$8BFD | Tabela stałych (5 bajtów) |
| $8BFE-$8C01 | Tabela stałych (4 bajty) |
| $8C01-$8C02 | Tabela stałych (2 bajty) |

## Funkcje w K.PRG

### Entry Point
| Adres | Opis |
|-------|------|
| $86E0 | JMP $2300 - entry point |

### Operacje na tabelach
| Adres | Opis |
|-------|------|
| $86E3 | Kopiowanie z tabeli |
| $86FD | Zapisywanie do tabeli |
| $8717 | Inicjalizacja tablicy |

### Operacje arytmetyczne (16-bit)
| Adres | Opis |
|-------|------|
| $8726 | Dodawanie 16-bit |
| $8733 | Odejmowanie 16-bit |
| $8749 | Korekcja adresu |
| $8755 | Dodawanie z tabelą |
| $876C | Odejmowanie od tabeli |
| $8783 | Przypisanie z tabelą |
| $8793 | Ustawienie wartości |
| $87A5 | Zerowanie wartości |
| $87B0 | Dodawanie do akumulatora |
| $87C6 | Odejmowanie od akumulatora |
| $87DC | Mnożenie przez przesunięcie |
| $881D | Przesunięcie w prawo |
| $882B | Przesunięcie w prawo (LSR) |
| $8835 | Przesunięcie w lewo (ASL) |
| $883F | Negacja 16-bit |
| $8851 | Negacja akumulatora |
| $8863 | Ustawienie wartości 16-bit |
| $886E | Ustawienie wartości 16-bit ze znakiem |
| $887F | Ustawienie wartości 16-bit (Y→X) |
| $8889 | Obliczanie indeksu * 9 + 1 |
| $888F | Obliczanie indeksu * 9 + 1 |
| $89E5 | Inkrementacja 16-bit |
| $89EE | Dekrementacja 16-bit |
| $89FA | Kopiowanie 16-bit |

### Operacje na pamięci
| Adres | Opis |
|-------|------|
| $88F7 | Odczyt bajtu z adresu |
| $8909 | Zapis bajtu do adresu |
| $8916 | Odczyt 16-bit z adresu |
| $891F | Zapis 16-bit do adresu |
| $8A09 | Zapis 16-bit przez adres |
| $8A1C | Odczyt 16-bit przez adres |

### Operacje logiczne
| Adres | Opis |
|-------|------|
| $8B40 | AND z akumulatorem |
| $8B65 | AND z wartością |
| $8B71 | AND z akumulatorem 2 |
| $8B86 | OR z akumulatorem |
| $8B8D | XOR z akumulatorem |

### Porównania
| Adres | Opis |
|-------|------|
| $8934 | Porównanie wartości |
| $8978 | Porównanie wartości (2) |
| $8B2A | Porównanie z limitem |

### Inicjalizacja
| Adres | Opis |
|-------|------|
| $8B45 | Inicjalizacja |
| $8B94 | Główna pętla |

### Inne
| Adres | Opis |
|-------|------|
| $8B1D | Ustawienie adresu |
| $8B4A | Wymiana wartości |
| $8BDB | Zapis indeksu |
| $8C03 | Ustawienie indeksu |
| $8C0B | Zapis wartości do $02FE/$02FF |
| $8C17 | Zerowanie $02A7-$02AB |
| $8C50 | Konwersja na BCD |
| $8C53 | Zapis wyniku |
| $89A8 | Odczyt z tabeli $DC00 |
| $89CE | Odczyt bitu z tabeli $DC00 |
| $8A2F | Inicjalizacja tablicy 2D |
