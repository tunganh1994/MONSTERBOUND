# GAME DESIGN DOCUMENT (GDD)

**Status:** Draft — cần Product Owner phê duyệt theo từng phần  
**Project:** MONSTERBOUND (codename nội bộ, chưa phải tên thương mại)  
**Genre:** Monster Collecting RPG / Turn-based RPG / Adventure

## 1. High concept
Một game nhập vai phiêu lưu thu thập sinh vật trong thế giới AETHERIA (tên tạm). Người chơi khám phá các vùng đất, gặp gỡ các Eidolon (tên tạm), xây dựng đội hình và đối đầu với các thử thách, tổ chức bí ẩn và khủng hoảng đang ảnh hưởng đến thế giới.

## 2. Design pillars
- Exploration: thế giới có nhiều khu vực, bí mật, tuyến đường và điểm tương tác.
- Collection: sinh vật có bản sắc, hệ, chỉ số, kỹ năng, khả năng và tiến hóa.
- Strategy: chiến đấu theo lượt dễ tiếp cận nhưng có chiều sâu.
- Long-term progression: nhiệm vụ, thử thách vùng, giải đấu và nội dung hậu truyện.

## 3. Target platforms and mode
- Windows: keyboard/mouse, hỗ trợ controller là mục tiêu cần đánh giá.
- Android: touch-first, chỉ dùng màn hình ngang trong initial scope.
- iOS (iPhone và iPad): nền tảng phát hành chính thức, touch-first. Việc build và kiểm thử chờ môi trường macOS/Xcode. Chỉ dùng màn hình ngang (P12).
- Single-player, offline-first.
- Không có online PvP, trading, multiplayer, account service hoặc microtransactions trong initial scope.
- PvP online là hướng đã duyệt cho sau Vertical Slice, mở thử cho bạn của Product Owner trước (O1, O8). Chơi cốt truyện không bao giờ cần mạng (O2).

## 4. World and narrative
Tên thế giới AETHERIA là provisional. Tầm nhìn dài hạn gồm 4–6 vùng lớn, nhiều thị trấn, tuyến đường và khu vực khám phá. Các con số sản lượng nội dung sẽ được chốt sau khi có pipeline và ước lượng thực tế.

Khung cốt truyện:
1. Awakening — người chơi bắt đầu hành trình.
2. First Journey — khám phá vùng đầu tiên và học các hệ thống cốt lõi.
3. Hidden Network — phát hiện tổ chức đứng sau các sự kiện bất thường.
4. Regional Crisis — khủng hoảng lan rộng.
5. Final Confrontation — đối đầu trung tâm xung đột.
6. Beyond the Story — nhiệm vụ và thử thách hậu truyện.

Nhân vật, địa danh, tổ chức và nội dung phải được phát triển nguyên bản.

## 5. Creature system
Tên gọi tạm thời: **Eidolon**.

### Core data
- Stable ID, display name, description, base stats, types, abilities, learnset, evolution rules, visual references.
- Stats dự kiến: HP, Attack, Defense, Special Attack, Special Defense, Speed.
- Runtime instance có level, experience, nature, training values, individual variation, moves, ability, status và các dữ liệu cá thể cần thiết.
- Party size mục tiêu: 6; storage là hệ thống dài hạn.
- Dữ liệu loài và dữ liệu cá thể tách riêng (ADR-0006).
- Trong Vertical Slice, chỉ số chiến đấu cố định theo loài; chưa có level, experience, nature hoặc training values.

### Provisional type chart
Neutral, Flame, Aqua, Flora, Volt, Frost, Earth, Wind, Stone, Toxic, Mind, Shadow, Radiant, Spirit, Metal, Dragon.

Bảng tương khắc chưa được duyệt. Không hard-code type chart trong nhiều nơi; dùng dữ liệu có thể kiểm tra và cân bằng.

### Growth and evolution
*Dời ra sau Vertical Slice.*

