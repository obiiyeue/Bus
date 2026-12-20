--[[
    KAITUN GUI v3 - FULL SCREEN TROLL MODE (Delta Executor)
    Tác giả: MrDon

    CÁCH CHẠY:
        getgenv().Key = "a3980af4ebf18e4cda079f2a7ff1254c"
        local ok, src = pcall(function() return game:HttpGet("YOUR_SCRIPT_URL") end)
        if not ok or type(src) ~= "string" or #src < 100 then warn("HttpGet lỗi: " .. tostring(src)) return end
        local fn, err = loadstring(src)
        if not fn then warn("Lỗi cú pháp: " .. tostring(err)) return end
        fn()

    - Nhập đúng Key => hiệu ứng tự chạy ngay. Không có UI, không có nút Start/Stop.
    - Kết thúc: thoát game (script tự giải phóng mọi thứ).
    - Chỉnh nội dung chữ ở mục CONFIG.TrollTexts bên dưới (tối đa 1000 dòng).
    - Dùng cho console nếu cần debug: getgenv().KaitunTroll.Diag() / .Destroy()
]]

------------------------------------------------------------------------
-- 0. KHỞI ĐỘNG AN TOÀN + XÁC THỰC KEY
------------------------------------------------------------------------
local VERSION = "3.0.0"
local EXPECTED_KEY = "a3980af4ebf18e4cda079f2a7ff1254c"

local env = (type(getgenv) == "function" and getgenv()) or _G
local StarterGui = game:GetService("StarterGui")

local function notify(title, text, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title, Text = text, Duration = duration or 6,
        })
    end)
end

local function fatal(message)
    warn("[Kaitun GUI] " .. message)
    notify("Kaitun GUI", message, 9)
end

local function normalizeKey(value)
    if type(value) ~= "string" then
        return nil
    end
    return (string.lower((string.gsub(value, "%s+", ""))))
end

local givenKey = normalizeKey(env.Key)
if givenKey == nil then
    fatal("Chưa đặt Key. Hãy chạy getgenv().Key = \"...\" trước dòng loadstring.")
    return
end
if givenKey ~= EXPECTED_KEY then
    fatal("Key không đúng. Script không được kích hoạt.")
    return
end

if type(task) ~= "table" or type(task.wait) ~= "function" then
    fatal("Executor thiếu thư viện 'task'. Hãy cập nhật Delta lên bản mới nhất.")
    return
end

-- Chạy lại script: gỡ bản cũ trước để không bị chồng lớp
if env.KaitunTroll and type(env.KaitunTroll.Destroy) == "function" then
    pcall(env.KaitunTroll.Destroy)
end
env.KaitunTroll = nil

