local addonName = ...

local L = LibStub("AceLocale-3.0"):NewLocale(addonName, "zhCN")
if not L then return end

--Profile import error handling:
L["import_empty_string_error"] = "未提供导入字符串，已中止"
L["import_decoding_failed_error"] = "解码失败，已中止"
L["import_uncompression_failed_error"] = "解压失败，已中止"
L["invalid_profile_error"] = "无效配置文件，已中止"
--Options UI:
L["options_not_loaded_error"] = "无法加载 %s：%s"
