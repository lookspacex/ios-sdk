Pod::Spec.new do |s|
  s.name             = 'TwoSDK'
  s.version          = '0.1.0'
  s.summary          = 'Second channel SDK.'
  s.description      = 'Second channel SDK for aggregation demo.'
  s.homepage         = 'https://example.com/twosdk'
  s.license          = { :type => 'MIT', :text => 'MIT' }
  s.author           = { 'wjf' => 'wjf@example.com' }
  s.platform         = :ios, '13.0'
  s.source           = { :path => '.' }
  s.source_files     = 'TwoSDK.h', 'TwoSDK.m', 'TwoSDKTool.h', 'TwoSDKTool.m'
  s.public_header_files = 'TwoSDK.h'
  s.requires_arc     = true
  s.dependency 'CoreProtocolSDK', '~> 0.1.0'
end
