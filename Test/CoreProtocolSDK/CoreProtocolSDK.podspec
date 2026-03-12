Pod::Spec.new do |s|
  s.name             = 'CoreProtocolSDK'
  s.version          = '0.1.0'
  s.summary          = 'Shared protocol SDK.'
  s.description      = 'Shared protocols for MainSDK and channel SDKs.'
  s.homepage         = 'https://example.com/coreprotocolsdk'
  s.license          = { :type => 'MIT', :text => 'MIT' }
  s.author           = { 'wjf' => 'wjf@example.com' }
  s.platform         = :ios, '13.0'
  s.source           = { :path => '.' }
  s.source_files     = 'CoreProtocolSDK.h', 'InternalProtocols.h', 'CoreProtocolSDK.m'
  s.public_header_files = 'CoreProtocolSDK.h', 'InternalProtocols.h'
  s.requires_arc     = true
end
