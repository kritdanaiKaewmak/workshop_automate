# Robot Framework Test Automation

โปรเจคสำหรับทดสอบอัตโนมัติ (Test Automation) ด้วย [Robot Framework](https://robotframework.org/) และ SeleniumLibrary

## Link

https://drive.google.com/drive/folders/1bYzKZ_U6fYBkphD1Gj8ncsxwMEKM6WaU?usp=sharing

## 📚 Library ที่ใช้ในโปรเจค

| Library           | ประเภท   | คำอธิบาย                                              |
| ----------------- | -------- | ----------------------------------------------------- |
| `SeleniumLibrary` | External | ควบคุมเว็บเบราว์เซอร์สำหรับทดสอบเว็บแอปพลิเคชัน       |
| `Collections`     | Standard | จัดการ List และ Dictionary                            |
| `String`          | Standard | จัดการข้อความ (String)                                |
| `DateTime`        | Standard | จัดการวันที่และเวลา                                   |
| `BuiltIn`         | Standard | Keyword พื้นฐานของ Robot Framework (โหลดให้อัตโนมัติ) |
| `OperatingSystem` | Standard | จัดการไฟล์ โฟลเดอร์ และคำสั่งของระบบปฏิบัติการ        |

> **หมายเหตุ:** `Collections`, `String`, `DateTime`, `BuiltIn` และ `OperatingSystem` เป็น Standard Library ที่มาพร้อมกับ `robotframework` อยู่แล้ว ไม่ต้องติดตั้งเพิ่ม มีเพียง `SeleniumLibrary` เท่านั้นที่ต้องติดตั้งแยก

## ✅ สิ่งที่ต้องเตรียม (Prerequisites)

- [Python](https://www.python.org/downloads/) 3.8 ขึ้นไป (ตอนติดตั้งบน Windows ให้ติ๊ก **Add Python to PATH**)
- `pip` (มาพร้อมกับ Python)
- เว็บเบราว์เซอร์ เช่น Google Chrome, Firefox หรือ Microsoft Edge
- [Visual Studio Code](https://code.visualstudio.com/) (แนะนำ) พร้อม Extension **Robot Framework Language Server**

ตรวจสอบเวอร์ชัน:

```bash
python --version
pip --version
```

## 🚀 การติดตั้ง

### 1. Clone โปรเจค

```bash
git clone https://github.com/<your-username>/<your-repository>.git
cd <your-repository>
```

### 2. สร้าง Virtual Environment (แนะนำ)

**Windows**

```bash
python -m venv venv
venv\Scripts\activate
```

**macOS / Linux**

```bash
python3 -m venv venv
source venv/bin/activate
```

### 3. ติดตั้ง Library ทั้งหมดจาก requirements.txt

```bash
pip install -r requirements.txt
```

### 4. ตรวจสอบการติดตั้ง

```bash
robot --version
pip list
```

ควรเห็น `robotframework` และ `robotframework-seleniumlibrary` อยู่ในรายการ

## 📦 ติดตั้งแบบแยกทีละ Library (ทางเลือก)

```bash
pip install robotframework
pip install robotframework-seleniumlibrary
```

## 🌐 WebDriver

Selenium 4.6 ขึ้นไปมี **Selenium Manager** ช่วยดาวน์โหลด WebDriver (ChromeDriver, GeckoDriver ฯลฯ) ให้อัตโนมัติ จึงไม่จำเป็นต้องติดตั้งเอง เพียงแค่ติดตั้งเบราว์เซอร์ไว้ในเครื่อง

หากใช้งานไม่ได้ (เช่น เครื่องไม่มีอินเทอร์เน็ต) ให้ดาวน์โหลด Driver เองและเพิ่มใน `PATH`:

- Chrome: https://googlechromelabs.github.io/chrome-for-testing/
- Firefox: https://github.com/mozilla/geckodriver/releases
- Edge: https://developer.microsoft.com/microsoft-edge/tools/webdriver/

## 📝 ตัวอย่าง Settings ใน Test Case

```robotframework
*** Settings ***
Library    SeleniumLibrary
Library    Collections
Library    String
Library    DateTime
Library    BuiltIn
Library    OperatingSystem
```

## ▶️ การรันเทสต์

รันทุกไฟล์ในโฟลเดอร์ `tests`:

```bash
robot tests/
```

รันเฉพาะไฟล์:

```bash
robot tests/example.robot
```

รันเฉพาะ Test Case ตามชื่อ:

```bash
robot --test "ชื่อ Test Case" tests/
```

รันตาม Tag:

```bash
robot --include smoke tests/
```

กำหนดโฟลเดอร์เก็บผลลัพธ์:

```bash
robot --outputdir results tests/
```

## 📊 ผลลัพธ์การทดสอบ

หลังรันเสร็จจะได้ไฟล์ดังนี้

| ไฟล์          | คำอธิบาย                  |
| ------------- | ------------------------- |
| `report.html` | รายงานสรุปผลการทดสอบ      |
| `log.html`    | Log รายละเอียดทุก Keyword |
| `output.xml`  | ข้อมูลผลลัพธ์รูปแบบ XML   |

## 📁 โครงสร้างโปรเจค (ตัวอย่าง)

```
.
├── README.md
├── requirements.txt
├── .gitignore
├── tests/
│   └── example.robot
├── resources/
│   └── common.resource
└── results/
```

## 🛠️ แก้ไขปัญหาเบื้องต้น (Troubleshooting)

| ปัญหา                                          | วิธีแก้                                                                                              |
| ---------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| `'robot' is not recognized`                    | ตรวจสอบว่า Activate venv แล้ว หรือเพิ่ม Python Scripts ใน `PATH`                                     |
| `ImportError: No module named SeleniumLibrary` | รัน `pip install -r requirements.txt` ใหม่ใน venv ที่ใช้งานอยู่                                      |
| SeleniumLibrary ขึ้นขีดเส้นใต้สีแดงใน VS Code  | เลือก Python Interpreter ของ venv (`Ctrl+Shift+P` → _Python: Select Interpreter_) แล้วรีโหลด VS Code |
| เปิดเบราว์เซอร์ไม่ได้ / Driver ไม่ตรงเวอร์ชัน  | อัปเดตเบราว์เซอร์ และ `pip install --upgrade selenium`                                               |

## 🔄 อัปเดต Library

```bash
pip install --upgrade -r requirements.txt
```

บันทึกเวอร์ชันที่ใช้อยู่ปัจจุบัน (ถ้าต้องการ lock เวอร์ชัน):

```bash
pip freeze > requirements.txt
```

## 🤝 การมีส่วนร่วม

1. Fork โปรเจค
2. สร้าง Branch ใหม่ (`git checkout -b feature/my-feature`)
3. Commit การเปลี่ยนแปลง (`git commit -m "Add my feature"`)
4. Push ขึ้น Branch (`git push origin feature/my-feature`)
5. เปิด Pull Request

## 📄 License

โปรเจคนี้เผยแพร่ภายใต้ [MIT License](LICENSE)
