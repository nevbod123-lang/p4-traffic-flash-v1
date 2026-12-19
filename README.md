# P4 红绿灯 · 版本一 · 在线烧录

用浏览器给 ESP32-S3（微雪 S3-RGB-Matrix / P4）刷 **版本一** 固件。

- 固件：`2026.12.19-version-1`（★ **版本一**）
- 源码备份：`backup/版本一/`
- 右灯 = 主控（热点 `P4-Traffic` / `12345678`）
- 左灯 = 从机

与「原始版本」烧录页分开，互不影响。

## 本地测试

```bash
cd flash_web_v1
python -m http.server 8081
```

浏览器打开 `http://localhost:8081`。
