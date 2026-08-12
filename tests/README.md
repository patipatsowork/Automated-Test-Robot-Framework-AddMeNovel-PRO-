# Robot Framework Test Suite — AddMeNovel PRO

## ติดตั้ง Dependencies

```powershell
cd c:\Users\USER\.gemini\antigravity\scratch\novel2audio-app\tests
pip install -r requirements.txt
```

> ตรวจสอบว่า **ChromeDriver** ถูกติดตั้งและ version ตรงกับ Chrome ที่ใช้
> ดาวน์โหลดได้ที่: https://googlechromelabs.github.io/chrome-for-testing/

---

## โครงสร้างไฟล์

```
tests/
├── __init__.robot              ← เริ่ม/หยุด server อัตโนมัติ
├── requirements.txt
├── README.md
├── resources/
│   ├── common.resource         ← Variables และ utilities ที่ใช้ร่วมกัน
│   ├── api_keywords.resource   ← Keywords สำหรับ API tests
│   └── ui_keywords.resource    ← Keywords สำหรับ UI tests
├── api/
│   ├── test_tts_api.robot       ← ทดสอบ /api/tts (9 TCs)
│   ├── test_translate_api.robot ← ทดสอบ /api/translate (9 TCs)
│   └── test_server_errors.robot ← ทดสอบ error handling (7 TCs)
├── ui/
│   ├── test_glossary.robot      ← ทดสอบ Glossary modal (10 TCs)
│   ├── test_text_input.robot    ← ทดสอบ textarea + counter (13 TCs)
│   ├── test_settings.robot      ← ทดสอบ Settings modal (11 TCs)
│   ├── test_speed_control.robot ← ทดสอบ speed slider (14 TCs)
│   └── test_main_pipeline.robot ← ทดสอบ main pipeline (11 TCs)
└── unit_logic/
    ├── test_escape_html.robot   ← ทดสอบ escapeHtml() (10 TCs)
    ├── test_apply_glossary.robot← ทดสอบ applyGlossary() (10 TCs)
    └── test_escape_regex.robot  ← ทดสอบ escapeRegExp() (13 TCs)
```

**รวมทั้งหมด: ~117 Test Cases**

---

## วิธี Run Tests

### Run ทั้งหมด (แนะนำ)
```powershell
# จาก root ของโปรเจกต์
robot --outputdir results tests/
```

### Run เฉพาะ API Tests (ไม่ต้องเปิด browser)
```powershell
robot --outputdir results tests/api/
```

### Run เฉพาะ UI Tests
```powershell
robot --outputdir results tests/ui/
```

### Run เฉพาะ Unit Logic Tests
```powershell
robot --outputdir results tests/unit_logic/
```

### Run โดยกรอง Tags
```powershell
# Run เฉพาะ smoke tests
robot --outputdir results --include smoke tests/

# ข้าม integration tests (ที่ต้องใช้ internet + Google TTS จริง)
robot --outputdir results --exclude integration tests/
```

### Run แล้วดู Report
```powershell
robot --outputdir results tests/
# ดู results/report.html ใน browser
start results\report.html
```

---

## Tags ที่ใช้

| Tag | ความหมาย |
|-----|----------|
| `smoke` | Test หลักที่ต้องผ่านก่อน |
| `api` | API tests (RequestsLibrary) |
| `ui` | UI tests (SeleniumLibrary) |
| `unit` | Unit logic tests (Execute JavaScript) |
| `integration` | ต้องใช้ internet + Google TTS/Translate จริง |
| `negative` | Negative test cases (error scenarios) |
| `cors` | ทดสอบ CORS headers |

---

## หมายเหตุ

- Test Suite จะเริ่ม server ให้อัตโนมัติ ถ้า server ยังไม่ได้ run อยู่
- ถ้า `Start_App.bat` รันอยู่แล้ว ก็สามารถ run tests ได้ทันทีโดยไม่ต้องหยุด
- Tests ที่มี tag `integration` ต้องการการเชื่อมต่ออินเทอร์เน็ต เพราะต้องใช้ Google TTS/Translate จริง
- ใช้ `--exclude integration` เพื่อข้าม tests เหล่านี้ในกรณีทดสอบแบบ offline