- Level/experience.
- Học kỹ năng theo tiến trình.
- Tiến hóa theo điều kiện dữ liệu: level, item, nhiệm vụ, thời điểm hoặc điều kiện đặc biệt.
- Cần thiết kế chống mất dữ liệu và bảo đảm save migration khi thay đổi định nghĩa.

## 6. Battle system
Turn-based combat. Các chế độ dự kiến:
- Wild encounter
- Trainer battle
- Rival battle
- Region challenge / gym-like encounter
- Boss
- Legendary encounter
- Tournament

Double battle có thể nằm trong expansion sau khi single battle ổn định.

### Battle flow
1. Khởi tạo battle state.
2. Thu thập hành động hợp lệ.
3. Xác định thứ tự hành động.
4. Thực thi hành động và effect.
5. Kiểm tra trạng thái, kết thúc lượt/trận.
6. Phân phối kết quả và phần thưởng.

Damage formula chỉ là cấu trúc khái niệm:
`BaseDamage × Critical × Random × STAB × Type × OtherModifiers`

Công thức chính thức, thứ tự modifier, rounding và quy tắc tie-break phải được chốt trong combat specification riêng trước khi cân bằng.

### Status effects
Burn, Poison, Bad Poison, Paralysis, Sleep, Freeze, Confusion, Flinch là danh sách đề xuất; cần chốt hành vi, thời lượng, stacking và cleanse rules.

### Battle AI
Các cấp độ dự kiến:
- Basic: chọn hành động hợp lệ.
- Tactical: xét hiệu quả hệ, HP và trạng thái.
- Advanced: xét synergy, setup, switch hoặc mục tiêu chiến thuật.
AI phải gọi cùng API luật chiến đấu với người chơi.

## 7. Capture, party and inventory
- Capture là vòng lặp gameplay trọng tâm.
- Tỷ lệ thu phục phải minh bạch, kiểm thử được và cân bằng.
- Trong Vertical Slice, Capture là một hành động trong trận, chưa cần Inventory. Có thành công và thất bại.
- Phải xử lý trường hợp party đầy; cách xử lý cụ thể chốt trước khi triển khai Capture. Storage/Box là hướng nghiên cứu dài hạn, chưa thuộc Vertical Slice.
- Party tối đa dự kiến 6.
- Storage cho bộ sưu tập lớn.
- Item, currency, shop và inventory phải có giới hạn/stack rules rõ ràng.

## 8. Progression
- Region challenges: thử thách theo vùng, tương đương vai trò tiến trình huy hiệu nhưng thiết kế nguyên bản.
- League/tournament/champion là mục tiêu cuối vùng.
- Post-game: rematch, battle facility, tournament và legendary quests.
- Không cam kết số lượng vùng/sinh vật trước khi đo được năng lực sản xuất nội dung.

## 9. Quests and dialogue
- Quest types: main, side, collection, exploration, challenge.
- Dialogue có nhánh và điều kiện.
- Nội dung nên data-driven và hỗ trợ localization.
- Không dùng index mảng làm ID nhiệm vụ hoặc hội thoại.

