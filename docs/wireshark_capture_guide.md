# Wireshark Capture Guide — Authorized Local Lab Only

1. Start your authorized Juice Shop container (`rabtech-lab01`) and verify `http://127.0.0.1:8080/`.
2. Open Wireshark and select the Npcap loopback adapter.
3. Start capture, browse only your local lab at `127.0.0.1:8080`, then stop capture.
4. Save the capture as `evidence/wireshark/lab01_loopback_capture.pcapng`.
5. Save genuine screenshots in this folder:
   - `01_capture_interface.png`
   - `02_http_packets.png` (display filter: `http`)
   - `03_protocol_hierarchy.png` (Statistics → Protocol Hierarchy)
6. Review `http`, `tcp`, Conversations and Protocol Hierarchy. Redact sensitive values.

Do not capture unrelated users' traffic or attempt to collect real credentials. Report credential exposure only if it is genuinely visible in the authorized lab capture. An open port alone is not proof of a vulnerability.
