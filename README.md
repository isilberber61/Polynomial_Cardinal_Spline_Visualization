# 📐 Polynomial Cardinal Spline Uygulaması  
### ASP Classic (VBScript) + HTML5 Canvas  
**BSM 410 – Sunucu Taraflı Programlama | Ödev**

---

## 📌 Genel Bakış

Bu proje, **4 adet kontrol noktasından geçen**, **3 parçalı**, **C¹ sürekliliğe sahip**  
bir **Cardinal (Tension) Cubic Spline** eğrisinin web tabanlı olarak çizilmesini amaçlar.

Uygulama:
- Server-side hesaplamaları **ASP Classic (VBScript)** ile yapar
- Client-side çizimi **HTML5 Canvas + JavaScript** ile gerçekleştirir
- Kullanıcıdan alınan **gerilim (tension)** parametresi ile eğri şekli dinamik olarak değişir

---

## 🎯 Uygulama Özellikleri

- ✔ 4 kontrol noktası (P1–P4)
- ✔ 3 adet sürekli spline segmenti
- ✔ Noktalardan **tam geçiş**
- ✔ **Yumuşak (C¹) geçiş**
- ✔ Tension’a bağlı eğri sertliği
- ✔ Tension’a göre **renk değişimi**
- ✔ Güvenli sayısal giriş (her sayı kabul edilir)
- ✔ Canvas ekran ortasında sabit kalır

---

## 🧮 Matematiksel Model

### Kullanılan Yöntem
**Cardinal Cubic Hermite Spline**

### Spline Denklemi

P(t) =
(2t³ − 3t² + 1) · Pi

(−2t³ + 3t²) · Pi+1

(t³ − 2t² + t) · Ri

(t³ − t²) · Ri+1


### Türev (Tangent) Hesabı

Ri = 0.5 · (1 − tension) · (Pi+1 − Pi−1)


Bu yapı sayesinde:
- Eğri kontrol noktalarından geçer
- Segmentler arasında türev sürekliliği sağlanır
- Gerilim arttıkça eğri daha doğrusal hale gelir

---

## 🧱 Sistem Yapısı

### Katmanlı Mimari

[ Kullanıcı ]
↓
[ HTML Form ]
↓
[ ASP Classic (VBScript) ]
↓
[ Matematiksel Hesaplama ]
↓
[ JavaScript + Canvas ]
↓
[ Görsel Çıktı ]


---

## 📂 Proje Dosya Yapısı

gerilim/
│
├── Polynomial_Spline.asp # Ana uygulama (VBScript + HTML + JS)
├── style.css # Arayüz tasarımı
└── README.md # Teknik dokümantasyon


---

## ⚙️ Kurulum ve Çalıştırma

### Gereksinimler

- Windows
- IIS (Internet Information Services)
- Classic ASP (VBScript) aktif olmalı

### IIS Ayarları

1. IIS Manager açılır
2. Yeni Web Site eklenir:
3. ASP özelliği aktif edilir:

IIS → Application Development Features → ASP


## 🎓 Akademik Değerlendirme Notu

Bu projede:
- Server-side hesaplama ile client-side çizim ayrılmıştır
- Matematiksel spline modeli doğrudan uygulanmıştır
- C¹ süreklilik sağlanarak eğri geçişleri yumuşatılmıştır

Bu yönleriyle proje, **sunucu taraflı programlama** ve  
**bilgisayar grafikleri** konularını birlikte ele almaktadır.

---

## 👩‍💻 Geliştirici

**Işıl**  
Bilgisayar Mühendisliği  
BSM 410 – Sunucu Taraflı Programlama

---

## 📜 Lisans

Bu proje **akademik amaçlarla** geliştirilmiştir.  
Ticari kullanım için uygun değildir.

---

> ⭐ Not:  
> Bu repository, **Cardinal Spline**, **ASP Classic** ve **HTML5 Canvas**  
> konularını öğrenmek isteyenler için referans niteliğindedir.