## 10. Visual and audio direction
Đồ họa Hybrid (2D + 3D): nhân vật và sinh vật là 2D sprite (G29), cel shading, outline rõ, màu đậm, trong môi trường 3D có ánh sáng nổi bật và depth of field nhẹ (ADR-0009, ADR-0011). Luật hình ảnh chính thức: [Visual Style Guide](../art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md). Chỉ tham khảo phong cách của game khác, không dùng lại tài sản. "HD-2D" là cách gọi nội bộ, không dùng khi quảng bá.
- Người, NPC và sinh vật: cùng một phong cách, viền rõ, bóng đổ thành mảng.
- Màu nhân vật không bị nhợt nhạt dưới ánh sáng và sương của cảnh.
- Môi trường: 3D Stylized với cel shading, outline rõ và nhiều lớp chiều sâu.
- Ánh sáng và bóng đổ mang phong cách hoạt hình; nhân vật và sinh vật theo hướng Cartoon Fantasy.
- Lighting, shadow, particles, weather và depth effects có kiểm soát.
- Nhân vật có bốn hướng vẽ; đổi hướng là chuyển hình, không xoay mượt (G29).
- Khi đi, đầu, thân và mắt của nhân vật cùng hướng theo hướng di chuyển; khi dừng, giữ hướng cuối cùng và không tự nhìn về camera.
- Nhân vật: dáng mũm mĩm, ngộ nghĩnh, cao khoảng 2,5 đầu (G25).
- Camera: nhìn từ trên xuống khoảng 28°, nhân vật chính khoảng 27% chiều cao màn hình (G25).
- Battle presentation có thể dùng bố cục riêng.
- Hình chính thức hiện có: hoạt ảnh đứng và đi của Aris, hoạt ảnh đứng và nói chuyện của giáo sư Vance (G28). Hình còn lại trong game là placeholder có license phù hợp.
- Cần prototype độ rõ của nét và màu, camera, sprite sorting, shadows, post-processing và hiệu năng Android trước khi cam kết pipeline. Hiệu năng iOS được kiểm chứng riêng khi có bản build.

Âm nhạc, hiệu ứng âm thanh và hình ảnh phải nguyên bản hoặc có license phù hợp.

## 11. UX and accessibility
- UI thích ứng với nhiều tỷ lệ màn hình (từ iPad 4:3 tới điện thoại màn hình dài) và safe area trên Android và iOS.
- Có thể điều khiển bằng touch và keyboard/mouse.
- Cỡ chữ, tương phản, tốc độ text và tùy chọn giảm hiệu ứng cần được đánh giá.
- Hỗ trợ save slots và cảnh báo khi ghi đè.

## 12. Initial non-goals
- Online multiplayer / PvP / trading. (PvP làm sau Vertical Slice, ADR-0012.)
- Cloud account and live-service backend.
- Microtransactions.
- Open-world streaming quy mô lớn trước khi có benchmark.
- 500+ creature roster ngay trong vertical slice.

## 13. First vertical slice
Một khu vực nhỏ, một thị trấn hoặc điểm xuất phát, một tuyến khám phá, một NPC quest, một encounter, một battle, capture, party view và save/load.

Vòng chơi bắt buộc: Movement → NPC Interaction → Quest cơ bản → Wild Encounter → Turn-based Battle → Capture → Party Management → Save/Load.

- Capture là hành động trong trận, chưa cần Inventory.
- Sinh vật hoang dã dùng Battle AI cơ bản, chung Battle Engine với người chơi.
- Capture có xác suất thành công và thất bại, và xử lý trường hợp party đầy.
- Sinh vật dùng dữ liệu chiến đấu cố định.
- Save/load phải đúng sau khi khởi động lại game.

Dời ra sau Vertical Slice: Inventory, XP và Leveling, Evolution, Shop, Economy, Trainer AI nâng cao.

## 14. Open design questions
- Tên thương mại của game (nghiên cứu trước khi công bố), thế giới và sinh vật.
- Camera trong nhà, trong trận và ở khu vực lớn (ngoài trời theo G25).
- Quy mô bộ sưu tập sinh vật, sau khi đo được công làm asset cho mỗi con.
- Combat rules, type chart và capture formula (V6). Bản demo dùng tạm bốn hệ và công thức trong [COMBAT_SPEC](COMBAT_SPEC.md), chưa được duyệt.
- Nhân vật chính là Aris cố định, hay người chơi tự chọn tên và ngoại hình như STORY_DESIGN_GUIDE mục 3.2 (S1).
- Ngôn ngữ phát hành đầu tiên (S2).
- Target Android và iOS device tier.
- Controller support.
- Mức độ tuyến tính/tự do của thế giới.
