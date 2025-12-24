# SQL Server Management Studio (SSMS) Kullanım Kılavuzu

## .SQL Dosyasını SSMS'de Açma Yöntemleri

### YÖNTEM 1: SSMS İçinden Açma (Önerilen)

1. **SSMS'i açın** ve SQL Server'a bağlanın (`الحيناوية\SQL2022`)
2. Üst menüden **File > Open > File** seçin (veya **Ctrl+O**)
3. Dosya türünü **All Files (*.*)** olarak değiştirin
4. `Database/SahibindenDB.sql` dosyasını seçin ve **Open** butonuna tıklayın
5. Script açılacak, **Execute** butonuna tıklayın (veya **F5**)

### YÖNTEM 2: Sürükle-Bırak

1. **SSMS'i açın** ve SQL Server'a bağlanın
2. Windows Explorer'da `Database/SahibindenDB.sql` dosyasını bulun
3. Dosyayı **SSMS penceresine sürükleyip bırakın**
4. Script açılacak, **Execute** butonuna tıklayın (veya **F5**)

### YÖNTEM 3: New Query ile Kopyala-Yapıştır

1. **SSMS'i açın** ve SQL Server'a bağlanın
2. Üst menüden **New Query** butonuna tıklayın (veya **Ctrl+N**)
3. Yeni bir query penceresi açılacak
4. `Database/SahibindenDB.sql` dosyasını **Notepad** veya **Visual Studio Code** ile açın
5. Tüm içeriği kopyalayın (**Ctrl+A**, sonra **Ctrl+C**)
6. SSMS'deki query penceresine yapıştırın (**Ctrl+V**)
7. **Execute** butonuna tıklayın (veya **F5**)

### YÖNTEM 4: Dosyayı SSMS ile Aç

1. Windows Explorer'da `Database/SahibindenDB.sql` dosyasına **sağ tıklayın**
2. **Open with** > **Choose another app** seçin
3. **SQL Server Management Studio** seçin (yoksa **More apps** > **Look for another app on this PC**)
4. SSMS'de dosya açılacak, **Execute** butonuna tıklayın (veya **F5**)

## ÖNEMLİ NOTLAR

- Script çalıştırmadan önce SQL Server'a bağlı olduğunuzdan emin olun
- Script'in tamamını seçip çalıştırın (Ctrl+A ile tümünü seçebilirsiniz)
- "Command(s) completed successfully" mesajını görmelisiniz
- Hata alırsanız, hata mesajını okuyun ve gerekirse script'i parça parça çalıştırın

## ALTERNATİF: Script'i Parçalara Bölme

Eğer yukarıdaki yöntemler çalışmazsa, script'i küçük parçalara bölebiliriz.





