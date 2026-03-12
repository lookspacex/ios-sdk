Pod::Spec.new do |s|
  s.name             = 'AlipaySDK'
  s.version          = '0.1.0'
  s.summary          = 'Alipay channel SDK wrapper.'
  s.description      = 'Alipay channel SDK wrapper for aggregation demo.'
  s.homepage         = 'https://example.com/alipaysdk'
  s.license          = { :type => 'MIT', :text => 'MIT' }
  s.author           = { 'wjf' => 'wjf@example.com' }
  s.platform         = :ios, '13.0'
  s.source           = { :path => '.' }
  s.source_files     = 'AlipaySDK.h', 'AlipaySDK.m'
  s.public_header_files = 'AlipaySDK.h'
  s.requires_arc     = true
  s.dependency 'CoreProtocolSDK', '~> 0.1.0'
end