------------------------------------------------------------------------
-- 1. CẤU HÌNH  (sửa trực tiếp ở đây)
------------------------------------------------------------------------
local CONFIG = {
    -- Danh sách chữ Troll: thêm/xóa/sửa tùy ý, TỐI ĐA 1000 dòng (dòng thừa bị bỏ qua)
    TrollTexts = {
        "Đ* má, mày bị lag não hay gì vậy?",
        "Đ*t mẹ, nói chuyện nghe muốn tụt huyết áp.",
        "Vãi l*n, cái đầu mày để trang trí à?",
        "Não mày chắc đang nghỉ phép dài hạn.",
        "Đ* má, ngu vừa thôi cho người khác thở với.",
        "Mày nói câu nào là logic khóc câu đó.",
        "Đ*t, trình này mà cũng tự tin được à?",
        "Vãi chưởng, mày làm trò gì vậy trời?",
        "Đầu mày có vấn đề hay Wi-Fi não mất sóng?",
        "Đ* má, nghe xong muốn tắt nguồn cuộc đời.",
        "Mày đúng là cục tạ biết nói.",
        "Đ*t mẹ, pha xử lý đi vào lòng đất.",
        "Não mày chạy bằng pin hết hạn à?",
        "Vãi l*n, suy nghĩ kiểu gì kỳ cục vậy?",
        "Mày mở miệng là server tự nhiên lag.",
        "Đ* má, bớt báo đời giùm cái.",
        "Khôn thế này chắc hàng hiếm ngoài vũ trụ.",
        "Đ*t, tao phục độ lì của mày luôn.",
        "Mày là phiên bản lỗi chưa được vá.",
        "Vãi thật, một câu mà sai tận ba tầng.",
        "Đ* má, logic mày chắc đi lạc từ hôm qua.",
        "Thôi im đi, để não có thời gian khởi động.",
        "Mày làm tao muốn gửi đơn khiếu nại lên vũ trụ.",
        "Đ*t mẹ, nói ít thôi cho đời bớt khổ.",
        "Não mày đang loading hay treo luôn rồi?",
        "Vãi l*n, tự tin dữ mà kiến thức đâu?",
        "Mày đúng là trùm cuối của hội báo.",
        "Đ* má, tư duy gì mà vòng vo như mì gói.",
        "Đừng cố tỏ ra ngầu, nhìn mắc cười vãi.",
        "Mày vừa phát biểu một câu đi vào lịch sử sai lầm.",
        "Đ*t, ai cấp phép cho mày làm chuyên gia vậy?",
        "Vãi chưởng, não cá vàng còn nhớ dai hơn.",
        "Mày nói chuyện như đang test lỗi hệ thống.",
        "Đ* má, thôi đừng diễn nữa, lộ hết rồi.",
        "Đầu mày chắc chứa toàn file rác.",
        "Mày làm chuyện đơn giản cũng thành đại hội lỗi.",
        "Đ*t mẹ, cái nết này update kiểu gì?",
        "Vãi l*n, nghe mày giải thích tao càng mù.",
        "Mày là lý do người ta phát minh nút mute.",
        "Đ* má, bớt xàm lại cho không khí trong lành.",
        "Não mày chắc đang dùng bản dùng thử.",
        "Mày vừa tự biến mình thành trò hề đó.",
        "Đ*t, nói câu nào chất lượng câu đó... chất lượng thấp.",
        "Vãi thật, mày nghĩ trước khi nói được không?",
        "Đ* má, đừng để sự tự tin vượt xa năng lực.",
        "Mày đúng là cơn ác mộng của nút sửa lỗi.",
        "Đầu óc gì mà như cái chợ vỡ.",
        "Đ*t mẹ, cái pha này quê giùm luôn.",
        "Mày có thể bớt làm màu được không?",
        "Vãi l*n, kiến thức mày chắc đang trốn tìm.",
        "Đ* má, tao hết lời với cái độ ngáo này.",
        "Mày đúng là nhân tài trong ngành phá mood.",
        "Đ*t, nhìn cách mày xử lý mà tao muốn xin nghỉ.",
        "Não mày có bật chế độ máy bay không?",
        "Vãi chưởng, sai mà vẫn cãi mới tài.",
        "Đ* má, tự tin nhưng thiếu dữ liệu trầm trọng.",
        "Mày là minh chứng sống cho câu nói đừng đoán mò.",
        "Đ*t mẹ, thôi bớt làm trò con bò.",
        "Vãi l*n, cái lý lẽ nghe muốn xỉu ngang.",
        "Mày nói tiếp đi, tao đang luyện tính kiên nhẫn.",
        "Đ* má, câu này cần được đưa vào sách cảnh báo.",
        "Đầu mày chắc đang chạy phần mềm lậu.",
        "Đ*t, làm ơn đừng hành hạ logic nữa.",
        "Mày đúng là chuyên gia tạo tình huống khó đỡ.",
        "Vãi thật, có mỗi vậy cũng làm không xong.",
        "Đ* má, tao tưởng mày đùa mà hóa ra nghiêm túc.",
        "Mày có tài biến tự tin thành thảm họa.",
        "Đ*t mẹ, bớt ảo tưởng sức mạnh đi ông nội.",
        "Vãi l*n, tư duy này chắc chưa qua kiểm định.",
        "Mày làm tao nhớ câu im lặng là vàng.",
        "Đ* má, đừng để tao phải giải thích bằng hình vẽ.",
        "Não mày chắc đang chạy ở tốc độ rùa bò.",
        "Đ*t, bớt phát ngôn gây chấn động giùm.",
        "Mày là boss của mấy pha xử lý ngược đời.",
        "Vãi chưởng, câu trả lời nằm ngoài phạm vi hiểu biết.",
        "Đ* má, nhìn mày tự tin mà tao lo cho tương lai.",
        "Đ*t mẹ, đúng là hết thuốc chữa phiên bản hài.",
        "Mày nói chuyện như đang cãi nhau với từ điển.",
        "Vãi l*n, cái này mà cũng nghĩ ra được hay thật.",
        "Đ* má, bớt ngáo để đồng đội còn tập trung.",
        "Mày là chiếc loa phát thanh của sự xàm xí.",
        "Đ*t, làm gì cũng có phong cách rất... khó hiểu.",
        "Vãi thật, não mày vừa gửi tín hiệu SOS à?",
        "Đ* má, thôi đừng flex cái sai nữa.",
        "Mày có thể ngừng làm server đau đầu không?",
        "Đ*t mẹ, pha này đúng là đỉnh cao tấu hài.",
        "Vãi l*n, nghe xong tao muốn thoát khỏi thực tại.",
        "Mày đúng là nhân vật phụ chuyên phá cốt truyện.",
        "Đ* má, suy nghĩ thêm chút nữa chắc không mất phí đâu.",
        "Đ*t, mày làm tao cười mà cũng thấy mệt.",
        "Vãi chưởng, tự nhiên thấy nút mute đáng quý.",
        "Mày đúng là bản cập nhật đầy lỗi.",
        "Đ* má, cái miệng chạy nhanh hơn cái não rồi.",
        "Đ*t mẹ, thôi dừng màn trình diễn này lại.",
        "Vãi l*n, mày đang troll tao hay troll chính mình?",
        "Não mày chắc đang bảo trì không báo trước.",
        "Đ* má, chốt lại là mày xàm hết phần thiên hạ.",
        "Đ*t, xin trao giải báo nhất máy chủ hôm nay.",
        "Vãi thật, hết cứu nhưng vẫn còn rất tự tin.",
        "Đ* má, chúc mừng mày vừa phá kỷ lục khó đỡ =)))",
        "Đ* má, não mày đang chạy bản beta hả? 🤡💀",
        "Đ* má, tư duy đi lạc tận server khác rồi. 🗿🔥",
        "Đ* má, pha này đúng là đỉnh cao báo thủ. 😂🤏",
        "Đ* má, mày làm logic xin nghỉ phép luôn. 🧠❌",
        "Đ* má, nói chuyện mà RAM tao cũng muốn tràn. 🚽😭",
        "Đ* má, cái tự tin này mua ở đâu vậy? 🐒💥",
        "Đ* má, mày vừa mở khóa thành tựu ngáo cấp S. 🤣🍿",
        "Đ* má, thôi để não nghỉ giải lao đi. 🫠💢",
        "Đ* má, câu này nghe xong muốn bật chế độ mute. 🥴⚡",
        "Đ* má, mày đúng là chuyên gia tạo content bất ổn. 👺🎪",
        "Vãi l*n, não mày đang chạy bản beta hả? 🧠❌",
        "Vãi l*n, tư duy đi lạc tận server khác rồi. 🚽😭",
        "Vãi l*n, pha này đúng là đỉnh cao báo thủ. 🐒💥",
        "Vãi l*n, mày làm logic xin nghỉ phép luôn. 🤣🍿",
        "Vãi l*n, nói chuyện mà RAM tao cũng muốn tràn. 🫠💢",
        "Vãi l*n, cái tự tin này mua ở đâu vậy? 🥴⚡",
        "Vãi l*n, mày vừa mở khóa thành tựu ngáo cấp S. 👺🎪",
        "Vãi l*n, thôi để não nghỉ giải lao đi. 🤡💀",
        "Vãi l*n, câu này nghe xong muốn bật chế độ mute. 🗿🔥",
        "Vãi l*n, mày đúng là chuyên gia tạo content bất ổn. 😂🤏",
        "Trời đất ơi, não mày đang chạy bản beta hả? 🤣🍿",
        "Trời đất ơi, tư duy đi lạc tận server khác rồi. 🫠💢",
        "Trời đất ơi, pha này đúng là đỉnh cao báo thủ. 🥴⚡",
        "Trời đất ơi, mày làm logic xin nghỉ phép luôn. 👺🎪",
        "Trời đất ơi, nói chuyện mà RAM tao cũng muốn tràn. 🤡💀",
        "Trời đất ơi, cái tự tin này mua ở đâu vậy? 🗿🔥",
        "Trời đất ơi, mày vừa mở khóa thành tựu ngáo cấp S. 😂🤏",
        "Trời đất ơi, thôi để não nghỉ giải lao đi. 🧠❌",
        "Trời đất ơi, câu này nghe xong muốn bật chế độ mute. 🚽😭",
        "Trời đất ơi, mày đúng là chuyên gia tạo content bất ổn. 🐒💥",
        "Ủa alo, não mày đang chạy bản beta hả? 👺🎪",
        "Ủa alo, tư duy đi lạc tận server khác rồi. 🤡💀",
        "Ủa alo, pha này đúng là đỉnh cao báo thủ. 🗿🔥",
        "Ủa alo, mày làm logic xin nghỉ phép luôn. 😂🤏",
        "Ủa alo, nói chuyện mà RAM tao cũng muốn tràn. 🧠❌",
        "Ủa alo, cái tự tin này mua ở đâu vậy? 🚽😭",
        "Ủa alo, mày vừa mở khóa thành tựu ngáo cấp S. 🐒💥",
        "Ủa alo, thôi để não nghỉ giải lao đi. 🤣🍿",
        "Ủa alo, câu này nghe xong muốn bật chế độ mute. 🫠💢",
        "Ủa alo, mày đúng là chuyên gia tạo content bất ổn. 🥴⚡",
        "Ôi thôi, não mày đang chạy bản beta hả? 😂🤏",
        "Ôi thôi, tư duy đi lạc tận server khác rồi. 🧠❌",
        "Ôi thôi, pha này đúng là đỉnh cao báo thủ. 🚽😭",
        "Ôi thôi, mày làm logic xin nghỉ phép luôn. 🐒💥",
        "Ôi thôi, nói chuyện mà RAM tao cũng muốn tràn. 🤣🍿",
        "Ôi thôi, cái tự tin này mua ở đâu vậy? 🫠💢",
        "Ôi thôi, mày vừa mở khóa thành tựu ngáo cấp S. 🥴⚡",
        "Ôi thôi, thôi để não nghỉ giải lao đi. 👺🎪",
        "Ôi thôi, câu này nghe xong muốn bật chế độ mute. 🤡💀",
        "Ôi thôi, mày đúng là chuyên gia tạo content bất ổn. 🗿🔥",
        "Bó tay, não mày đang chạy bản beta hả? 🐒💥",
        "Bó tay, tư duy đi lạc tận server khác rồi. 🤣🍿",
        "Bó tay, pha này đúng là đỉnh cao báo thủ. 🫠💢",
        "Bó tay, mày làm logic xin nghỉ phép luôn. 🥴⚡",
        "Bó tay, nói chuyện mà RAM tao cũng muốn tràn. 👺🎪",
        "Bó tay, cái tự tin này mua ở đâu vậy? 🤡💀",
        "Bó tay, mày vừa mở khóa thành tựu ngáo cấp S. 🗿🔥",
        "Bó tay, thôi để não nghỉ giải lao đi. 😂🤏",
        "Bó tay, câu này nghe xong muốn bật chế độ mute. 🧠❌",
        "Bó tay, mày đúng là chuyên gia tạo content bất ổn. 🚽😭",
        "Xin phép nói thật, não mày đang chạy bản beta hả? 🥴⚡",
        "Xin phép nói thật, tư duy đi lạc tận server khác rồi. 👺🎪",
        "Xin phép nói thật, pha này đúng là đỉnh cao báo thủ. 🤡💀",
        "Xin phép nói thật, mày làm logic xin nghỉ phép luôn. 🗿🔥",
        "Xin phép nói thật, nói chuyện mà RAM tao cũng muốn tràn. 😂🤏",
        "Xin phép nói thật, cái tự tin này mua ở đâu vậy? 🧠❌",
        "Xin phép nói thật, mày vừa mở khóa thành tựu ngáo cấp S. 🚽😭",
        "Xin phép nói thật, thôi để não nghỉ giải lao đi. 🐒💥",
        "Xin phép nói thật, câu này nghe xong muốn bật chế độ mute. 🤣🍿",
        "Xin phép nói thật, mày đúng là chuyên gia tạo content bất ổn. 🫠💢",
        "Nói nhỏ nè, não mày đang chạy bản beta hả? 🗿🔥",
        "Nói nhỏ nè, tư duy đi lạc tận server khác rồi. 😂🤏",
        "Nói nhỏ nè, pha này đúng là đỉnh cao báo thủ. 🧠❌",
        "Nói nhỏ nè, mày làm logic xin nghỉ phép luôn. 🚽😭",
        "Nói nhỏ nè, nói chuyện mà RAM tao cũng muốn tràn. 🐒💥",
        "Nói nhỏ nè, cái tự tin này mua ở đâu vậy? 🤣🍿",
        "Nói nhỏ nè, mày vừa mở khóa thành tựu ngáo cấp S. 🫠💢",
        "Nói nhỏ nè, thôi để não nghỉ giải lao đi. 🥴⚡",
        "Nói nhỏ nè, câu này nghe xong muốn bật chế độ mute. 👺🎪",
        "Nói nhỏ nè, mày đúng là chuyên gia tạo content bất ổn. 🤡💀",
        "Má ơi, não mày đang chạy bản beta hả? 🚽😭",
        "Má ơi, tư duy đi lạc tận server khác rồi. 🐒💥",
        "Má ơi, pha này đúng là đỉnh cao báo thủ. 🤣🍿",
        "Má ơi, mày làm logic xin nghỉ phép luôn. 🫠💢",
        "Má ơi, nói chuyện mà RAM tao cũng muốn tràn. 🥴⚡",
        "Má ơi, cái tự tin này mua ở đâu vậy? 👺🎪",
        "Má ơi, mày vừa mở khóa thành tựu ngáo cấp S. 🤡💀",
        "Má ơi, thôi để não nghỉ giải lao đi. 🗿🔥",
        "Má ơi, câu này nghe xong muốn bật chế độ mute. 😂🤏",
        "Má ơi, mày đúng là chuyên gia tạo content bất ổn. 🧠❌",
        "Cạn lời luôn, não mày đang chạy bản beta hả? 🫠💢",
        "Cạn lời luôn, tư duy đi lạc tận server khác rồi. 🥴⚡",
        "Cạn lời luôn, pha này đúng là đỉnh cao báo thủ. 👺🎪",
        "Cạn lời luôn, mày làm logic xin nghỉ phép luôn. 🤡💀",
        "Cạn lời luôn, nói chuyện mà RAM tao cũng muốn tràn. 🗿🔥",
        "Cạn lời luôn, cái tự tin này mua ở đâu vậy? 😂🤏",
        "Cạn lời luôn, mày vừa mở khóa thành tựu ngáo cấp S. 🧠❌",
        "Cạn lời luôn, thôi để não nghỉ giải lao đi. 🚽😭",
        "Cạn lời luôn, câu này nghe xong muốn bật chế độ mute. 🐒💥",
        "Cạn lời luôn, mày đúng là chuyên gia tạo content bất ổn. 🤣🍿",
        "Ê ông nội, não mày đang chạy bản beta hả? 🤡💀",
        "Ê ông nội, tư duy đi lạc tận server khác rồi. 🗿🔥",
        "Ê ông nội, pha này đúng là đỉnh cao báo thủ. 😂🤏",
        "Ê ông nội, mày làm logic xin nghỉ phép luôn. 🧠❌",
        "Ê ông nội, nói chuyện mà RAM tao cũng muốn tràn. 🚽😭",
        "Ê ông nội, cái tự tin này mua ở đâu vậy? 🐒💥",
        "Ê ông nội, mày vừa mở khóa thành tựu ngáo cấp S. 🤣🍿",
        "Ê ông nội, thôi để não nghỉ giải lao đi. 🫠💢",
        "Ê ông nội, câu này nghe xong muốn bật chế độ mute. 🥴⚡",
        "Ê ông nội, mày đúng là chuyên gia tạo content bất ổn. 👺🎪",
        "Thưa thiên tài, não mày đang chạy bản beta hả? 🧠❌",
        "Thưa thiên tài, tư duy đi lạc tận server khác rồi. 🚽😭",
        "Thưa thiên tài, pha này đúng là đỉnh cao báo thủ. 🐒💥",
        "Thưa thiên tài, mày làm logic xin nghỉ phép luôn. 🤣🍿",
        "Thưa thiên tài, nói chuyện mà RAM tao cũng muốn tràn. 🫠💢",
        "Thưa thiên tài, cái tự tin này mua ở đâu vậy? 🥴⚡",
        "Thưa thiên tài, mày vừa mở khóa thành tựu ngáo cấp S. 👺🎪",
        "Thưa thiên tài, thôi để não nghỉ giải lao đi. 🤡💀",
        "Thưa thiên tài, câu này nghe xong muốn bật chế độ mute. 🗿🔥",
        "Thưa thiên tài, mày đúng là chuyên gia tạo content bất ổn. 😂🤏",
        "Chấn động chưa, não mày đang chạy bản beta hả? 🤣🍿",
        "Chấn động chưa, tư duy đi lạc tận server khác rồi. 🫠💢",
        "Chấn động chưa, pha này đúng là đỉnh cao báo thủ. 🥴⚡",
        "Chấn động chưa, mày làm logic xin nghỉ phép luôn. 👺🎪",
        "Chấn động chưa, nói chuyện mà RAM tao cũng muốn tràn. 🤡💀",
        "Chấn động chưa, cái tự tin này mua ở đâu vậy? 🗿🔥",
        "Chấn động chưa, mày vừa mở khóa thành tựu ngáo cấp S. 😂🤏",
        "Chấn động chưa, thôi để não nghỉ giải lao đi. 🧠❌",
        "Chấn động chưa, câu này nghe xong muốn bật chế độ mute. 🚽😭",
        "Chấn động chưa, mày đúng là chuyên gia tạo content bất ổn. 🐒💥",
        "Thôi xong, não mày đang chạy bản beta hả? 👺🎪",
        "Thôi xong, tư duy đi lạc tận server khác rồi. 🤡💀",
        "Thôi xong, pha này đúng là đỉnh cao báo thủ. 🗿🔥",
        "Thôi xong, mày làm logic xin nghỉ phép luôn. 😂🤏",
        "Thôi xong, nói chuyện mà RAM tao cũng muốn tràn. 🧠❌",
        "Thôi xong, cái tự tin này mua ở đâu vậy? 🚽😭",
        "Thôi xong, mày vừa mở khóa thành tựu ngáo cấp S. 🐒💥",
        "Thôi xong, thôi để não nghỉ giải lao đi. 🤣🍿",
        "Thôi xong, câu này nghe xong muốn bật chế độ mute. 🫠💢",
        "Thôi xong, mày đúng là chuyên gia tạo content bất ổn. 🥴⚡",
        "Ối giời ơi, não mày đang chạy bản beta hả? 😂🤏",
        "Ối giời ơi, tư duy đi lạc tận server khác rồi. 🧠❌",
        "Ối giời ơi, pha này đúng là đỉnh cao báo thủ. 🚽😭",
        "Ối giời ơi, mày làm logic xin nghỉ phép luôn. 🐒💥",
        "Ối giời ơi, nói chuyện mà RAM tao cũng muốn tràn. 🤣🍿",
        "Ối giời ơi, cái tự tin này mua ở đâu vậy? 🫠💢",
        "Ối giời ơi, mày vừa mở khóa thành tựu ngáo cấp S. 🥴⚡",
        "Ối giời ơi, thôi để não nghỉ giải lao đi. 👺🎪",
        "Ối giời ơi, câu này nghe xong muốn bật chế độ mute. 🤡💀",
        "Ối giời ơi, mày đúng là chuyên gia tạo content bất ổn. 🗿🔥",
        "Đỉnh nóc, não mày đang chạy bản beta hả? 🐒💥",
        "Đỉnh nóc, tư duy đi lạc tận server khác rồi. 🤣🍿",
        "Đỉnh nóc, pha này đúng là đỉnh cao báo thủ. 🫠💢",
        "Đỉnh nóc, mày làm logic xin nghỉ phép luôn. 🥴⚡",
        "Đỉnh nóc, nói chuyện mà RAM tao cũng muốn tràn. 👺🎪",
        "Đỉnh nóc, cái tự tin này mua ở đâu vậy? 🤡💀",
        "Đỉnh nóc, mày vừa mở khóa thành tựu ngáo cấp S. 🗿🔥",
        "Đỉnh nóc, thôi để não nghỉ giải lao đi. 😂🤏",
        "Đỉnh nóc, câu này nghe xong muốn bật chế độ mute. 🧠❌",
        "Đỉnh nóc, mày đúng là chuyên gia tạo content bất ổn. 🚽😭",
        "Tỉnh lại đi, não mày đang chạy bản beta hả? 🥴⚡",
        "Tỉnh lại đi, tư duy đi lạc tận server khác rồi. 👺🎪",
        "Tỉnh lại đi, pha này đúng là đỉnh cao báo thủ. 🤡💀",
        "Tỉnh lại đi, mày làm logic xin nghỉ phép luôn. 🗿🔥",
        "Tỉnh lại đi, nói chuyện mà RAM tao cũng muốn tràn. 😂🤏",
        "Tỉnh lại đi, cái tự tin này mua ở đâu vậy? 🧠❌",
        "Tỉnh lại đi, mày vừa mở khóa thành tựu ngáo cấp S. 🚽😭",
        "Tỉnh lại đi, thôi để não nghỉ giải lao đi. 🐒💥",
        "Tỉnh lại đi, câu này nghe xong muốn bật chế độ mute. 🤣🍿",
        "Tỉnh lại đi, mày đúng là chuyên gia tạo content bất ổn. 🫠💢",
        "Nghe nè, não mày đang chạy bản beta hả? 🗿🔥",
        "Nghe nè, tư duy đi lạc tận server khác rồi. 😂🤏",
        "Nghe nè, pha này đúng là đỉnh cao báo thủ. 🧠❌",
        "Nghe nè, mày làm logic xin nghỉ phép luôn. 🚽😭",
        "Nghe nè, nói chuyện mà RAM tao cũng muốn tràn. 🐒💥",
        "Nghe nè, cái tự tin này mua ở đâu vậy? 🤣🍿",
        "Nghe nè, mày vừa mở khóa thành tựu ngáo cấp S. 🫠💢",
        "Nghe nè, thôi để não nghỉ giải lao đi. 🥴⚡",
        "Nghe nè, câu này nghe xong muốn bật chế độ mute. 👺🎪",
        "Nghe nè, mày đúng là chuyên gia tạo content bất ổn. 🤡💀",
        "Thật luôn á, não mày đang chạy bản beta hả? 🚽😭",
        "Thật luôn á, tư duy đi lạc tận server khác rồi. 🐒💥",
        "Thật luôn á, pha này đúng là đỉnh cao báo thủ. 🤣🍿",
        "Thật luôn á, mày làm logic xin nghỉ phép luôn. 🫠💢",
        "Thật luôn á, nói chuyện mà RAM tao cũng muốn tràn. 🥴⚡",
        "Thật luôn á, cái tự tin này mua ở đâu vậy? 👺🎪",
        "Thật luôn á, mày vừa mở khóa thành tựu ngáo cấp S. 🤡💀",
        "Thật luôn á, thôi để não nghỉ giải lao đi. 🗿🔥",
        "Thật luôn á, câu này nghe xong muốn bật chế độ mute. 😂🤏",
        "Thật luôn á, mày đúng là chuyên gia tạo content bất ổn. 🧠❌",
        "Không đùa đâu, não mày đang chạy bản beta hả? 🫠💢",
        "Không đùa đâu, tư duy đi lạc tận server khác rồi. 🥴⚡",
        "Không đùa đâu, pha này đúng là đỉnh cao báo thủ. 👺🎪",
        "Không đùa đâu, mày làm logic xin nghỉ phép luôn. 🤡💀",
        "Không đùa đâu, nói chuyện mà RAM tao cũng muốn tràn. 🗿🔥",
        "Không đùa đâu, cái tự tin này mua ở đâu vậy? 😂🤏",
        "Không đùa đâu, mày vừa mở khóa thành tựu ngáo cấp S. 🧠❌",
        "Không đùa đâu, thôi để não nghỉ giải lao đi. 🚽😭",
        "Không đùa đâu, câu này nghe xong muốn bật chế độ mute. 🐒💥",
        "Không đùa đâu, mày đúng là chuyên gia tạo content bất ổn. 🤣🍿",
        "Đ* má, não mày đang đi du lịch! 🤡💀",
        "Đ* má, não mày đang đi du lịch! 🗿🔥",
        "Đ* má, não mày đang đi du lịch! 😂🤏",
        "Đ* má, não mày đang đi du lịch! 🥴⚡",
        "Đ* má, não mày đang đi du lịch! 🐒💥",
        "Đ* má, não mày đang đi du lịch! 🚽😭",
        "Đ* má, não mày đang đi du lịch! 👺🎪",
        "Đ* má, não mày đang đi du lịch! 🧠❌",
        "Đ* má, não mày đang đi du lịch! 🤣🍿",
        "Đ* má, não mày đang đi du lịch! 🫠💢",
        "Đ* má, tư duy mày vừa rớt khỏi server! 🤡💀",
        "Đ* má, tư duy mày vừa rớt khỏi server! 🗿🔥",
        "Đ* má, tư duy mày vừa rớt khỏi server! 😂🤏",
        "Đ* má, tư duy mày vừa rớt khỏi server! 🥴⚡",
        "Đ* má, tư duy mày vừa rớt khỏi server! 🐒💥",
        "Đ* má, tư duy mày vừa rớt khỏi server! 🚽😭",
        "Đ* má, tư duy mày vừa rớt khỏi server! 👺🎪",
        "Đ* má, tư duy mày vừa rớt khỏi server! 🧠❌",
        "Đ* má, tư duy mày vừa rớt khỏi server! 🤣🍿",
        "Đ* má, tư duy mày vừa rớt khỏi server! 🫠💢",
        "Đ* má, logic này cần gọi cứu hộ! 🤡💀",
        "Đ* má, logic này cần gọi cứu hộ! 🗿🔥",
        "Đ* má, logic này cần gọi cứu hộ! 😂🤏",
        "Đ* má, logic này cần gọi cứu hộ! 🥴⚡",
        "Đ* má, logic này cần gọi cứu hộ! 🐒💥",
        "Đ* má, logic này cần gọi cứu hộ! 🚽😭",
        "Đ* má, logic này cần gọi cứu hộ! 👺🎪",
        "Đ* má, logic này cần gọi cứu hộ! 🧠❌",
        "Đ* má, logic này cần gọi cứu hộ! 🤣🍿",
        "Đ* má, logic này cần gọi cứu hộ! 🫠💢",
        "Đ* má, mày đang bật chế độ ngáo à! 🤡💀",
        "Đ* má, mày đang bật chế độ ngáo à! 🗿🔥",
        "Đ* má, mày đang bật chế độ ngáo à! 😂🤏",
        "Đ* má, mày đang bật chế độ ngáo à! 🥴⚡",
        "Đ* má, mày đang bật chế độ ngáo à! 🐒💥",
        "Đ* má, mày đang bật chế độ ngáo à! 🚽😭",
        "Đ* má, mày đang bật chế độ ngáo à! 👺🎪",
        "Đ* má, mày đang bật chế độ ngáo à! 🧠❌",
        "Đ* má, mày đang bật chế độ ngáo à! 🤣🍿",
        "Đ* má, mày đang bật chế độ ngáo à! 🫠💢",
        "Đ* má, cái miệng chạy nhanh hơn não! 🤡💀",
        "Đ* má, cái miệng chạy nhanh hơn não! 🗿🔥",
        "Đ* má, cái miệng chạy nhanh hơn não! 😂🤏",
        "Đ* má, cái miệng chạy nhanh hơn não! 🥴⚡",
        "Đ* má, cái miệng chạy nhanh hơn não! 🐒💥",
        "Đ* má, cái miệng chạy nhanh hơn não! 🚽😭",
        "Đ* má, cái miệng chạy nhanh hơn não! 👺🎪",
        "Đ* má, cái miệng chạy nhanh hơn não! 🧠❌",
        "Đ* má, cái miệng chạy nhanh hơn não! 🤣🍿",
        "Đ* má, cái miệng chạy nhanh hơn não! 🫠💢",
        "Đ* má, pha này đúng là báo thủ! 🤡💀",
        "Đ* má, pha này đúng là báo thủ! 🗿🔥",
        "Đ* má, pha này đúng là báo thủ! 😂🤏",
        "Đ* má, pha này đúng là báo thủ! 🥴⚡",
        "Đ* má, pha này đúng là báo thủ! 🐒💥",
        "Đ* má, pha này đúng là báo thủ! 🚽😭",
        "Đ* má, pha này đúng là báo thủ! 👺🎪",
        "Đ* má, pha này đúng là báo thủ! 🧠❌",
        "Đ* má, pha này đúng là báo thủ! 🤣🍿",
        "Đ* má, pha này đúng là báo thủ! 🫠💢",
        "Đ* má, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🤡💀",
        "Đ* má, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🗿🔥",
        "Đ* má, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 😂🤏",
        "Đ* má, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🥴⚡",
        "Đ* má, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🐒💥",
        "Đ* má, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🚽😭",
        "Đ* má, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 👺🎪",
        "Đ* má, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🧠❌",
        "Đ* má, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🤣🍿",
        "Đ* má, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🫠💢",
        "Đ* má, ý tưởng này chắc đi lạc từ vũ trụ! 🤡💀",
        "Đ* má, ý tưởng này chắc đi lạc từ vũ trụ! 🗿🔥",
        "Đ* má, ý tưởng này chắc đi lạc từ vũ trụ! 😂🤏",
        "Đ* má, ý tưởng này chắc đi lạc từ vũ trụ! 🥴⚡",
        "Đ* má, ý tưởng này chắc đi lạc từ vũ trụ! 🐒💥",
        "Đ* má, ý tưởng này chắc đi lạc từ vũ trụ! 🚽😭",
        "Đ* má, ý tưởng này chắc đi lạc từ vũ trụ! 👺🎪",
        "Đ* má, ý tưởng này chắc đi lạc từ vũ trụ! 🧠❌",
        "Đ* má, ý tưởng này chắc đi lạc từ vũ trụ! 🤣🍿",
        "Đ* má, ý tưởng này chắc đi lạc từ vũ trụ! 🫠💢",
        "Đ* má, độ tự tin thì max mà lý lẽ thì âm! 🤡💀",
        "Đ* má, độ tự tin thì max mà lý lẽ thì âm! 🗿🔥",
        "Đ* má, độ tự tin thì max mà lý lẽ thì âm! 😂🤏",
        "Đ* má, độ tự tin thì max mà lý lẽ thì âm! 🥴⚡",
        "Đ* má, độ tự tin thì max mà lý lẽ thì âm! 🐒💥",
        "Đ* má, độ tự tin thì max mà lý lẽ thì âm! 🚽😭",
        "Đ* má, độ tự tin thì max mà lý lẽ thì âm! 👺🎪",
        "Đ* má, độ tự tin thì max mà lý lẽ thì âm! 🧠❌",
        "Đ* má, độ tự tin thì max mà lý lẽ thì âm! 🤣🍿",
        "Đ* má, độ tự tin thì max mà lý lẽ thì âm! 🫠💢",
        "Đ* má, mày vừa khiến dấu chấm hỏi bất lực! 🤡💀",
        "Đ* má, mày vừa khiến dấu chấm hỏi bất lực! 🗿🔥",
        "Đ* má, mày vừa khiến dấu chấm hỏi bất lực! 😂🤏",
        "Đ* má, mày vừa khiến dấu chấm hỏi bất lực! 🥴⚡",
        "Đ* má, mày vừa khiến dấu chấm hỏi bất lực! 🐒💥",
        "Đ* má, mày vừa khiến dấu chấm hỏi bất lực! 🚽😭",
        "Đ* má, mày vừa khiến dấu chấm hỏi bất lực! 👺🎪",
        "Đ* má, mày vừa khiến dấu chấm hỏi bất lực! 🧠❌",
        "Đ* má, mày vừa khiến dấu chấm hỏi bất lực! 🤣🍿",
        "Đ* má, mày vừa khiến dấu chấm hỏi bất lực! 🫠💢",
        "Đ* má, câu này nghe xong CPU cũng đứng hình! 🤡💀",
        "Đ* má, câu này nghe xong CPU cũng đứng hình! 🗿🔥",
        "Đ* má, câu này nghe xong CPU cũng đứng hình! 😂🤏",
        "Đ* má, câu này nghe xong CPU cũng đứng hình! 🥴⚡",
        "Đ* má, câu này nghe xong CPU cũng đứng hình! 🐒💥",
        "Đ* má, câu này nghe xong CPU cũng đứng hình! 🚽😭",
        "Đ* má, câu này nghe xong CPU cũng đứng hình! 👺🎪",
        "Đ* má, câu này nghe xong CPU cũng đứng hình! 🧠❌",
        "Đ* má, câu này nghe xong CPU cũng đứng hình! 🤣🍿",
        "Đ* má, câu này nghe xong CPU cũng đứng hình! 🫠💢",
        "Đ* má, mày đang thi giải vô địch tấu hài à! 🤡💀",
        "Đ* má, mày đang thi giải vô địch tấu hài à! 🗿🔥",
        "Đ* má, mày đang thi giải vô địch tấu hài à! 😂🤏",
        "Đ* má, mày đang thi giải vô địch tấu hài à! 🥴⚡",
        "Đ* má, mày đang thi giải vô địch tấu hài à! 🐒💥",
        "Đ* má, mày đang thi giải vô địch tấu hài à! 🚽😭",
        "Đ* má, mày đang thi giải vô địch tấu hài à! 👺🎪",
        "Đ* má, mày đang thi giải vô địch tấu hài à! 🧠❌",
        "Đ* má, mày đang thi giải vô địch tấu hài à! 🤣🍿",
        "Đ* má, mày đang thi giải vô địch tấu hài à! 🫠💢",
        "Đ* má, não mày cần khởi động lại! 🤡💀",
        "Đ* má, não mày cần khởi động lại! 🗿🔥",
        "Đ* má, não mày cần khởi động lại! 😂🤏",
        "Đ* má, não mày cần khởi động lại! 🥴⚡",
        "Đ* má, não mày cần khởi động lại! 🐒💥",
        "Đ* má, não mày cần khởi động lại! 🚽😭",
        "Đ* má, não mày cần khởi động lại! 👺🎪",
        "Đ* má, não mày cần khởi động lại! 🧠❌",
        "Đ* má, não mày cần khởi động lại! 🤣🍿",
        "Đ* má, não mày cần khởi động lại! 🫠💢",
        "Đ* má, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🤡💀",
        "Đ* má, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🗿🔥",
        "Đ* má, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 😂🤏",
        "Đ* má, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🥴⚡",
        "Đ* má, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🐒💥",
        "Đ* má, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🚽😭",
        "Đ* má, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 👺🎪",
        "Đ* má, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🧠❌",
        "Đ* má, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🤣🍿",
        "Đ* má, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🫠💢",
        "Đ* má, cả server đang chờ mày load xong! 🤡💀",
        "Đ* má, cả server đang chờ mày load xong! 🗿🔥",
        "Đ* má, cả server đang chờ mày load xong! 😂🤏",
        "Đ* má, cả server đang chờ mày load xong! 🥴⚡",
        "Đ* má, cả server đang chờ mày load xong! 🐒💥",
        "Đ* má, cả server đang chờ mày load xong! 🚽😭",
        "Đ* má, cả server đang chờ mày load xong! 👺🎪",
        "Đ* má, cả server đang chờ mày load xong! 🧠❌",
        "Đ* má, cả server đang chờ mày load xong! 🤣🍿",
        "Đ* má, cả server đang chờ mày load xong! 🫠💢",
        "Đ* má, mày nói xong logic xin nghỉ phép! 🤡💀",
        "Đ* má, mày nói xong logic xin nghỉ phép! 🗿🔥",
        "Đ* má, mày nói xong logic xin nghỉ phép! 😂🤏",
        "Đ* má, mày nói xong logic xin nghỉ phép! 🥴⚡",
        "Đ* má, mày nói xong logic xin nghỉ phép! 🐒💥",
        "Đ* má, mày nói xong logic xin nghỉ phép! 🚽😭",
        "Đ* má, mày nói xong logic xin nghỉ phép! 👺🎪",
        "Đ* má, mày nói xong logic xin nghỉ phép! 🧠❌",
        "Đ* má, mày nói xong logic xin nghỉ phép! 🤣🍿",
        "Đ* má, mày nói xong logic xin nghỉ phép! 🫠💢",
        "Đ* má, đây là phát ngôn hay tiếng động lạ! 🤡💀",
        "Đ* má, đây là phát ngôn hay tiếng động lạ! 🗿🔥",
        "Đ* má, đây là phát ngôn hay tiếng động lạ! 😂🤏",
        "Đ* má, đây là phát ngôn hay tiếng động lạ! 🥴⚡",
        "Đ* má, đây là phát ngôn hay tiếng động lạ! 🐒💥",
        "Đ* má, đây là phát ngôn hay tiếng động lạ! 🚽😭",
        "Đ* má, đây là phát ngôn hay tiếng động lạ! 👺🎪",
        "Đ* má, đây là phát ngôn hay tiếng động lạ! 🧠❌",
        "Đ* má, đây là phát ngôn hay tiếng động lạ! 🤣🍿",
        "Đ* má, đây là phát ngôn hay tiếng động lạ! 🫠💢",
        "Đ* má, mày đúng là trùm cuối của sự khó hiểu! 🤡💀",
        "Đ* má, mày đúng là trùm cuối của sự khó hiểu! 🗿🔥",
        "Đ* má, mày đúng là trùm cuối của sự khó hiểu! 😂🤏",
        "Đ* má, mày đúng là trùm cuối của sự khó hiểu! 🥴⚡",
        "Đ* má, mày đúng là trùm cuối của sự khó hiểu! 🐒💥",
        "Đ* má, mày đúng là trùm cuối của sự khó hiểu! 🚽😭",
        "Đ* má, mày đúng là trùm cuối của sự khó hiểu! 👺🎪",
        "Đ* má, mày đúng là trùm cuối của sự khó hiểu! 🧠❌",
        "Đ* má, mày đúng là trùm cuối của sự khó hiểu! 🤣🍿",
        "Đ* má, mày đúng là trùm cuối của sự khó hiểu! 🫠💢",
        "Đ* má, cái trình này làm tao cạn lời! 🤡💀",
        "Đ* má, cái trình này làm tao cạn lời! 🗿🔥",
        "Đ* má, cái trình này làm tao cạn lời! 😂🤏",
        "Đ* má, cái trình này làm tao cạn lời! 🥴⚡",
        "Đ* má, cái trình này làm tao cạn lời! 🐒💥",
        "Đ* má, cái trình này làm tao cạn lời! 🚽😭",
        "Đ* má, cái trình này làm tao cạn lời! 👺🎪",
        "Đ* má, cái trình này làm tao cạn lời! 🧠❌",
        "Đ* má, cái trình này làm tao cạn lời! 🤣🍿",
        "Đ* má, cái trình này làm tao cạn lời! 🫠💢",
        "Đ* má, mày vừa mở khóa cấp độ báo đời mới! 🤡💀",
        "Đ* má, mày vừa mở khóa cấp độ báo đời mới! 🗿🔥",
        "Đ* má, mày vừa mở khóa cấp độ báo đời mới! 😂🤏",
        "Đ* má, mày vừa mở khóa cấp độ báo đời mới! 🥴⚡",
        "Đ* má, mày vừa mở khóa cấp độ báo đời mới! 🐒💥",
        "Đ* má, mày vừa mở khóa cấp độ báo đời mới! 🚽😭",
        "Đ* má, mày vừa mở khóa cấp độ báo đời mới! 👺🎪",
        "Đ* má, mày vừa mở khóa cấp độ báo đời mới! 🧠❌",
        "Đ* má, mày vừa mở khóa cấp độ báo đời mới! 🤣🍿",
        "Đ* má, mày vừa mở khóa cấp độ báo đời mới! 🫠💢",
        "Đ* má, tư duy này chắc chưa qua kiểm duyệt! 🤡💀",
        "Đ* má, tư duy này chắc chưa qua kiểm duyệt! 🗿🔥",
        "Đ* má, tư duy này chắc chưa qua kiểm duyệt! 😂🤏",
        "Đ* má, tư duy này chắc chưa qua kiểm duyệt! 🥴⚡",
        "Đ* má, tư duy này chắc chưa qua kiểm duyệt! 🐒💥",
        "Đ* má, tư duy này chắc chưa qua kiểm duyệt! 🚽😭",
        "Đ* má, tư duy này chắc chưa qua kiểm duyệt! 👺🎪",
        "Đ* má, tư duy này chắc chưa qua kiểm duyệt! 🧠❌",
        "Đ* má, tư duy này chắc chưa qua kiểm duyệt! 🤣🍿",
        "Đ* má, tư duy này chắc chưa qua kiểm duyệt! 🫠💢",
        "Đ* má, mày làm tao muốn bật chế độ im lặng! 🤡💀",
        "Đ* má, mày làm tao muốn bật chế độ im lặng! 🗿🔥",
        "Đ* má, mày làm tao muốn bật chế độ im lặng! 😂🤏",
        "Đ* má, mày làm tao muốn bật chế độ im lặng! 🥴⚡",
        "Đ* má, mày làm tao muốn bật chế độ im lặng! 🐒💥",
        "Đ* má, mày làm tao muốn bật chế độ im lặng! 🚽😭",
        "Đ* má, mày làm tao muốn bật chế độ im lặng! 👺🎪",
        "Đ* má, mày làm tao muốn bật chế độ im lặng! 🧠❌",
        "Đ* má, mày làm tao muốn bật chế độ im lặng! 🤣🍿",
        "Đ* má, mày làm tao muốn bật chế độ im lặng! 🫠💢",
        "Đ* má, câu trả lời đang trốn ở hành tinh nào! 🤡💀",
        "Đ* má, câu trả lời đang trốn ở hành tinh nào! 🗿🔥",
        "Đ* má, câu trả lời đang trốn ở hành tinh nào! 😂🤏",
        "Đ* má, câu trả lời đang trốn ở hành tinh nào! 🥴⚡",
        "Đ* má, câu trả lời đang trốn ở hành tinh nào! 🐒💥",
        "Đ* má, câu trả lời đang trốn ở hành tinh nào! 🚽😭",
        "Đ* má, câu trả lời đang trốn ở hành tinh nào! 👺🎪",
        "Đ* má, câu trả lời đang trốn ở hành tinh nào! 🧠❌",
        "Đ* má, câu trả lời đang trốn ở hành tinh nào! 🤣🍿",
        "Đ* má, câu trả lời đang trốn ở hành tinh nào! 🫠💢",
        "Đ* má, mày đang dùng não bản dùng thử! 🤡💀",
        "Đ* má, mày đang dùng não bản dùng thử! 🗿🔥",
        "Đ* má, mày đang dùng não bản dùng thử! 😂🤏",
        "Đ* má, mày đang dùng não bản dùng thử! 🥴⚡",
        "Đ* má, mày đang dùng não bản dùng thử! 🐒💥",
        "Đ* má, mày đang dùng não bản dùng thử! 🚽😭",
        "Đ* má, mày đang dùng não bản dùng thử! 👺🎪",
        "Đ* má, mày đang dùng não bản dùng thử! 🧠❌",
        "Đ* má, mày đang dùng não bản dùng thử! 🤣🍿",
        "Đ* má, mày đang dùng não bản dùng thử! 🫠💢",
        "Đ* má, màn trình diễn này xứng đáng có nhạc nền! 🤡💀",
        "Đ* má, màn trình diễn này xứng đáng có nhạc nền! 🗿🔥",
        "Đ* má, màn trình diễn này xứng đáng có nhạc nền! 😂🤏",
        "Đ* má, màn trình diễn này xứng đáng có nhạc nền! 🥴⚡",
        "Đ* má, màn trình diễn này xứng đáng có nhạc nền! 🐒💥",
        "Đ* má, màn trình diễn này xứng đáng có nhạc nền! 🚽😭",
        "Đ* má, màn trình diễn này xứng đáng có nhạc nền! 👺🎪",
        "Đ* má, màn trình diễn này xứng đáng có nhạc nền! 🧠❌",
        "Đ* má, màn trình diễn này xứng đáng có nhạc nền! 🤣🍿",
        "Đ* má, màn trình diễn này xứng đáng có nhạc nền! 🫠💢",
        "Đ* má, mày khiến Google cũng phải bó tay! 🤡💀",
        "Đ* má, mày khiến Google cũng phải bó tay! 🗿🔥",
        "Đ* má, mày khiến Google cũng phải bó tay! 😂🤏",
        "Đ* má, mày khiến Google cũng phải bó tay! 🥴⚡",
        "Đ* má, mày khiến Google cũng phải bó tay! 🐒💥",
        "Đ* má, mày khiến Google cũng phải bó tay! 🚽😭",
        "Đ* má, mày khiến Google cũng phải bó tay! 👺🎪",
        "Đ* má, mày khiến Google cũng phải bó tay! 🧠❌",
        "Đ* má, mày khiến Google cũng phải bó tay! 🤣🍿",
        "Đ* má, mày khiến Google cũng phải bó tay! 🫠💢",
        "Đ* má, độ vô lý đã vượt giới hạn vũ trụ! 🤡💀",
        "Đ* má, độ vô lý đã vượt giới hạn vũ trụ! 🗿🔥",
        "Đ* má, độ vô lý đã vượt giới hạn vũ trụ! 😂🤏",
        "Đ* má, độ vô lý đã vượt giới hạn vũ trụ! 🥴⚡",
        "Đ* má, độ vô lý đã vượt giới hạn vũ trụ! 🐒💥",
        "Đ* má, độ vô lý đã vượt giới hạn vũ trụ! 🚽😭",
        "Đ* má, độ vô lý đã vượt giới hạn vũ trụ! 👺🎪",
        "Đ* má, độ vô lý đã vượt giới hạn vũ trụ! 🧠❌",
        "Đ* má, độ vô lý đã vượt giới hạn vũ trụ! 🤣🍿",
        "Đ* má, độ vô lý đã vượt giới hạn vũ trụ! 🫠💢",
        "Đ* má, mày đang lag hay đang giả vờ vậy! 🤡💀",
        "Đ* má, mày đang lag hay đang giả vờ vậy! 🗿🔥",
        "Đ* má, mày đang lag hay đang giả vờ vậy! 😂🤏",
        "Đ* má, mày đang lag hay đang giả vờ vậy! 🥴⚡",
        "Đ* má, mày đang lag hay đang giả vờ vậy! 🐒💥",
        "Đ* má, mày đang lag hay đang giả vờ vậy! 🚽😭",
        "Đ* má, mày đang lag hay đang giả vờ vậy! 👺🎪",
        "Đ* má, mày đang lag hay đang giả vờ vậy! 🧠❌",
        "Đ* má, mày đang lag hay đang giả vờ vậy! 🤣🍿",
        "Đ* má, mày đang lag hay đang giả vờ vậy! 🫠💢",
        "Đ* má, cái tự tin này lấy từ đâu ra! 🤡💀",
        "Đ* má, cái tự tin này lấy từ đâu ra! 🗿🔥",
        "Đ* má, cái tự tin này lấy từ đâu ra! 😂🤏",
        "Đ* má, cái tự tin này lấy từ đâu ra! 🥴⚡",
        "Đ* má, cái tự tin này lấy từ đâu ra! 🐒💥",
        "Đ* má, cái tự tin này lấy từ đâu ra! 🚽😭",
        "Đ* má, cái tự tin này lấy từ đâu ra! 👺🎪",
        "Đ* má, cái tự tin này lấy từ đâu ra! 🧠❌",
        "Đ* má, cái tự tin này lấy từ đâu ra! 🤣🍿",
        "Đ* má, cái tự tin này lấy từ đâu ra! 🫠💢",
        "Đ* má, mày vừa tấu hài mà không cần kịch bản! 🤡💀",
        "Đ* má, mày vừa tấu hài mà không cần kịch bản! 🗿🔥",
        "Đ* má, mày vừa tấu hài mà không cần kịch bản! 😂🤏",
        "Đ* má, mày vừa tấu hài mà không cần kịch bản! 🥴⚡",
        "Đ* má, mày vừa tấu hài mà không cần kịch bản! 🐒💥",
        "Đ* má, mày vừa tấu hài mà không cần kịch bản! 🚽😭",
        "Đ* má, mày vừa tấu hài mà không cần kịch bản! 👺🎪",
        "Đ* má, mày vừa tấu hài mà không cần kịch bản! 🧠❌",
        "Đ* má, mày vừa tấu hài mà không cần kịch bản! 🤣🍿",
        "Đ* má, mày vừa tấu hài mà không cần kịch bản! 🫠💢",
        "Đ* má, lý lẽ này chắc tải nhầm phiên bản! 🤡💀",
        "Đ* má, lý lẽ này chắc tải nhầm phiên bản! 🗿🔥",
        "Đ* má, lý lẽ này chắc tải nhầm phiên bản! 😂🤏",
        "Đ* má, lý lẽ này chắc tải nhầm phiên bản! 🥴⚡",
        "Đ* má, lý lẽ này chắc tải nhầm phiên bản! 🐒💥",
        "Đ* má, lý lẽ này chắc tải nhầm phiên bản! 🚽😭",
        "Đ* má, lý lẽ này chắc tải nhầm phiên bản! 👺🎪",
        "Đ* má, lý lẽ này chắc tải nhầm phiên bản! 🧠❌",
        "Đ* má, lý lẽ này chắc tải nhầm phiên bản! 🤣🍿",
        "Đ* má, lý lẽ này chắc tải nhầm phiên bản! 🫠💢",
        "Đ* má, tao xin trao cúp báo thủ cho mày! 🤡💀",
        "Đ* má, tao xin trao cúp báo thủ cho mày! 🗿🔥",
        "Đ* má, tao xin trao cúp báo thủ cho mày! 😂🤏",
        "Đ* má, tao xin trao cúp báo thủ cho mày! 🥴⚡",
        "Đ* má, tao xin trao cúp báo thủ cho mày! 🐒💥",
        "Đ* má, tao xin trao cúp báo thủ cho mày! 🚽😭",
        "Đ* má, tao xin trao cúp báo thủ cho mày! 👺🎪",
        "Đ* má, tao xin trao cúp báo thủ cho mày! 🧠❌",
        "Đ* má, tao xin trao cúp báo thủ cho mày! 🤣🍿",
        "Đ* má, tao xin trao cúp báo thủ cho mày! 🫠💢",
        "Đ* má, mày làm khán giả cũng phải đứng hình! 🤡💀",
        "Đ* má, mày làm khán giả cũng phải đứng hình! 🗿🔥",
        "Đ* má, mày làm khán giả cũng phải đứng hình! 😂🤏",
        "Đ* má, mày làm khán giả cũng phải đứng hình! 🥴⚡",
        "Đ* má, mày làm khán giả cũng phải đứng hình! 🐒💥",
        "Đ* má, mày làm khán giả cũng phải đứng hình! 🚽😭",
        "Đ* má, mày làm khán giả cũng phải đứng hình! 👺🎪",
        "Đ* má, mày làm khán giả cũng phải đứng hình! 🧠❌",
        "Đ* má, mày làm khán giả cũng phải đứng hình! 🤣🍿",
        "Đ* má, mày làm khán giả cũng phải đứng hình! 🫠💢",
        "Đ* má, cái đầu đang chạy chế độ tiết kiệm pin! 🤡💀",
        "Đ* má, cái đầu đang chạy chế độ tiết kiệm pin! 🗿🔥",
        "Đ* má, cái đầu đang chạy chế độ tiết kiệm pin! 😂🤏",
        "Đ* má, cái đầu đang chạy chế độ tiết kiệm pin! 🥴⚡",
        "Đ* má, cái đầu đang chạy chế độ tiết kiệm pin! 🐒💥",
        "Đ* má, cái đầu đang chạy chế độ tiết kiệm pin! 🚽😭",
        "Đ* má, cái đầu đang chạy chế độ tiết kiệm pin! 👺🎪",
        "Đ* má, cái đầu đang chạy chế độ tiết kiệm pin! 🧠❌",
        "Đ* má, cái đầu đang chạy chế độ tiết kiệm pin! 🤣🍿",
        "Đ* má, cái đầu đang chạy chế độ tiết kiệm pin! 🫠💢",
        "Đ* má, mày vừa khiến cuộc hội thoại mất phương hướng! 🤡💀",
        "Đ* má, mày vừa khiến cuộc hội thoại mất phương hướng! 🗿🔥",
        "Đ* má, mày vừa khiến cuộc hội thoại mất phương hướng! 😂🤏",
        "Đ* má, mày vừa khiến cuộc hội thoại mất phương hướng! 🥴⚡",
        "Đ* má, mày vừa khiến cuộc hội thoại mất phương hướng! 🐒💥",
        "Đ* má, mày vừa khiến cuộc hội thoại mất phương hướng! 🚽😭",
        "Đ* má, mày vừa khiến cuộc hội thoại mất phương hướng! 👺🎪",
        "Đ* má, mày vừa khiến cuộc hội thoại mất phương hướng! 🧠❌",
        "Đ* má, mày vừa khiến cuộc hội thoại mất phương hướng! 🤣🍿",
        "Đ* má, mày vừa khiến cuộc hội thoại mất phương hướng! 🫠💢",
        "Đ*t mẹ, não mày đang đi du lịch! 🤡💀",
        "Đ*t mẹ, não mày đang đi du lịch! 🗿🔥",
        "Đ*t mẹ, não mày đang đi du lịch! 😂🤏",
        "Đ*t mẹ, não mày đang đi du lịch! 🥴⚡",
        "Đ*t mẹ, não mày đang đi du lịch! 🐒💥",
        "Đ*t mẹ, não mày đang đi du lịch! 🚽😭",
        "Đ*t mẹ, não mày đang đi du lịch! 👺🎪",
        "Đ*t mẹ, não mày đang đi du lịch! 🧠❌",
        "Đ*t mẹ, não mày đang đi du lịch! 🤣🍿",
        "Đ*t mẹ, não mày đang đi du lịch! 🫠💢",
        "Đ*t mẹ, tư duy mày vừa rớt khỏi server! 🤡💀",
        "Đ*t mẹ, tư duy mày vừa rớt khỏi server! 🗿🔥",
        "Đ*t mẹ, tư duy mày vừa rớt khỏi server! 😂🤏",
        "Đ*t mẹ, tư duy mày vừa rớt khỏi server! 🥴⚡",
        "Đ*t mẹ, tư duy mày vừa rớt khỏi server! 🐒💥",
        "Đ*t mẹ, tư duy mày vừa rớt khỏi server! 🚽😭",
        "Đ*t mẹ, tư duy mày vừa rớt khỏi server! 👺🎪",
        "Đ*t mẹ, tư duy mày vừa rớt khỏi server! 🧠❌",
        "Đ*t mẹ, tư duy mày vừa rớt khỏi server! 🤣🍿",
        "Đ*t mẹ, tư duy mày vừa rớt khỏi server! 🫠💢",
        "Đ*t mẹ, logic này cần gọi cứu hộ! 🤡💀",
        "Đ*t mẹ, logic này cần gọi cứu hộ! 🗿🔥",
        "Đ*t mẹ, logic này cần gọi cứu hộ! 😂🤏",
        "Đ*t mẹ, logic này cần gọi cứu hộ! 🥴⚡",
        "Đ*t mẹ, logic này cần gọi cứu hộ! 🐒💥",
        "Đ*t mẹ, logic này cần gọi cứu hộ! 🚽😭",
        "Đ*t mẹ, logic này cần gọi cứu hộ! 👺🎪",
        "Đ*t mẹ, logic này cần gọi cứu hộ! 🧠❌",
        "Đ*t mẹ, logic này cần gọi cứu hộ! 🤣🍿",
        "Đ*t mẹ, logic này cần gọi cứu hộ! 🫠💢",
        "Đ*t mẹ, mày đang bật chế độ ngáo à! 🤡💀",
        "Đ*t mẹ, mày đang bật chế độ ngáo à! 🗿🔥",
        "Đ*t mẹ, mày đang bật chế độ ngáo à! 😂🤏",
        "Đ*t mẹ, mày đang bật chế độ ngáo à! 🥴⚡",
        "Đ*t mẹ, mày đang bật chế độ ngáo à! 🐒💥",
        "Đ*t mẹ, mày đang bật chế độ ngáo à! 🚽😭",
        "Đ*t mẹ, mày đang bật chế độ ngáo à! 👺🎪",
        "Đ*t mẹ, mày đang bật chế độ ngáo à! 🧠❌",
        "Đ*t mẹ, mày đang bật chế độ ngáo à! 🤣🍿",
        "Đ*t mẹ, mày đang bật chế độ ngáo à! 🫠💢",
        "Đ*t mẹ, cái miệng chạy nhanh hơn não! 🤡💀",
        "Đ*t mẹ, cái miệng chạy nhanh hơn não! 🗿🔥",
        "Đ*t mẹ, cái miệng chạy nhanh hơn não! 😂🤏",
        "Đ*t mẹ, cái miệng chạy nhanh hơn não! 🥴⚡",
        "Đ*t mẹ, cái miệng chạy nhanh hơn não! 🐒💥",
        "Đ*t mẹ, cái miệng chạy nhanh hơn não! 🚽😭",
        "Đ*t mẹ, cái miệng chạy nhanh hơn não! 👺🎪",
        "Đ*t mẹ, cái miệng chạy nhanh hơn não! 🧠❌",
        "Đ*t mẹ, cái miệng chạy nhanh hơn não! 🤣🍿",
        "Đ*t mẹ, cái miệng chạy nhanh hơn não! 🫠💢",
        "Đ*t mẹ, pha này đúng là báo thủ! 🤡💀",
        "Đ*t mẹ, pha này đúng là báo thủ! 🗿🔥",
        "Đ*t mẹ, pha này đúng là báo thủ! 😂🤏",
        "Đ*t mẹ, pha này đúng là báo thủ! 🥴⚡",
        "Đ*t mẹ, pha này đúng là báo thủ! 🐒💥",
        "Đ*t mẹ, pha này đúng là báo thủ! 🚽😭",
        "Đ*t mẹ, pha này đúng là báo thủ! 👺🎪",
        "Đ*t mẹ, pha này đúng là báo thủ! 🧠❌",
        "Đ*t mẹ, pha này đúng là báo thủ! 🤣🍿",
        "Đ*t mẹ, pha này đúng là báo thủ! 🫠💢",
        "Đ*t mẹ, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🤡💀",
        "Đ*t mẹ, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🗿🔥",
        "Đ*t mẹ, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 😂🤏",
        "Đ*t mẹ, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🥴⚡",
        "Đ*t mẹ, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🐒💥",
        "Đ*t mẹ, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🚽😭",
        "Đ*t mẹ, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 👺🎪",
        "Đ*t mẹ, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🧠❌",
        "Đ*t mẹ, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🤣🍿",
        "Đ*t mẹ, mày làm cả cái Wi-Fi cũng muốn mất kết nối! 🫠💢",
        "Đ*t mẹ, ý tưởng này chắc đi lạc từ vũ trụ! 🤡💀",
        "Đ*t mẹ, ý tưởng này chắc đi lạc từ vũ trụ! 🗿🔥",
        "Đ*t mẹ, ý tưởng này chắc đi lạc từ vũ trụ! 😂🤏",
        "Đ*t mẹ, ý tưởng này chắc đi lạc từ vũ trụ! 🥴⚡",
        "Đ*t mẹ, ý tưởng này chắc đi lạc từ vũ trụ! 🐒💥",
        "Đ*t mẹ, ý tưởng này chắc đi lạc từ vũ trụ! 🚽😭",
        "Đ*t mẹ, ý tưởng này chắc đi lạc từ vũ trụ! 👺🎪",
        "Đ*t mẹ, ý tưởng này chắc đi lạc từ vũ trụ! 🧠❌",
        "Đ*t mẹ, ý tưởng này chắc đi lạc từ vũ trụ! 🤣🍿",
        "Đ*t mẹ, ý tưởng này chắc đi lạc từ vũ trụ! 🫠💢",
        "Đ*t mẹ, độ tự tin thì max mà lý lẽ thì âm! 🤡💀",
        "Đ*t mẹ, độ tự tin thì max mà lý lẽ thì âm! 🗿🔥",
        "Đ*t mẹ, độ tự tin thì max mà lý lẽ thì âm! 😂🤏",
        "Đ*t mẹ, độ tự tin thì max mà lý lẽ thì âm! 🥴⚡",
        "Đ*t mẹ, độ tự tin thì max mà lý lẽ thì âm! 🐒💥",
        "Đ*t mẹ, độ tự tin thì max mà lý lẽ thì âm! 🚽😭",
        "Đ*t mẹ, độ tự tin thì max mà lý lẽ thì âm! 👺🎪",
        "Đ*t mẹ, độ tự tin thì max mà lý lẽ thì âm! 🧠❌",
        "Đ*t mẹ, độ tự tin thì max mà lý lẽ thì âm! 🤣🍿",
        "Đ*t mẹ, độ tự tin thì max mà lý lẽ thì âm! 🫠💢",
        "Đ*t mẹ, mày vừa khiến dấu chấm hỏi bất lực! 🤡💀",
        "Đ*t mẹ, mày vừa khiến dấu chấm hỏi bất lực! 🗿🔥",
        "Đ*t mẹ, mày vừa khiến dấu chấm hỏi bất lực! 😂🤏",
        "Đ*t mẹ, mày vừa khiến dấu chấm hỏi bất lực! 🥴⚡",
        "Đ*t mẹ, mày vừa khiến dấu chấm hỏi bất lực! 🐒💥",
        "Đ*t mẹ, mày vừa khiến dấu chấm hỏi bất lực! 🚽😭",
        "Đ*t mẹ, mày vừa khiến dấu chấm hỏi bất lực! 👺🎪",
        "Đ*t mẹ, mày vừa khiến dấu chấm hỏi bất lực! 🧠❌",
        "Đ*t mẹ, mày vừa khiến dấu chấm hỏi bất lực! 🤣🍿",
        "Đ*t mẹ, mày vừa khiến dấu chấm hỏi bất lực! 🫠💢",
        "Đ*t mẹ, câu này nghe xong CPU cũng đứng hình! 🤡💀",
        "Đ*t mẹ, câu này nghe xong CPU cũng đứng hình! 🗿🔥",
        "Đ*t mẹ, câu này nghe xong CPU cũng đứng hình! 😂🤏",
        "Đ*t mẹ, câu này nghe xong CPU cũng đứng hình! 🥴⚡",
        "Đ*t mẹ, câu này nghe xong CPU cũng đứng hình! 🐒💥",
        "Đ*t mẹ, câu này nghe xong CPU cũng đứng hình! 🚽😭",
        "Đ*t mẹ, câu này nghe xong CPU cũng đứng hình! 👺🎪",
        "Đ*t mẹ, câu này nghe xong CPU cũng đứng hình! 🧠❌",
        "Đ*t mẹ, câu này nghe xong CPU cũng đứng hình! 🤣🍿",
        "Đ*t mẹ, câu này nghe xong CPU cũng đứng hình! 🫠💢",
        "Đ*t mẹ, mày đang thi giải vô địch tấu hài à! 🤡💀",
        "Đ*t mẹ, mày đang thi giải vô địch tấu hài à! 🗿🔥",
        "Đ*t mẹ, mày đang thi giải vô địch tấu hài à! 😂🤏",
        "Đ*t mẹ, mày đang thi giải vô địch tấu hài à! 🥴⚡",
        "Đ*t mẹ, mày đang thi giải vô địch tấu hài à! 🐒💥",
        "Đ*t mẹ, mày đang thi giải vô địch tấu hài à! 🚽😭",
        "Đ*t mẹ, mày đang thi giải vô địch tấu hài à! 👺🎪",
        "Đ*t mẹ, mày đang thi giải vô địch tấu hài à! 🧠❌",
        "Đ*t mẹ, mày đang thi giải vô địch tấu hài à! 🤣🍿",
        "Đ*t mẹ, mày đang thi giải vô địch tấu hài à! 🫠💢",
        "Đ*t mẹ, não mày cần khởi động lại! 🤡💀",
        "Đ*t mẹ, não mày cần khởi động lại! 🗿🔥",
        "Đ*t mẹ, não mày cần khởi động lại! 😂🤏",
        "Đ*t mẹ, não mày cần khởi động lại! 🥴⚡",
        "Đ*t mẹ, não mày cần khởi động lại! 🐒💥",
        "Đ*t mẹ, não mày cần khởi động lại! 🚽😭",
        "Đ*t mẹ, não mày cần khởi động lại! 👺🎪",
        "Đ*t mẹ, não mày cần khởi động lại! 🧠❌",
        "Đ*t mẹ, não mày cần khởi động lại! 🤣🍿",
        "Đ*t mẹ, não mày cần khởi động lại! 🫠💢",
        "Đ*t mẹ, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🤡💀",
        "Đ*t mẹ, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🗿🔥",
        "Đ*t mẹ, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 😂🤏",
        "Đ*t mẹ, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🥴⚡",
        "Đ*t mẹ, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🐒💥",
        "Đ*t mẹ, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🚽😭",
        "Đ*t mẹ, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 👺🎪",
        "Đ*t mẹ, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🧠❌",
        "Đ*t mẹ, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🤣🍿",
        "Đ*t mẹ, mày biến chuyện dễ thành nhiệm vụ bất khả thi! 🫠💢",
        "Đ*t mẹ, cả server đang chờ mày load xong! 🤡💀",
        "Đ*t mẹ, cả server đang chờ mày load xong! 🗿🔥",
        "Đ*t mẹ, cả server đang chờ mày load xong! 😂🤏",
        "Đ*t mẹ, cả server đang chờ mày load xong! 🥴⚡",
        "Đ*t mẹ, cả server đang chờ mày load xong! 🐒💥",
        "Đ*t mẹ, cả server đang chờ mày load xong! 🚽😭",
        "Đ*t mẹ, cả server đang chờ mày load xong! 👺🎪",
        "Đ*t mẹ, cả server đang chờ mày load xong! 🧠❌",
        "Đ*t mẹ, cả server đang chờ mày load xong! 🤣🍿",
        "Đ*t mẹ, cả server đang chờ mày load xong! 🫠💢",
        "Đ*t mẹ, mày nói xong logic xin nghỉ phép! 🤡💀",
        "Đ*t mẹ, mày nói xong logic xin nghỉ phép! 🗿🔥",
        "Đ*t mẹ, mày nói xong logic xin nghỉ phép! 😂🤏",
        "Đ*t mẹ, mày nói xong logic xin nghỉ phép! 🥴⚡",
        "Đ*t mẹ, mày nói xong logic xin nghỉ phép! 🐒💥",
        "Đ*t mẹ, mày nói xong logic xin nghỉ phép! 🚽😭",
        "Đ*t mẹ, mày nói xong logic xin nghỉ phép! 👺🎪",
        "Đ*t mẹ, mày nói xong logic xin nghỉ phép! 🧠❌",
        "Đ*t mẹ, mày nói xong logic xin nghỉ phép! 🤣🍿",
        "Đ*t mẹ, mày nói xong logic xin nghỉ phép! 🫠💢",
        "Đ*t mẹ, đây là phát ngôn hay tiếng động lạ! 🤡💀",
        "Đ*t mẹ, đây là phát ngôn hay tiếng động lạ! 🗿🔥",
        "Đ*t mẹ, đây là phát ngôn hay tiếng động lạ! 😂🤏",
        "Đ*t mẹ, đây là phát ngôn hay tiếng động lạ! 🥴⚡",
        "Đ*t mẹ, đây là phát ngôn hay tiếng động lạ! 🐒💥",
        "Đ*t mẹ, đây là phát ngôn hay tiếng động lạ! 🚽😭",
        "Đ*t mẹ, đây là phát ngôn hay tiếng động lạ! 👺🎪",
        "Đ*t mẹ, đây là phát ngôn hay tiếng động lạ! 🧠❌",
        "Đ*t mẹ, đây là phát ngôn hay tiếng động lạ! 🤣🍿",
        "Đ*t mẹ, đây là phát ngôn hay tiếng động lạ! 🫠💢",
        "Đ*t mẹ, mày đúng là trùm cuối của sự khó hiểu! 🤡💀",
        "Đ*t mẹ, mày đúng là trùm cuối của sự khó hiểu! 🗿🔥",
        "Đ*t mẹ, mày đúng là trùm cuối của sự khó hiểu! 😂🤏",
        "Đ*t mẹ, mày đúng là trùm cuối của sự khó hiểu! 🥴⚡",
        "Đ*t mẹ, mày đúng là trùm cuối của sự khó hiểu! 🐒💥",
        "Đ*t mẹ, mày đúng là trùm cuối của sự khó hiểu! 🚽😭",
        "Đ*t mẹ, mày đúng là trùm cuối của sự khó hiểu! 👺🎪",
        "Đ*t mẹ, mày đúng là trùm cuối của sự khó hiểu! 🧠❌",
        "Đ*t mẹ, mày đúng là trùm cuối của sự khó hiểu! 🤣🍿",
        "Đ*t mẹ, mày đúng là trùm cuối của sự khó hiểu! 🫠💢",
        "Đ*t mẹ, cái trình này làm tao cạn lời! 🤡💀",
        "Đ*t mẹ, cái trình này làm tao cạn lời! 🗿🔥",
        "Đ*t mẹ, cái trình này làm tao cạn lời! 😂🤏",
        "Đ*t mẹ, cái trình này làm tao cạn lời! 🥴⚡",
        "Đ*t mẹ, cái trình này làm tao cạn lời! 🐒💥",
        "Đ*t mẹ, cái trình này làm tao cạn lời! 🚽😭",
        "Đ*t mẹ, cái trình này làm tao cạn lời! 👺🎪",
        "Đ*t mẹ, cái trình này làm tao cạn lời! 🧠❌",
        "Đ*t mẹ, cái trình này làm tao cạn lời! 🤣🍿",
        "Đ*t mẹ, cái trình này làm tao cạn lời! 🫠💢",
        "Đ*t mẹ, mày vừa mở khóa cấp độ báo đời mới! 🤡💀",
        "Đ*t mẹ, mày vừa mở khóa cấp độ báo đời mới! 🗿🔥",
        "Đ*t mẹ, mày vừa mở khóa cấp độ báo đời mới! 😂🤏",
        "Đ*t mẹ, mày vừa mở khóa cấp độ báo đời mới! 🥴⚡",
        "Đ*t mẹ, mày vừa mở khóa cấp độ báo đời mới! 🐒💥",
        "Đ*t mẹ, mày vừa mở khóa cấp độ báo đời mới! 🚽😭",
        "Đ*t mẹ, mày vừa mở khóa cấp độ báo đời mới! 👺🎪",
        "Đ*t mẹ, mày vừa mở khóa cấp độ báo đời mới! 🧠❌",
        "Đ*t mẹ, mày vừa mở khóa cấp độ báo đời mới! 🤣🍿",
        "Đ*t mẹ, mày vừa mở khóa cấp độ báo đời mới! 🫠💢",
        "Đ*t mẹ, tư duy này chắc chưa qua kiểm duyệt! 🤡💀",
        "Đ*t mẹ, tư duy này chắc chưa qua kiểm duyệt! 🗿🔥",
        "Đ*t mẹ, tư duy này chắc chưa qua kiểm duyệt! 😂🤏",
        "Đ*t mẹ, tư duy này chắc chưa qua kiểm duyệt! 🥴⚡",
        "Đ*t mẹ, tư duy này chắc chưa qua kiểm duyệt! 🐒💥",
        "Đ*t mẹ, tư duy này chắc chưa qua kiểm duyệt! 🚽😭",
        "Đ*t mẹ, tư duy này chắc chưa qua kiểm duyệt! 👺🎪",
        "Đ*t mẹ, tư duy này chắc chưa qua kiểm duyệt! 🧠❌",
        "Đ*t mẹ, tư duy này chắc chưa qua kiểm duyệt! 🤣🍿",
        "Đ*t mẹ, tư duy này chắc chưa qua kiểm duyệt! 🫠💢",
        "Đ*t mẹ, mày làm tao muốn bật chế độ im lặng! 🤡💀",
        "Đ*t mẹ, mày làm tao muốn bật chế độ im lặng! 🗿🔥",
        "Đ*t mẹ, mày làm tao muốn bật chế độ im lặng! 😂🤏",
        "Đ*t mẹ, mày làm tao muốn bật chế độ im lặng! 🥴⚡",
        "Đ*t mẹ, mày làm tao muốn bật chế độ im lặng! 🐒💥",
        "Đ*t mẹ, mày làm tao muốn bật chế độ im lặng! 🚽😭",
        "Đ*t mẹ, mày làm tao muốn bật chế độ im lặng! 👺🎪",
        "Đ*t mẹ, mày làm tao muốn bật chế độ im lặng! 🧠❌",
        "Đ*t mẹ, mày làm tao muốn bật chế độ im lặng! 🤣🍿",
        "Đ*t mẹ, mày làm tao muốn bật chế độ im lặng! 🫠💢",
        "Đ*t mẹ, câu trả lời đang trốn ở hành tinh nào! 🤡💀",
        "Đ*t mẹ, câu trả lời đang trốn ở hành tinh nào! 🗿🔥",
        "Đ*t mẹ, câu trả lời đang trốn ở hành tinh nào! 😂🤏",
        "Đ*t mẹ, câu trả lời đang trốn ở hành tinh nào! 🥴⚡",
        "Đ*t mẹ, câu trả lời đang trốn ở hành tinh nào! 🐒💥",
        "Đ*t mẹ, câu trả lời đang trốn ở hành tinh nào! 🚽😭",
        "Đ*t mẹ, câu trả lời đang trốn ở hành tinh nào! 👺🎪",
        "Đ*t mẹ, câu trả lời đang trốn ở hành tinh nào! 🧠❌",
        "Đ*t mẹ, câu trả lời đang trốn ở hành tinh nào! 🤣🍿",
        "Đ*t mẹ, câu trả lời đang trốn ở hành tinh nào! 🫠💢",
        "Đ*t mẹ, mày đang dùng não bản dùng thử! 🤡💀",
        "Đ*t mẹ, mày đang dùng não bản dùng thử! 🗿🔥",
        "Đ*t mẹ, mày đang dùng não bản dùng thử! 😂🤏",
        "Đ*t mẹ, mày đang dùng não bản dùng thử! 🥴⚡",
        "Đ*t mẹ, mày đang dùng não bản dùng thử! 🐒💥",
        "Đ*t mẹ, mày đang dùng não bản dùng thử! 🚽😭",
        "Đ*t mẹ, mày đang dùng não bản dùng thử! 👺🎪",
        "Đ*t mẹ, mày đang dùng não bản dùng thử! 🧠❌",
        "Đ*t mẹ, mày đang dùng não bản dùng thử! 🤣🍿",
        "Đ*t mẹ, mày đang dùng não bản dùng thử! 🫠💢",
        "Đ*t mẹ, màn trình diễn này xứng đáng có nhạc nền! 🤡💀",
        "Đ*t mẹ, màn trình diễn này xứng đáng có nhạc nền! 🗿🔥",
        "Đ*t mẹ, màn trình diễn này xứng đáng có nhạc nền! 😂🤏",
        "Đ*t mẹ, màn trình diễn này xứng đáng có nhạc nền! 🥴⚡",
        "Đ*t mẹ, màn trình diễn này xứng đáng có nhạc nền! 🐒💥",
        "Đ*t mẹ, màn trình diễn này xứng đáng có nhạc nền! 🚽😭",
        "Đ*t mẹ, màn trình diễn này xứng đáng có nhạc nền! 👺🎪",
        "Đ*t mẹ, màn trình diễn này xứng đáng có nhạc nền! 🧠❌",
        "Đ*t mẹ, màn trình diễn này xứng đáng có nhạc nền! 🤣🍿",
        "Đ*t mẹ, màn trình diễn này xứng đáng có nhạc nền! 🫠💢",
        "Đ*t mẹ, mày khiến Google cũng phải bó tay! 🤡💀",
        "Đ*t mẹ, mày khiến Google cũng phải bó tay! 🗿🔥",
        "Đ*t mẹ, mày khiến Google cũng phải bó tay! 😂🤏",
        "Đ*t mẹ, mày khiến Google cũng phải bó tay! 🥴⚡",
        "Đ*t mẹ, mày khiến Google cũng phải bó tay! 🐒💥",
        "Đ*t mẹ, mày khiến Google cũng phải bó tay! 🚽😭",
        "Đ*t mẹ, mày khiến Google cũng phải bó tay! 👺🎪",
        "Đ*t mẹ, mày khiến Google cũng phải bó tay! 🧠❌",
        "Đ*t mẹ, mày khiến Google cũng phải bó tay! 🤣🍿",
        "Đ*t mẹ, mày khiến Google cũng phải bó tay! 🫠💢",
        "Đ*t mẹ, độ vô lý đã vượt giới hạn vũ trụ! 🤡💀",
        "Đ*t mẹ, độ vô lý đã vượt giới hạn vũ trụ! 🗿🔥",
        "Đ*t mẹ, độ vô lý đã vượt giới hạn vũ trụ! 😂🤏",
        "Đ*t mẹ, độ vô lý đã vượt giới hạn vũ trụ! 🥴⚡",
        "Đ*t mẹ, độ vô lý đã vượt giới hạn vũ trụ! 🐒💥",
        "Đ*t mẹ, độ vô lý đã vượt giới hạn vũ trụ! 🚽😭",
        "Đ*t mẹ, độ vô lý đã vượt giới hạn vũ trụ! 👺🎪",
        "Đ*t mẹ, độ vô lý đã vượt giới hạn vũ trụ! 🧠❌",
        "Đ*t mẹ, độ vô lý đã vượt giới hạn vũ trụ! 🤣🍿",
        "Đ*t mẹ, độ vô lý đã vượt giới hạn vũ trụ! 🫠💢",
        "Đ*t mẹ, mày đang lag hay đang giả vờ vậy! 🤡💀",
        "Đ*t mẹ, mày đang lag hay đang giả vờ vậy! 🗿🔥",
        "Đ*t mẹ, mày đang lag hay đang giả vờ vậy! 😂🤏",
        "Đ*t mẹ, mày đang lag hay đang giả vờ vậy! 🥴⚡",
        "Đ*t mẹ, mày đang lag hay đang giả vờ vậy! 🐒💥",
        "Đ*t mẹ, mày đang lag hay đang giả vờ vậy! 🚽😭",
        "Đ*t mẹ, mày đang lag hay đang giả vờ vậy! 👺🎪",
        "Đ*t mẹ, mày đang lag hay đang giả vờ vậy! 🧠❌",
        "Đ*t mẹ, mày đang lag hay đang giả vờ vậy! 🤣🍿",
        "Đ*t mẹ, mày đang lag hay đang giả vờ vậy! 🫠💢",
        "Đ*t mẹ, cái tự tin này lấy từ đâu ra! 🤡💀",
        "Đ*t mẹ, cái tự tin này lấy từ đâu ra! 🗿🔥",
        "Đ*t mẹ, cái tự tin này lấy từ đâu ra! 😂🤏",
        "Đ*t mẹ, cái tự tin này lấy từ đâu ra! 🥴⚡",
        "Đ*t mẹ, cái tự tin này lấy từ đâu ra! 🐒💥",
        "Đ*t mẹ, cái tự tin này lấy từ đâu ra! 🚽😭",
        "Đ*t mẹ, cái tự tin này lấy từ đâu ra! 👺🎪",
        "Đ*t mẹ, cái tự tin này lấy từ đâu ra! 🧠❌",
        "Đ*t mẹ, cái tự tin này lấy từ đâu ra! 🤣🍿",
        "Đ*t mẹ, cái tự tin này lấy từ đâu ra! 🫠💢",
        "Đ*t mẹ, mày vừa tấu hài mà không cần kịch bản! 🤡💀",
        "Đ*t mẹ, mày vừa tấu hài mà không cần kịch bản! 🗿🔥",
        "Đ*t mẹ, mày vừa tấu hài mà không cần kịch bản! 😂🤏",
        "Đ*t mẹ, mày vừa tấu hài mà không cần kịch bản! 🥴⚡",
        "Đ*t mẹ, mày vừa tấu hài mà không cần kịch bản! 🐒💥",
        "Đ*t mẹ, mày vừa tấu hài mà không cần kịch bản! 🚽😭",
        "Đ*t mẹ, mày vừa tấu hài mà không cần kịch bản! 👺🎪",
        "Đ*t mẹ, mày vừa tấu hài mà không cần kịch bản! 🧠❌",
        "Đ*t mẹ, mày vừa tấu hài mà không cần kịch bản! 🤣🍿",
        "Đ*t mẹ, mày vừa tấu hài mà không cần kịch bản! 🫠💢",
        "Đ*t mẹ, lý lẽ này chắc tải nhầm phiên bản! 🤡💀",
        "Đ*t mẹ, lý lẽ này chắc tải nhầm phiên bản! 🗿🔥",
        "Đ*t mẹ, lý lẽ này chắc tải nhầm phiên bản! 😂🤏",
        "Đ*t mẹ, lý lẽ này chắc tải nhầm phiên bản! 🥴⚡",
        "Đ*t mẹ, lý lẽ này chắc tải nhầm phiên bản! 🐒💥",
        "Đ*t mẹ, lý lẽ này chắc tải nhầm phiên bản! 🚽😭",
        "Đ*t mẹ, lý lẽ này chắc tải nhầm phiên bản! 👺🎪",
        "Đ*t mẹ, lý lẽ này chắc tải nhầm phiên bản! 🧠❌",
        "Đ*t mẹ, lý lẽ này chắc tải nhầm phiên bản! 🤣🍿",
        "Đ*t mẹ, lý lẽ này chắc tải nhầm phiên bản! 🫠💢",
        "Đ*t mẹ, tao xin trao cúp báo thủ cho mày! 🤡💀",
        "Đ*t mẹ, tao xin trao cúp báo thủ cho mày! 🗿🔥",
        "Đ*t mẹ, tao xin trao cúp báo thủ cho mày! 😂🤏",
        "Đ*t mẹ, tao xin trao cúp báo thủ cho mày! 🥴⚡",
        "Đ*t mẹ, tao xin trao cúp báo thủ cho mày! 🐒💥",
        "Đ*t mẹ, tao xin trao cúp báo thủ cho mày! 🚽😭",
        "Đ*t mẹ, tao xin trao cúp báo thủ cho mày! 👺🎪",
        "Đ*t mẹ, tao xin trao cúp báo thủ cho mày! 🧠❌",
        "Đ*t mẹ, tao xin trao cúp báo thủ cho mày! 🤣🍿",
        "Đ*t mẹ, tao xin trao cúp báo thủ cho mày! 🫠💢",
        "Đ*t mẹ, mày làm khán giả cũng phải đứng hình! 🤡💀",
        "Đ*t mẹ, mày làm khán giả cũng phải đứng hình! 🗿🔥",
        "Đ*t mẹ, mày làm khán giả cũng phải đứng hình! 😂🤏",
        "Đ*t mẹ, mày làm khán giả cũng phải đứng hình! 🥴⚡",
        "Đ*t mẹ, mày làm khán giả cũng phải đứng hình! 🐒💥",
        "Đ*t mẹ, mày làm khán giả cũng phải đứng hình! 🚽😭",
        "Đ*t mẹ, mày làm khán giả cũng phải đứng hình! 👺🎪",
        "Đ*t mẹ, mày làm khán giả cũng phải đứng hình! 🧠❌",
        "Đ*t mẹ, mày làm khán giả cũng phải đứng hình! 🤣🍿",
        "Đ*t mẹ, mày làm khán giả cũng phải đứng hình! 🫠💢",
        "Đ*t mẹ, cái đầu đang chạy chế độ tiết kiệm pin! 🤡💀",
        "Đ*t mẹ, cái đầu đang chạy chế độ tiết kiệm pin! 🗿🔥",
        "Đ*t mẹ, cái đầu đang chạy chế độ tiết kiệm pin! 😂🤏",
        "Đ*t mẹ, cái đầu đang chạy chế độ tiết kiệm pin! 🥴⚡",
        "Đ*t mẹ, cái đầu đang chạy chế độ tiết kiệm pin! 🐒💥",
        "Đ*t mẹ, cái đầu đang chạy chế độ tiết kiệm pin! 🚽😭",
        "Đ*t mẹ, cái đầu đang chạy chế độ tiết kiệm pin! 👺🎪",
        "Đ*t mẹ, cái đầu đang chạy chế độ tiết kiệm pin! 🧠❌",
        "Đ*t mẹ, cái đầu đang chạy chế độ tiết kiệm pin! 🤣🍿",
        "Đ*t mẹ, cái đầu đang chạy chế độ tiết kiệm pin! 🫠💢",
        "Đ*t mẹ, mày vừa khiến cuộc hội thoại mất phương hướng! 🤡💀",
        "Đ*t mẹ, mày vừa khiến cuộc hội thoại mất phương hướng! 🗿🔥",
        "Đ*t mẹ, mày vừa khiến cuộc hội thoại mất phương hướng! 😂🤏",
        "Đ*t mẹ, mày vừa khiến cuộc hội thoại mất phương hướng! 🥴⚡",
        "Đ*t mẹ, mày vừa khiến cuộc hội thoại mất phương hướng! 🐒💥",
        "Đ*t mẹ, mày vừa khiến cuộc hội thoại mất phương hướng! 🚽😭",
        "Đ*t mẹ, mày vừa khiến cuộc hội thoại mất phương hướng! 👺🎪",
        "Đ*t mẹ, mày vừa khiến cuộc hội thoại mất phương hướng! 🧠❌",
        "Đ*t mẹ, mày vừa khiến cuộc hội thoại mất phương hướng! 🤣🍿",
        "Đ*t mẹ, mày vừa khiến cuộc hội thoại mất phương hướng! 🫠💢"

    },

    TextFont = Enum.Font.SourceSansBold,
    StripAccents = false,      -- đặt true nếu font không hiện được dấu tiếng Việt

    MaxTextLines = 1000,       -- danh sách tối đa 1000 câu; số nhãn hiển thị vẫn được giới hạn
    MaxOnScreen = 60,          -- số chữ tối đa hiện cùng lúc (1..100). Tự giảm nếu FPS tụt
    LifeMin = 1,               -- thời gian xuất hiện mỗi chữ (giây), khóa trong 1..5
    LifeMax = 5,
    BaseTextSize = 34,
    SizeMinMul = 0.7,          -- chữ nhỏ nhất = BaseTextSize * hệ số này
    SizeMaxMul = 2.0,          -- chữ lớn nhất

    ParticleCount = 56,        -- hạt/orb/sparkle 2D (tự giảm nếu FPS tụt)
    UseLightingFx = true,      -- Bloom + ColorCorrection + SunRays (chỉ phía client)

    -- AN TOÀN THỊ GIÁC: nhịp nhấp nháy luôn bị khóa dưới 3Hz, không có chớp toàn màn hình
    MaxPulseHz = 2.5,

    GuiParentMode = "auto",    -- "auto" (gethui > CoreGui > PlayerGui) | "playergui" | "coregui"
    DisplayOrder = 2147483647, -- cao nhất: UI của game không che được hiệu ứng
}

