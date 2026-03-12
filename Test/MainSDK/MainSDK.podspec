Pod::Spec.new do |s|
  s.name             = 'MainSDK'
  s.version          = '0.1.0'
  s.summary          = 'Aggregation SDK.'
  s.description      = 'Main base SDK used by channel SDKs.'
  s.homepage         = 'https://example.com/mainsdk'
  s.license          = { :type => 'MIT', :text => 'MIT' }
  s.author           = { 'wjf' => 'wjf@example.com' }
  s.platform         = :ios, '13.0'
  s.source           = { :path => '.' }
  s.source_files     = 'MainSDK.h', 'MainSDKTool.h', 'MainSDKTool.m'
  s.public_header_files = 'MainSDK.h', 'MainSDKTool.h'
  s.requires_arc     = true
  s.dependency 'CoreProtocolSDK', '~> 0.1.0'
end
