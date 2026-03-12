Pod::Spec.new do |s|
  s.name             = 'FirstSDK'
  s.version          = '0.1.0'
  s.summary          = 'First channel SDK.'
  s.description      = 'First channel SDK for aggregation demo.'
  s.homepage         = 'https://example.com/firstsdk'
  s.license          = { :type => 'MIT', :text => 'MIT' }
  s.author           = { 'wjf' => 'wjf@example.com' }
  s.platform         = :ios, '13.0'
  s.source           = { :path => '.' }
  s.source_files     = 'FirstSDK.h', 'FirstSDK.m', 'FirstSDKTool.h', 'FirstSDKTool.m'
  s.public_header_files = 'FirstSDK.h'
  s.requires_arc     = true
  s.dependency 'CoreProtocolSDK', '~> 0.1.0'
end