------------------------------------------------------------------------
-- 2. DỊCH VỤ & TIỆN ÍCH
------------------------------------------------------------------------
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
do
    local waited = 0
    while not LocalPlayer and waited < 30 do
        task.wait(0.25)
        waited = waited + 0.25
        LocalPlayer = Players.LocalPlayer
    end
end
if not LocalPlayer then
    fatal("Không tìm thấy LocalPlayer.")
    return
end

do
    local waited = 0
    while not game:IsLoaded() and waited < 30 do
        task.wait(0.25)
        waited = waited + 0.25
    end
end

local FX_PREFIX = "KaitunFX_"
local rng = Random.new()

local function new(class, props, parent)
    local inst = Instance.new(class)
    if props then
        for k, v in pairs(props) do
            inst[k] = v
        end
    end
    if parent then
        inst.Parent = parent
    end
    return inst
end

local function neon(h, s, v)
    return Color3.fromHSV(h % 1, s or 0.75, v or 1)
end

local function backOut(x)
    local c1 = 1.70158
    local c3 = c1 + 1
    local y = x - 1
    return 1 + c3 * y * y * y + c1 * y * y
end

-- Bỏ dấu tiếng Việt (tùy chọn, phòng font thiếu glyph)
local ACCENT_GROUPS = {
    a = "àáạảãâầấậẩẫăằắặẳẵ", A = "ÀÁẠẢÃÂẦẤẬẨẪĂẰẮẶẲẴ",
    e = "èéẹẻẽêềếệểễ", E = "ÈÉẸẺẼÊỀẾỆỂỄ",
    i = "ìíịỉĩ", I = "ÌÍỊỈĨ",
    o = "òóọỏõôồốộổỗơờớợởỡ", O = "ÒÓỌỎÕÔỒỐỘỔỖƠỜỚỢỞỠ",
    u = "ùúụủũưừứựửữ", U = "ÙÚỤỦŨƯỪỨỰỬỮ",
    y = "ỳýỵỷỹ", Y = "ỲÝỴỶỸ",
    d = "đ", D = "Đ",
}
local ACCENT_MAP = {}
for base, group in pairs(ACCENT_GROUPS) do
    for _, code in utf8.codes(group) do
        ACCENT_MAP[utf8.char(code)] = base
    end
