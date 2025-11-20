require "shrine"
require "shrine/storage/file_system"

Shrine.storages = {
  cache: Shrine::Storage::FileSystem.new("public", prefix: "upload/cache"), # 一時保存
  store: Shrine::Storage::FileSystem.new("public", prefix: "uploads") # 永続保存
}

Shrine.plugin :activerecord
Shrine.plugin :cached_attachment_data
Shrine.plugin :restore_cached_data