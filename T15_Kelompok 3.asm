# Tugas T15 COA - Kasus C: Luas Segitiga
# Kailla Maya Nazifa - 103032500131
# Muhammad Trisnatama Derdiansyah - 103032500099
# Hafsahneta Fiyendri - 103032500165
# Muhammad Ghassan Denaprinsyah - 103032530012
# Register: $s0 = alas, $s1 = tinggi, $s2 = luas, $s3 = alamat string kategori

.data
identitas: .asciiz "Kailla Maya Nazifa               103032500131\nMuhammad Trisnatama Derdiansyah  103032500099\nHafsahneta Fiyendri              103032500165\nMuhammad Ghassan Denaprinsyah    103032530012\n\nUntuk keluar dari program, masukkan angka 3003 sebagai alas\n"
strAlas:   .asciiz "\nMasukkan alas   : "
strTinggi: .asciiz "Masukkan tinggi : "
strSalah:  .asciiz "Bilangan harus positif (> 0)!\n"
strLuas:   .asciiz "Luas segitiga   : "
strKat:    .asciiz "\nKategori        : "
katTinggi: .asciiz "SEGI TIGA TINGGI\n"
katSedang: .asciiz "SEGI TIGA SEDANG\n"
katRendah: .asciiz "SEGI TIGA RENDAH\n"

.text
main:
    li   $v0, 4              # tampilkan identitas dan petunjuk keluar
    la   $a0, identitas
    syscall
ulang:
    jal  MASUKAN             # baca dan periksa alas, tinggi
    jal  HITUNG              # hitung luas dan tentukan kategori
    jal  KELUARAN            # tampilkan luas dan kategori
    j    ulang

# ---------- Prosedur MASUKAN ----------
MASUKAN:
    li   $v0, 4              # perintah memasukkan alas
    la   $a0, strAlas
    syscall
    li   $v0, 5              # baca bilangan bulat
    syscall
    move $s0, $v0            # $s0 = alas
    beq  $s0, 3003, KELUAR   # alas = 3003, keluar program
    bgtz $s0, INTINGGI       # alas > 0, lanjut ke tinggi
    li   $v0, 4              # alas <= 0, tampilkan pesan
    la   $a0, strSalah
    syscall
    j    MASUKAN             # ulangi input alas
INTINGGI:
    li   $v0, 4              # perintah memasukkan tinggi
    la   $a0, strTinggi
    syscall
    li   $v0, 5
    syscall
    move $s1, $v0            # $s1 = tinggi
    bgtz $s1, KEMBALI        # tinggi > 0, input selesai
    li   $v0, 4              # tinggi <= 0, tampilkan pesan
    la   $a0, strSalah
    syscall
    j    INTINGGI            # ulangi input tinggi
KEMBALI:
    jr   $ra
KELUAR:
    li   $v0, 10             # exit
    syscall

# ---------- Prosedur HITUNG ----------
HITUNG:
    li   $t0, 0              # $t0 = hasil perkalian
    move $t1, $s1            # $t1 = pencacah (tinggi)
KALI:
    add  $t0, $t0, $s0       # hasil = hasil + alas
    addi $t1, $t1, -1        # pencacah - 1
    bgtz $t1, KALI           # ulangi selama pencacah > 0
    li   $t2, 2
    div  $t0, $t2            # hasil / 2
    mflo $s2                 # $s2 = luas (dibulatkan ke bawah)

    la   $s3, katTinggi      # alas < tinggi
    blt  $s0, $s1, SELESAI
    la   $s3, katSedang      # alas = tinggi
    beq  $s0, $s1, SELESAI
    la   $s3, katRendah      # alas > tinggi
SELESAI:
    jr   $ra

# ---------- Prosedur KELUARAN ----------
KELUARAN:
    li   $v0, 4
    la   $a0, strLuas
    syscall
    li   $v0, 1              # cetak luas (integer)
    move $a0, $s2
    syscall
    li   $v0, 4
    la   $a0, strKat
    syscall
    move $a0, $s3            # cetak kategori
    syscall
    jr   $ra