end
local function prepText(text)
    if not CONFIG.StripAccents then
        return text
    end
    return (string.gsub(text, utf8.charpattern, function(ch)
        return ACCENT_MAP[ch]
    end))
end

-- Maid: gom và dọn connection / instance / function
local Maid = {}
Maid.__index = Maid
function Maid.new()
    return setmetatable({ tasks = {} }, Maid)
end
function Maid:Give(item)
    self.tasks[#self.tasks + 1] = item
    return item
end
function Maid:Clean()
    local list = self.tasks
    self.tasks = {}
    for i = #list, 1, -1 do
        local item = list[i]
        local kind = typeof(item)
        if kind == "RBXScriptConnection" then
            pcall(function() item:Disconnect() end)
        elseif kind == "Instance" then
            pcall(function() item:Destroy() end)
        elseif kind == "function" then
            pcall(item)
        end
    end
end

local maid = Maid.new()
local Controller = {}
local reported = {}
local destroyed = false

local function report(tag, err)
    local text = tostring(err)
    local key = tag .. "|" .. text
    if reported[key] then
        return
    end
    reported[key] = true
    warn("[Kaitun GUI][" .. tag .. "] " .. text)
    notify("Kaitun lỗi: " .. tag, string.sub(text, 1, 190), 8)
end

------------------------------------------------------------------------
-- 3. CHUẨN HÓA CẤU HÌNH + DANH SÁCH CHỮ
------------------------------------------------------------------------
local LIFE_MIN = math.clamp(tonumber(CONFIG.LifeMin) or 1, 1, 5)
local LIFE_MAX = math.clamp(tonumber(CONFIG.LifeMax) or 5, LIFE_MIN, 5)
local CAP_MAX = math.clamp(math.floor(tonumber(CONFIG.MaxOnScreen) or 60), 1, 100)
local ORB_MAX = math.clamp(math.floor(tonumber(CONFIG.ParticleCount) or 56), 0, 200)
local PULSE_HZ = math.clamp(tonumber(CONFIG.MaxPulseHz) or 2.5, 0.2, 2.9)
local LINE_LIMIT = math.clamp(math.floor(tonumber(CONFIG.MaxTextLines) or 300), 1, 300)

local LINES = {}
do
    local src = CONFIG.TrollTexts
    if type(src) ~= "table" then
        src = {}
    end
    if #src > LINE_LIMIT then
        warn(string.format("[Kaitun GUI] TrollTexts có %d dòng, chỉ dùng %d dòng đầu.", #src, LINE_LIMIT))
    end
    for i = 1, math.min(#src, LINE_LIMIT) do
        local t = src[i]
        if type(t) == "string" and t ~= "" then
            LINES[#LINES + 1] = prepText(t)
        end
    end
    if #LINES == 0 then
        LINES[1] = "TROLL"
    end
end

local function shuffle(list)
    for i = #list, 2, -1 do
        local j = rng:NextInteger(1, i)
        list[i], list[j] = list[j], list[i]
    end
end

-- "Bộ bài" chữ: mỗi dòng được dùng đều nhau trước khi xáo lại
local deck, deckPtr = {}, 0
local function nextLine()
    if deckPtr >= #deck then
        deck = {}
        for i = 1, #LINES do
            deck[i] = i
        end
        shuffle(deck)
        deckPtr = 0
    end
    deckPtr = deckPtr + 1
    return LINES[deck[deckPtr]]
end

-- Lưới vị trí xáo trộn: phủ đều toàn màn hình, không dồn một chỗ
local COLS, ROWS = 6, 10
local cellOrder, cellPtr = {}, 0
local function nextCell()
    if cellPtr >= #cellOrder then
        cellOrder = {}
        for cx = 0, COLS - 1 do
            for cy = 0, ROWS - 1 do
                cellOrder[#cellOrder + 1] = { cx, cy }
            end
        end
        shuffle(cellOrder)
        cellPtr = 0
    end
    cellPtr = cellPtr + 1
    return cellOrder[cellPtr]
end

------------------------------------------------------------------------
-- 4. GẮN GUI
------------------------------------------------------------------------
local function guiContainers()
    local list = {}
    local mode = string.lower(tostring(CONFIG.GuiParentMode))
    if mode ~= "playergui" and mode ~= "coregui" and type(gethui) == "function" then
        local ok, h = pcall(gethui)
        if ok and typeof(h) == "Instance" then
            list[#list + 1] = h
        end
    end
    if mode ~= "playergui" then
        local ok, cg = pcall(function() return game:GetService("CoreGui") end)
        if ok and typeof(cg) == "Instance" then
            list[#list + 1] = cg
        end
    end
    if mode ~= "coregui" then
        local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 5)
        if pg then
            list[#list + 1] = pg
        end
    end
    return list
end

local function sweepOld()
    local targets = { Lighting }
    for _, c in ipairs(guiContainers()) do
        targets[#targets + 1] = c
    end
    for _, parent in ipairs(targets) do
        pcall(function()
            for _, child in ipairs(parent:GetChildren()) do
                if string.sub(child.Name, 1, #FX_PREFIX) == FX_PREFIX then
                    child:Destroy()
                end
            end
        end)
    end
end

local function mountGui(gui)
    for _, p in ipairs(guiContainers()) do
        local ok = pcall(function() gui.Parent = p end)
        if ok and gui.Parent == p then
            return p
        end
    end
    return nil
end

------------------------------------------------------------------------
-- 5. DỰNG HIỆU ỨNG
------------------------------------------------------------------------
sweepOld()

local gui = new("ScreenGui", {
    Name = FX_PREFIX .. "Main", ResetOnSpawn = false, IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
pcall(function() gui.DisplayOrder = CONFIG.DisplayOrder end)
pcall(function() gui.ScreenInsets = Enum.ScreenInsets.None end)
pcall(function() gui.OnTopOfCoreGui = true end)

local mountedIn = mountGui(gui)
if not mountedIn then
    gui:Destroy()
    fatal("Không gắn được ScreenGui vào gethui/CoreGui/PlayerGui.")
    return
end
maid:Give(gui)

local function layer(name, z)
    return new("Frame", {
        Name = name, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
        BorderSizePixel = 0, Active = false, ZIndex = z,
    }, gui)
end

local washLayer = layer("Wash", 1)
local edgeLayer = layer("Edges", 2)
local orbLayer = layer("Orbs", 3)
local sweepLayer = layer("Sweep", 4)
local textLayer = layer("Texts", 5)

-- Lớp phủ màu chuyển sắc (mờ, đổi chậm, KHÔNG chớp)
local wash = new("Frame", {
    Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1),
    BackgroundTransparency = 0.8, BorderSizePixel = 0,
}, washLayer)
local washGrad = new("UIGradient", { Rotation = 0 }, wash)

-- Viền tối/neon (vignette)
local edges = {}
do
    local specs = {
        { Vector2.new(0, 0), UDim2.fromScale(0, 0), UDim2.fromScale(1, 0.2), 90 },
        { Vector2.new(0, 1), UDim2.fromScale(0, 1), UDim2.fromScale(1, 0.2), 270 },
        { Vector2.new(0, 0), UDim2.fromScale(0, 0), UDim2.fromScale(0.12, 1), 0 },
        { Vector2.new(1, 0), UDim2.fromScale(1, 0), UDim2.fromScale(0.12, 1), 180 },
    }
    for i, s in ipairs(specs) do
        local f = new("Frame", {
            AnchorPoint = s[1], Position = s[2], Size = s[3],
            BackgroundColor3 = Color3.new(1, 0, 1), BorderSizePixel = 0,
        }, edgeLayer)
        new("UIGradient", {
            Rotation = s[4],
            Transparency = NumberSequence.new(0.4, 1),
        }, f)
        edges[i] = f
    end
end

-- Vệt sáng quét chéo
local sweepBar = new("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromScale(0.16, 1.8),
    Position = UDim2.fromScale(-0.4, 0.5), Rotation = 20,
    BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.82,
    BorderSizePixel = 0, Visible = false,
}, sweepLayer)
new("UIGradient", {
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(1, 1),
    }),
}, sweepBar)

-- Hạt 2D: orb tròn + sparkle hình thoi
local orbs = {}
for i = 1, ORB_MAX do
    local sparkle = (i % 2 == 0)
    local size = sparkle and rng:NextInteger(6, 14) or rng:NextInteger(14, 46)
    local f = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(size, size),
        BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.6,
        BorderSizePixel = 0, Rotation = sparkle and 45 or 0, Visible = false,
    }, orbLayer)
    if not sparkle then
        new("UICorner", { CornerRadius = UDim.new(1, 0) }, f)
    end
    orbs[i] = {
        f = f, sparkle = sparkle,
        x = rng:NextNumber(0, 1), y = rng:NextNumber(0, 1),
        spd = rng:NextNumber(0.03, 0.12), sway = rng:NextNumber(0.01, 0.05),
        wf = rng:NextNumber(0.4, 1.4), ph = rng:NextNumber(0, 6.28),
        hue = rng:NextNumber(0, 1), hz = rng:NextNumber(0.3, PULSE_HZ),
    }
end

-- Hiệu ứng ánh sáng phía client (xóa sạch khi kết thúc)
local bloom, cc, sunrays
if CONFIG.UseLightingFx then
    local ok, err = pcall(function()
        bloom = maid:Give(new("BloomEffect", {
            Name = FX_PREFIX .. "Bloom", Intensity = 1.1, Size = 28, Threshold = 0.85,
        }, Lighting))
        cc = maid:Give(new("ColorCorrectionEffect", {
            Name = FX_PREFIX .. "CC", Saturation = 0.3, Contrast = 0.1, Brightness = 0.02,
        }, Lighting))
        sunrays = maid:Give(new("SunRaysEffect", {
            Name = FX_PREFIX .. "Sun", Intensity = 0.12, Spread = 0.8,
        }, Lighting))
    end)
    if not ok then
        report("Lighting", err)
    end
end

------------------------------------------------------------------------
-- 6. HỆ THỐNG CHỮ SPAM (pool tái sử dụng, tối đa 200 nhãn tái sử dụng)
------------------------------------------------------------------------
local pool = {}   -- nhãn đã tạo
local free = {}   -- nhãn rảnh
local active = {} -- nhãn đang hiện

local function acquire()
    local e = table.remove(free)
    if e then
        return e
    end
    if #pool >= 200 then
        return nil
    end
    local label = new("TextLabel", {
        BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
        AutomaticSize = Enum.AutomaticSize.XY, Size = UDim2.fromOffset(0, 0),
        TextWrapped = false, RichText = false, Font = CONFIG.TextFont, TextSize = 32,
        TextColor3 = Color3.new(1, 1, 1), Text = "", Visible = false, Active = false,
    }, textLayer)
    local scale = new("UIScale", { Scale = 1 }, label)
    local strokeObj = new("UIStroke", {
        Thickness = 3, Color = Color3.new(1, 0, 1), Transparency = 0.3,
    }, label)
    e = { label = label, scale = scale, stroke = strokeObj }
    pool[#pool + 1] = e
    return e
end

local function release(e, index)
    e.label.Visible = false
    table.remove(active, index)
    free[#free + 1] = e
end

local function spawnText(now, viewScale)
    local e = acquire()
    if not e then
        return false
    end
    local cell = nextCell()
    local x = math.clamp((cell[1] + rng:NextNumber(0.1, 0.9)) / COLS, 0.05, 0.95)
    local y = math.clamp((cell[2] + rng:NextNumber(0.1, 0.9)) / ROWS, 0.04, 0.96)

    e.born = now
    e.life = rng:NextNumber(LIFE_MIN, LIFE_MAX)
    e.x, e.y = x, y
    e.vx = rng:NextNumber(-0.05, 0.05)
    e.vy = rng:NextNumber(-0.06, 0.03)
    e.rot = rng:NextNumber(-14, 14)
    e.rotSpd = rng:NextNumber(1, 3)
    e.wob = rng:NextNumber(0.8, 2.2)
    e.ph = rng:NextNumber(0, 6.28)
    e.size = rng:NextNumber(CONFIG.SizeMinMul, CONFIG.SizeMaxMul)
    e.hue = rng:NextNumber(0, 1)
    e.hueSpd = rng:NextNumber(0.15, 0.5)
    e.hz = rng:NextNumber(0.6, PULSE_HZ)

    local lbl = e.label
    lbl.Text = nextLine()
    lbl.TextSize = math.clamp(math.floor(CONFIG.BaseTextSize * viewScale), 14, 120)
    lbl.Position = UDim2.fromScale(x, y)
    lbl.TextTransparency = 1
    e.scale.Scale = 0.01
    lbl.Visible = true
    active[#active + 1] = e
    return true
end

------------------------------------------------------------------------
-- 7. VÒNG LẶP DUY NHẤT (animation + spawn + điều tiết tải)
------------------------------------------------------------------------
local startClock = os.clock()
local fps, baseline, baselineSet = 60, 60, false
local quality = 1
local govAcc, slowAcc, mountAcc = 0, 0, 0
local spawnAcc = 0
local errCount = 0
local sweepT0 = startClock

local function step(dt)
    local now = os.clock()
    local age = now - startClock
    dt = math.clamp(dt, 1 / 240, 0.5)

    -- FPS trung bình + bộ điều tiết tải
    fps = fps * 0.9 + (1 / dt) * 0.1
    if not baselineSet and age >= 0.6 then
        baseline = math.max(20, fps)
        baselineSet = true
    end
    govAcc = govAcc + dt
    if govAcc >= 0.5 then
        govAcc = 0
        if baselineSet then
            if fps < baseline * 0.6 then
                quality = math.max(0.12, quality * 0.8)
            elseif fps > baseline * 0.85 then
                quality = math.min(1, quality + 0.05)
            end
        end
    end
    local ramp = math.clamp(age / 2, 0.1, 1)
    ramp = ramp * ramp
    local eff = quality * ramp
    local cap = math.max(4, math.floor(CAP_MAX * eff))
    local orbN = math.min(ORB_MAX, math.max(0, math.floor(ORB_MAX * eff)))

    -- Giữ GUI sống (nếu bị gỡ khỏi container thì gắn lại)
    mountAcc = mountAcc + dt
    if mountAcc >= 1 then
        mountAcc = 0
        if gui.Parent == nil then
            mountGui(gui)
        end
    end

    -- Kích thước màn hình
    local vp = gui.AbsoluteSize
    if vp.X < 10 or vp.Y < 10 then
        return
    end
    local viewScale = math.clamp(math.min(vp.X, vp.Y) / 720, 0.6, 1.8)

    -- Spawn chữ (phân bố đều theo lưới)
    local avgLife = (LIFE_MIN + LIFE_MAX) * 0.5
    spawnAcc = spawnAcc + dt * (cap / avgLife) * 1.15
    local guard = 0
    while spawnAcc >= 1 and guard < 8 do
        spawnAcc = spawnAcc - 1
        guard = guard + 1
        if #active < cap then
            if not spawnText(now, viewScale) then
                break
            end
        end
    end
    if spawnAcc > 4 then
        spawnAcc = 4
    end

    -- Animation từng chữ
    for i = #active, 1, -1 do
        local e = active[i]
        local a = now - e.born
        local t = a / e.life
        if t >= 1 then
            release(e, i)
        else
            local fi = math.min(t / 0.18, 1)
            local fo = math.min((1 - t) / 0.25, 1)
            local alpha = math.min(fi, fo)
            local pulse = 1 + 0.1 * math.sin(a * 6.2832 * e.hz + e.ph)
            local outShrink = 0.7 + 0.3 * fo
            local lbl = e.label
            e.scale.Scale = math.max(0.01, e.size * backOut(fi) * pulse * outShrink)
            lbl.Position = UDim2.fromScale(
                e.x + e.vx * a + math.sin(a * e.wob + e.ph) * 0.012,
                e.y + e.vy * a + math.cos(a * e.wob + e.ph) * 0.012
            )
            lbl.Rotation = e.rot + math.sin(a * e.rotSpd) * 5
            local h = e.hue + a * e.hueSpd
            lbl.TextColor3 = neon(h, 0.22, 1)
            lbl.TextTransparency = 1 - alpha
            local glow = 0.5 + 0.5 * math.sin(a * 6.2832 * e.hz * 0.5 + e.ph)
            e.stroke.Color = neon(h + 0.08, 0.9, 1)
            e.stroke.Thickness = 2 + 3 * glow
            e.stroke.Transparency = 1 - alpha * (0.55 + 0.3 * glow)
        end
    end

    -- Hạt 2D
    for i = 1, ORB_MAX do
        local o = orbs[i]
        if i <= orbN then
            o.y = o.y - o.spd * dt
            if o.y < -0.06 then
                o.y = 1.06
                o.x = rng:NextNumber(0, 1)
            end
            local px = o.x + math.sin(now * o.wf + o.ph) * o.sway
            local f = o.f
            f.Visible = true
            f.Position = UDim2.fromScale(px, o.y)
            f.BackgroundColor3 = neon(o.hue + now * 0.1, 0.7, 1)
            local tw = 0.5 + 0.5 * math.sin(now * 6.2832 * o.hz + o.ph)
            f.BackgroundTransparency = o.sparkle and (0.2 + 0.6 * tw) or (0.55 + 0.25 * tw)
        elseif o.f.Visible then
            o.f.Visible = false
        end
    end

    -- Lớp phủ màu, vignette, vệt sáng, hậu kỳ (cập nhật ~15 lần/giây)
    slowAcc = slowAcc + dt
    if slowAcc >= 0.066 then
        slowAcc = 0
        local h = (now * 0.06) % 1
        washGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, neon(h)),
            ColorSequenceKeypoint.new(0.5, neon(h + 0.33)),
            ColorSequenceKeypoint.new(1, neon(h + 0.66)),
        })
        washGrad.Rotation = (now * 20) % 360
        wash.BackgroundTransparency = 0.8 + 0.05 * math.sin(now * 6.2832 * 0.2)
        for i = 1, 4 do
            edges[i].BackgroundColor3 = neon(h + 0.15 * i, 0.85, 1)
        end
        if bloom then
            bloom.Intensity = 1.1 + 0.2 * math.sin(now * 6.2832 * 0.25)
        end
        if cc then
            cc.TintColor = neon(h + 0.5, 0.12, 1)
        end
    end

    local cyc = (now - sweepT0) % 6
    if cyc < 3.5 then
        sweepBar.Visible = true
        sweepBar.Position = UDim2.fromScale(-0.3 + 1.6 * (cyc / 3.5), 0.5)
    elseif sweepBar.Visible then
        sweepBar.Visible = false
    end
end

------------------------------------------------------------------------
-- 8. GIẢI PHÓNG TÀI NGUYÊN
------------------------------------------------------------------------
local function destroyAll()
    if destroyed then
        return
    end
    destroyed = true
    maid:Clean()
    active, free, pool, orbs = {}, {}, {}, {}
    if env.KaitunTroll == Controller then
        env.KaitunTroll = nil
    end
end

function Controller.Destroy()
    destroyAll()
end

function Controller.Diag()
    return string.format(
        "Kaitun v%s | FPS %.0f (base %.0f) | quality %.2f | chữ %d/%d | dòng %d | gắn vào %s",
        VERSION, fps, baseline, quality, #active, CAP_MAX, #LINES, tostring(mountedIn)
    )
end

maid:Give(RunService.Heartbeat:Connect(function(dt)
    if destroyed then
        return
    end
    local ok, err = pcall(step, dt)
    if not ok then
        errCount = errCount + 1
        report("Frame", err)
        if errCount >= 5 then
            warn("[Kaitun GUI] Quá nhiều lỗi, dừng hiệu ứng để bảo vệ game.")
            destroyAll()
        end
    end
end))

-- Thoát game / rời phiên chơi => dọn sạch
pcall(function()
    maid:Give(game.Close:Connect(destroyAll))
end)
maid:Give(Players.PlayerRemoving:Connect(function(p)
    if p == LocalPlayer then
        destroyAll()
    end
end))
maid:Give(LocalPlayer.AncestryChanged:Connect(function(_, parent)
    if parent == nil then
        destroyAll()
    end
end))

env.KaitunTroll = Controller
print("[Kaitun GUI] Đã tự khởi chạy. " .. Controller.Diag())
