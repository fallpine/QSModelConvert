Pod::Spec.new do |spec|
  spec.name         = "QSModelConvert"
  spec.version      = "1.0.0"
  spec.summary      = "数据模型转换"
  spec.description  = "数据模型转换工具，模型类需要遵循Codable协议"
  spec.homepage     = "https://github.com/fallpine/QSModelConvert"
  spec.license      = { :type => "MIT", :file => "LICENSE" }
  spec.author             = { "QiuSongChen" => "791589545@qq.com" }
  spec.ios.deployment_target     = "15.0"
  spec.watchos.deployment_target = "8.0"
  spec.source       = { :git => "https://github.com/fallpine/QSModelConvert.git", :tag => "#{spec.version}" }
  spec.swift_version = '5'
  spec.source_files  = "QSModelConvert/QSModelConvert/Tool/*.{swift}"
end
