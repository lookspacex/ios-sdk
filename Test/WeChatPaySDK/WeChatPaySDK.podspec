Pod::Spec.new do |s|
  s.name             = 'WeChatPaySDK'
  s.version          = '0.1.0'
  s.summary          = 'WeChat pay channel SDK wrapper.'
  s.description      = 'WeChat pay channel SDK wrapper for aggregation demo.'
  s.homepage         = 'https://example.com/wechatpaysdk'
  s.license          = { :type => 'MIT', :text => 'MIT' }
  s.author           = { 'wjf' => 'wjf@example.com' }
  s.platform         = :ios, '13.0'
  s.source           = { :path => '.' }
  s.source_files     = 'WeChatPaySDK.h', 'WeChatPaySDK.m'
  s.public_header_files = 'WeChatPaySDK.h'
  s.requires_arc     = true
  s.dependency 'CoreProtocolSDK', '~> 0.1.0'
end
