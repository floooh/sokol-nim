## machine generated, do not edit
when defined(nimony):
  {.feature: "lenientconverters".}

when not defined(nimony):
  import std/macros
  macro requires(condition: untyped, body: untyped): untyped =
    result = body
    let assertStmt = quote do:
      static:
        doAssert `condition`, "Precondition failed: " + astToStr(`condition`)
    result.body.insert(0, assertStmt)

type Buffer* = object
  id*:uint32

type Image* = object
  id*:uint32

type Sampler* = object
  id*:uint32

type Shader* = object
  id*:uint32

type Pipeline* = object
  id*:uint32

type View* = object
  id*:uint32

type Range* = object
  `addr`*:nil pointer
  size*:int

const
  invalidId* = 0
  numInflightFrames* = 2
  maxColorAttachments* = 8
  maxUniformblockMembers* = 16
  maxVertexAttributes* = 16
  maxVertexbufferBindslots* = 8
  maxUniformblockBindslots* = 8
  maxViewBindslots* = 32
  maxSamplerBindslots* = 14
  maxTextureSamplerPairs* = 32
  maxPortableColorAttachments* = 4
  maxPortableTextureBindingsPerStage* = 16
  maxPortableStoragebufferBindingsPerStage* = 8
  maxPortableStorageimageBindingsPerStage* = 4

type Color* = object
  r*:float32
  g*:float32
  b*:float32
  a*:float32

type
  Backend* {.size:sizeof(int32).} = enum
    backendGlcore,
    backendGles3,
    backendD3d11,
    backendMetalIos,
    backendMetalMacos,
    backendMetalSimulator,
    backendWgpu,
    backendVulkan,
    backendDummy,

type
  PixelFormat* {.size:sizeof(int32).} = enum
    pixelFormatDefault,
    pixelFormatNone,
    pixelFormatR8,
    pixelFormatR8sn,
    pixelFormatR8ui,
    pixelFormatR8si,
    pixelFormatR16,
    pixelFormatR16sn,
    pixelFormatR16ui,
    pixelFormatR16si,
    pixelFormatR16f,
    pixelFormatRg8,
    pixelFormatRg8sn,
    pixelFormatRg8ui,
    pixelFormatRg8si,
    pixelFormatR32ui,
    pixelFormatR32si,
    pixelFormatR32f,
    pixelFormatRg16,
    pixelFormatRg16sn,
    pixelFormatRg16ui,
    pixelFormatRg16si,
    pixelFormatRg16f,
    pixelFormatRgba8,
    pixelFormatSrgb8a8,
    pixelFormatRgba8sn,
    pixelFormatRgba8ui,
    pixelFormatRgba8si,
    pixelFormatBgra8,
    pixelFormatSbgr8a8,
    pixelFormatRgb10a2,
    pixelFormatRg11b10f,
    pixelFormatRgb9e5,
    pixelFormatRg32ui,
    pixelFormatRg32si,
    pixelFormatRg32f,
    pixelFormatRgba16,
    pixelFormatRgba16sn,
    pixelFormatRgba16ui,
    pixelFormatRgba16si,
    pixelFormatRgba16f,
    pixelFormatRgba32ui,
    pixelFormatRgba32si,
    pixelFormatRgba32f,
    pixelFormatDepth,
    pixelFormatDepthStencil,
    pixelFormatDepth16,
    pixelFormatDepth32f,
    pixelFormatBc1Rgba,
    pixelFormatBc2Rgba,
    pixelFormatBc3Rgba,
    pixelFormatBc3Srgba,
    pixelFormatBc4R,
    pixelFormatBc4Rsn,
    pixelFormatBc5Rg,
    pixelFormatBc5Rgsn,
    pixelFormatBc6hRgbf,
    pixelFormatBc6hRgbuf,
    pixelFormatBc7Rgba,
    pixelFormatBc7Srgba,
    pixelFormatEtc2Rgb8,
    pixelFormatEtc2Srgb8,
    pixelFormatEtc2Rgb8a1,
    pixelFormatEtc2Rgba8,
    pixelFormatEtc2Srgb8a8,
    pixelFormatEacR11,
    pixelFormatEacR11sn,
    pixelFormatEacRg11,
    pixelFormatEacRg11sn,
    pixelFormatAstc4x4Rgba,
    pixelFormatAstc4x4Srgba,

type PixelformatInfo* = object
  sample*:bool
  filter*:bool
  render*:bool
  blend*:bool
  msaa*:bool
  depth*:bool
  compressed*:bool
  read*:bool
  write*:bool
  bytesPerPixel*:int32

type Features* = object
  originTopLeft*:bool
  imageClampToBorder*:bool
  mrtIndependentBlendState*:bool
  mrtIndependentWriteMask*:bool
  compute*:bool
  msaaTextureBindings*:bool
  separateBufferTypes*:bool
  drawBaseVertex*:bool
  drawBaseInstance*:bool
  drawIndirectBaseInstance*:bool
  drawIndirectIndexBufferOffset*:bool
  dualSourceBlending*:bool
  vertexformatInt10N2*:bool
  copyBufferToImageRelaxedBufferType*:bool
  copyBufferToImageRelaxedBytesPerRow*:bool
  copyImageToImageRelaxedPixelFormat*:bool
  glTextureViews*:bool

type Limits* = object
  maxImageSize2d*:int32
  maxImageSizeCube*:int32
  maxImageSize3d*:int32
  maxImageSizeArray*:int32
  maxImageArrayLayers*:int32
  maxVertexAttrs*:int32
  maxColorAttachments*:int32
  maxTextureBindingsPerStage*:int32
  maxStorageBufferBindingsPerStage*:int32
  maxStorageImageBindingsPerStage*:int32
  glMaxVertexUniformComponents*:int32
  glMaxCombinedTextureImageUnits*:int32
  d3d11MaxUnorderedAccessViews*:int32
  vkMinUniformBufferOffsetAlignment*:int32

type
  ResourceState* {.size:sizeof(int32).} = enum
    resourceStateInitial,
    resourceStateAlloc,
    resourceStateUnsealed,
    resourceStateValid,
    resourceStateFailed,
    resourceStateInvalid,

type
  IndexType* {.size:sizeof(int32).} = enum
    indexTypeDefault,
    indexTypeNone,
    indexTypeUint16,
    indexTypeUint32,

type
  ImageType* {.size:sizeof(int32).} = enum
    imageTypeDefault,
    imageType2d,
    imageTypeCube,
    imageType3d,
    imageTypeArray,

type
  ImageSampleType* {.size:sizeof(int32).} = enum
    imageSampleTypeDefault,
    imageSampleTypeFloat,
    imageSampleTypeDepth,
    imageSampleTypeSint,
    imageSampleTypeUint,
    imageSampleTypeUnfilterableFloat,

type
  SamplerType* {.size:sizeof(int32).} = enum
    samplerTypeDefault,
    samplerTypeFiltering,
    samplerTypeNonfiltering,
    samplerTypeComparison,

type
  PrimitiveType* {.size:sizeof(int32).} = enum
    primitiveTypeDefault,
    primitiveTypePoints,
    primitiveTypeLines,
    primitiveTypeLineStrip,
    primitiveTypeTriangles,
    primitiveTypeTriangleStrip,

type
  Filter* {.size:sizeof(int32).} = enum
    filterDefault,
    filterNearest,
    filterLinear,

type
  Wrap* {.size:sizeof(int32).} = enum
    wrapDefault,
    wrapRepeat,
    wrapClampToEdge,
    wrapClampToBorder,
    wrapMirroredRepeat,

type
  BorderColor* {.size:sizeof(int32).} = enum
    borderColorDefault,
    borderColorTransparentBlack,
    borderColorOpaqueBlack,
    borderColorOpaqueWhite,

type
  VertexFormat* {.size:sizeof(int32).} = enum
    vertexFormatInvalid,
    vertexFormatFloat,
    vertexFormatFloat2,
    vertexFormatFloat3,
    vertexFormatFloat4,
    vertexFormatInt,
    vertexFormatInt2,
    vertexFormatInt3,
    vertexFormatInt4,
    vertexFormatUint,
    vertexFormatUint2,
    vertexFormatUint3,
    vertexFormatUint4,
    vertexFormatByte4,
    vertexFormatByte4n,
    vertexFormatUbyte4,
    vertexFormatUbyte4n,
    vertexFormatShort2,
    vertexFormatShort2n,
    vertexFormatUshort2,
    vertexFormatUshort2n,
    vertexFormatShort4,
    vertexFormatShort4n,
    vertexFormatUshort4,
    vertexFormatUshort4n,
    vertexFormatInt10N2,
    vertexFormatUint10N2,
    vertexFormatHalf2,
    vertexFormatHalf4,

type
  VertexStep* {.size:sizeof(int32).} = enum
    vertexStepDefault,
    vertexStepPerVertex,
    vertexStepPerInstance,

type
  UniformType* {.size:sizeof(int32).} = enum
    uniformTypeInvalid,
    uniformTypeFloat,
    uniformTypeFloat2,
    uniformTypeFloat3,
    uniformTypeFloat4,
    uniformTypeInt,
    uniformTypeInt2,
    uniformTypeInt3,
    uniformTypeInt4,
    uniformTypeMat4,

type
  UniformLayout* {.size:sizeof(int32).} = enum
    uniformLayoutDefault,
    uniformLayoutNative,
    uniformLayoutStd140,

type
  CullMode* {.size:sizeof(int32).} = enum
    cullModeDefault,
    cullModeNone,
    cullModeFront,
    cullModeBack,

type
  FaceWinding* {.size:sizeof(int32).} = enum
    faceWindingDefault,
    faceWindingCcw,
    faceWindingCw,

type
  CompareFunc* {.size:sizeof(int32).} = enum
    compareFuncDefault,
    compareFuncNever,
    compareFuncLess,
    compareFuncEqual,
    compareFuncLessEqual,
    compareFuncGreater,
    compareFuncNotEqual,
    compareFuncGreaterEqual,
    compareFuncAlways,

type
  StencilOp* {.size:sizeof(int32).} = enum
    stencilOpDefault,
    stencilOpKeep,
    stencilOpZero,
    stencilOpReplace,
    stencilOpIncrClamp,
    stencilOpDecrClamp,
    stencilOpInvert,
    stencilOpIncrWrap,
    stencilOpDecrWrap,

type
  BlendFactor* {.size:sizeof(int32).} = enum
    blendFactorDefault,
    blendFactorZero,
    blendFactorOne,
    blendFactorSrcColor,
    blendFactorOneMinusSrcColor,
    blendFactorSrcAlpha,
    blendFactorOneMinusSrcAlpha,
    blendFactorDstColor,
    blendFactorOneMinusDstColor,
    blendFactorDstAlpha,
    blendFactorOneMinusDstAlpha,
    blendFactorSrcAlphaSaturated,
    blendFactorBlendColor,
    blendFactorOneMinusBlendColor,
    blendFactorBlendAlpha,
    blendFactorOneMinusBlendAlpha,
    blendFactorSrc1Color,
    blendFactorOneMinusSrc1Color,
    blendFactorSrc1Alpha,
    blendFactorOneMinusSrc1Alpha,

type
  BlendOp* {.size:sizeof(int32).} = enum
    blendOpDefault,
    blendOpAdd,
    blendOpSubtract,
    blendOpReverseSubtract,
    blendOpMin,
    blendOpMax,

type
  ColorMask* {.size:sizeof(int32).} = enum
    colorMaskDefault = 0,
    colorMaskR = 1,
    colorMaskG = 2,
    colorMaskRg = 3,
    colorMaskB = 4,
    colorMaskRb = 5,
    colorMaskGb = 6,
    colorMaskRgb = 7,
    colorMaskA = 8,
    colorMaskRa = 9,
    colorMaskGa = 10,
    colorMaskRga = 11,
    colorMaskBa = 12,
    colorMaskRba = 13,
    colorMaskGba = 14,
    colorMaskRgba = 15,
    colorMaskNone = 16,

type
  LoadAction* {.size:sizeof(int32).} = enum
    loadActionDefault,
    loadActionClear,
    loadActionLoad,
    loadActionDontCare,

type
  StoreAction* {.size:sizeof(int32).} = enum
    storeActionDefault,
    storeActionStore,
    storeActionDontCare,

type ColorAttachmentAction* = object
  loadAction*:LoadAction
  storeAction*:StoreAction
  clearValue*:Color

type DepthAttachmentAction* = object
  loadAction*:LoadAction
  storeAction*:StoreAction
  clearValue*:float32

type StencilAttachmentAction* = object
  loadAction*:LoadAction
  storeAction*:StoreAction
  clearValue*:uint8

type PassAction* = object
  colors*:array[8, ColorAttachmentAction]
  depth*:DepthAttachmentAction
  stencil*:StencilAttachmentAction

converter toPassActioncolors*[N:static[int]](items: array[N, ColorAttachmentAction]): array[8, ColorAttachmentAction] {.requires: N<=8.} =
  for index,item in items.pairs: result[index]=item

type MetalSwapchain* = object
  currentDrawable*:nil pointer
  depthStencilTexture*:nil pointer
  msaaColorTexture*:nil pointer

type D3d11Swapchain* = object
  renderView*:nil pointer
  resolveView*:nil pointer
  depthStencilView*:nil pointer

type WgpuSwapchain* = object
  renderView*:nil pointer
  resolveView*:nil pointer
  depthStencilView*:nil pointer

type VulkanSwapchain* = object
  renderImage*:nil pointer
  renderView*:nil pointer
  resolveImage*:nil pointer
  resolveView*:nil pointer
  depthStencilImage*:nil pointer
  depthStencilView*:nil pointer
  renderFinishedSemaphore*:nil pointer
  presentCompleteSemaphore*:nil pointer

type GlSwapchain* = object
  framebuffer*:uint32

type Swapchain* = object
  invalid*:bool
  width*:int32
  height*:int32
  sampleCount*:int32
  colorFormat*:PixelFormat
  depthFormat*:PixelFormat
  metal*:MetalSwapchain
  d3d11*:D3d11Swapchain
  wgpu*:WgpuSwapchain
  vulkan*:VulkanSwapchain
  gl*:GlSwapchain

type Attachments* = object
  colors*:array[8, View]
  resolves*:array[8, View]
  depthStencil*:View

converter toAttachmentscolors*[N:static[int]](items: array[N, View]): array[8, View] {.requires: N<=8.} =
  for index,item in items.pairs: result[index]=item

converter toAttachmentsresolves*[N:static[int]](items: array[N, View]): array[8, View] {.requires: N<=8.} =
  for index,item in items.pairs: result[index]=item

type Pass* = object
  startCanary:uint32
  compute*:bool
  action*:PassAction
  attachments*:Attachments
  swapchain*:Swapchain
  label*:nil cstring
  endCanary:uint32

type
  PassState* {.size:sizeof(int32).} = enum
    passstateNone,
    passstateRender,
    passstateCompute,

type Bindings* = object
  vertexBuffers*:array[8, Buffer]
  vertexBufferOffsets*:array[8, int32]
  indexBuffer*:Buffer
  indexBufferOffset*:int32
  views*:array[32, View]
  samplers*:array[14, Sampler]

converter toBindingsvertexBuffers*[N:static[int]](items: array[N, Buffer]): array[8, Buffer] {.requires: N<=8.} =
  for index,item in items.pairs: result[index]=item

converter toBindingsvertexBufferOffsets*[N:static[int]](items: array[N, int32]): array[8, int32] {.requires: N<=8.} =
  for index,item in items.pairs: result[index]=item

converter toBindingsviews*[N:static[int]](items: array[N, View]): array[32, View] {.requires: N<=32.} =
  for index,item in items.pairs: result[index]=item

converter toBindingssamplers*[N:static[int]](items: array[N, Sampler]): array[14, Sampler] {.requires: N<=14.} =
  for index,item in items.pairs: result[index]=item

type BufferUsage* = object
  vertexBuffer*:bool
  indexBuffer*:bool
  storageBuffer*:bool
  indirectBuffer*:bool
  stagingBuffer*:bool
  stagingIndexBuffer*:bool
  writeUnsealed*:bool
  writeTransient*:bool
  copySrc*:bool
  copyDst*:bool

type BufferDesc* = object
  startCanary:uint32
  size*:int
  usage*:BufferUsage
  data*:Range
  label*:nil cstring
  glBuffer*:uint32
  mtlBuffer*:nil pointer
  d3d11Buffer*:nil pointer
  wgpuBuffer*:nil pointer
  endCanary:uint32

type ImageUsage* = object
  storageImage*:bool
  colorAttachment*:bool
  resolveAttachment*:bool
  depthStencilAttachment*:bool
  writeUnsealed*:bool
  writeTransient*:bool
  copySrc*:bool
  copyDst*:bool

type
  ViewType* {.size:sizeof(int32).} = enum
    viewtypeInvalid,
    viewtypeStoragebuffer,
    viewtypeStorageimage,
    viewtypeTexture,
    viewtypeColorattachment,
    viewtypeResolveattachment,
    viewtypeDepthstencilattachment,

type ImageExtent* = object
  width*:int32
  height*:int32
  numSlices*:int32

type ImageLocation* = object
  image*:Image
  mipLevel*:int32
  x*:int32
  y*:int32
  slice*:int32

type WriteImageSource* = object
  data*:Range
  offset*:int
  bytesPerRow*:int32
  bytesPerSlice*:int32

type WriteImageDesc* = object
  src*:WriteImageSource
  dst*:ImageLocation
  size*:ImageExtent

type BufferLocation* = object
  buffer*:Buffer
  offset*:int

type BufferImageLocation* = object
  buffer*:Buffer
  offset*:int
  bytesPerRow*:int32
  bytesPerSlice*:int32

type WriteBufferSource* = object
  data*:Range
  offset*:int

type WriteBufferDesc* = object
  src*:WriteBufferSource
  dst*:BufferLocation
  size*:int

type CopyBufferToBufferDesc* = object
  src*:BufferLocation
  dst*:BufferLocation
  size*:int

type CopyBufferToImageDesc* = object
  src*:BufferImageLocation
  dst*:ImageLocation
  size*:ImageExtent

type CopyImageToImageDesc* = object
  src*:ImageLocation
  dst*:ImageLocation
  size*:ImageExtent

type ImageDesc* = object
  startCanary:uint32
  `type`*:ImageType
  usage*:ImageUsage
  width*:int32
  height*:int32
  numSlices*:int32
  numMipmaps*:int32
  pixelFormat*:PixelFormat
  sampleCount*:int32
  data*:Range
  label*:nil cstring
  glTexture*:uint32
  glTextureTarget*:uint32
  mtlTexture*:nil pointer
  d3d11Texture*:nil pointer
  wgpuTexture*:nil pointer
  endCanary:uint32

type SamplerDesc* = object
  startCanary:uint32
  minFilter*:Filter
  magFilter*:Filter
  mipmapFilter*:Filter
  wrapU*:Wrap
  wrapV*:Wrap
  wrapW*:Wrap
  minLod*:float32
  maxLod*:float32
  borderColor*:BorderColor
  compare*:CompareFunc
  maxAnisotropy*:uint32
  label*:nil cstring
  glSampler*:uint32
  mtlSampler*:nil pointer
  d3d11Sampler*:nil pointer
  wgpuSampler*:nil pointer
  endCanary:uint32

type
  ShaderStage* {.size:sizeof(int32).} = enum
    shaderStageNone,
    shaderStageVertex,
    shaderStageFragment,
    shaderStageCompute,

type ShaderFunction* = object
  source*:nil cstring
  bytecode*:Range
  entry*:nil cstring
  d3d11Target*:nil cstring
  d3d11Filepath*:nil cstring

type
  ShaderAttrBaseType* {.size:sizeof(int32).} = enum
    shaderAttrBaseTypeUndefined,
    shaderAttrBaseTypeFloat,
    shaderAttrBaseTypeSint,
    shaderAttrBaseTypeUint,

type ShaderVertexAttr* = object
  baseType*:ShaderAttrBaseType
  glslName*:nil cstring
  hlslSemName*:nil cstring
  hlslSemIndex*:uint8

type GlslShaderUniform* = object
  `type`*:UniformType
  arrayCount*:uint16
  glslName*:nil cstring

type ShaderUniformBlock* = object
  stage*:ShaderStage
  size*:uint32
  hlslRegisterBN*:uint8
  mslBufferN*:uint8
  wgslGroup0BindingN*:uint8
  spirvSet0BindingN*:uint8
  layout*:UniformLayout
  glslUniforms*:array[16, GlslShaderUniform]

converter toShaderUniformBlockglslUniforms*[N:static[int]](items: array[N, GlslShaderUniform]): array[16, GlslShaderUniform] {.requires: N<=16.} =
  for index,item in items.pairs: result[index]=item

type ShaderTextureView* = object
  stage*:ShaderStage
  imageType*:ImageType
  sampleType*:ImageSampleType
  multisampled*:bool
  hlslRegisterTN*:uint8
  mslTextureN*:uint8
  wgslGroup1BindingN*:uint8
  spirvSet1BindingN*:uint8

type ShaderStorageBufferView* = object
  stage*:ShaderStage
  readonly*:bool
  hlslRegisterTN*:uint8
  hlslRegisterUN*:uint8
  mslBufferN*:uint8
  wgslGroup1BindingN*:uint8
  spirvSet1BindingN*:uint8
  glslBindingN*:uint8

type ShaderStorageImageView* = object
  stage*:ShaderStage
  imageType*:ImageType
  accessFormat*:PixelFormat
  writeonly*:bool
  hlslRegisterUN*:uint8
  mslTextureN*:uint8
  wgslGroup1BindingN*:uint8
  spirvSet1BindingN*:uint8
  glslBindingN*:uint8

type ShaderView* = object
  texture*:ShaderTextureView
  storageBuffer*:ShaderStorageBufferView
  storageImage*:ShaderStorageImageView

type ShaderSampler* = object
  stage*:ShaderStage
  samplerType*:SamplerType
  hlslRegisterSN*:uint8
  mslSamplerN*:uint8
  wgslGroup1BindingN*:uint8
  spirvSet1BindingN*:uint8

type ShaderTextureSamplerPair* = object
  stage*:ShaderStage
  viewSlot*:uint8
  samplerSlot*:uint8
  glslName*:nil cstring

type MtlShaderThreadsPerThreadgroup* = object
  x*:int32
  y*:int32
  z*:int32

type ShaderDesc* = object
  startCanary:uint32
  vertexFunc*:ShaderFunction
  fragmentFunc*:ShaderFunction
  computeFunc*:ShaderFunction
  attrs*:array[16, ShaderVertexAttr]
  uniformBlocks*:array[8, ShaderUniformBlock]
  views*:array[32, ShaderView]
  samplers*:array[14, ShaderSampler]
  textureSamplerPairs*:array[32, ShaderTextureSamplerPair]
  mtlThreadsPerThreadgroup*:MtlShaderThreadsPerThreadgroup
  label*:nil cstring
  endCanary:uint32

converter toShaderDescattrs*[N:static[int]](items: array[N, ShaderVertexAttr]): array[16, ShaderVertexAttr] {.requires: N<=16.} =
  for index,item in items.pairs: result[index]=item

converter toShaderDescuniformBlocks*[N:static[int]](items: array[N, ShaderUniformBlock]): array[8, ShaderUniformBlock] {.requires: N<=8.} =
  for index,item in items.pairs: result[index]=item

converter toShaderDescviews*[N:static[int]](items: array[N, ShaderView]): array[32, ShaderView] {.requires: N<=32.} =
  for index,item in items.pairs: result[index]=item

converter toShaderDescsamplers*[N:static[int]](items: array[N, ShaderSampler]): array[14, ShaderSampler] {.requires: N<=14.} =
  for index,item in items.pairs: result[index]=item

converter toShaderDesctextureSamplerPairs*[N:static[int]](items: array[N, ShaderTextureSamplerPair]): array[32, ShaderTextureSamplerPair] {.requires: N<=32.} =
  for index,item in items.pairs: result[index]=item

type VertexBufferLayoutState* = object
  stride*:int32
  stepFunc*:VertexStep
  stepRate*:int32

type VertexAttrState* = object
  bufferIndex*:int32
  offset*:int32
  format*:VertexFormat

type VertexLayoutState* = object
  buffers*:array[8, VertexBufferLayoutState]
  attrs*:array[16, VertexAttrState]

converter toVertexLayoutStatebuffers*[N:static[int]](items: array[N, VertexBufferLayoutState]): array[8, VertexBufferLayoutState] {.requires: N<=8.} =
  for index,item in items.pairs: result[index]=item

converter toVertexLayoutStateattrs*[N:static[int]](items: array[N, VertexAttrState]): array[16, VertexAttrState] {.requires: N<=16.} =
  for index,item in items.pairs: result[index]=item

type StencilFaceState* = object
  compare*:CompareFunc
  failOp*:StencilOp
  depthFailOp*:StencilOp
  passOp*:StencilOp

type StencilState* = object
  enabled*:bool
  front*:StencilFaceState
  back*:StencilFaceState
  readMask*:uint8
  writeMask*:uint8
  `ref`*:uint8

type DepthState* = object
  pixelFormat*:PixelFormat
  compare*:CompareFunc
  writeEnabled*:bool
  bias*:float32
  biasSlopeScale*:float32
  biasClamp*:float32

type BlendState* = object
  enabled*:bool
  srcFactorRgb*:BlendFactor
  dstFactorRgb*:BlendFactor
  opRgb*:BlendOp
  srcFactorAlpha*:BlendFactor
  dstFactorAlpha*:BlendFactor
  opAlpha*:BlendOp

type ColorTargetState* = object
  pixelFormat*:PixelFormat
  writeMask*:ColorMask
  blend*:BlendState

type PipelineDesc* = object
  startCanary:uint32
  compute*:bool
  shader*:Shader
  layout*:VertexLayoutState
  depth*:DepthState
  stencil*:StencilState
  colorCount*:int32
  colors*:array[8, ColorTargetState]
  primitiveType*:PrimitiveType
  indexType*:IndexType
  cullMode*:CullMode
  faceWinding*:FaceWinding
  sampleCount*:int32
  blendColor*:Color
  alphaToCoverageEnabled*:bool
  label*:nil cstring
  endCanary:uint32

converter toPipelineDesccolors*[N:static[int]](items: array[N, ColorTargetState]): array[8, ColorTargetState] {.requires: N<=8.} =
  for index,item in items.pairs: result[index]=item

type BufferViewDesc* = object
  buffer*:Buffer
  offset*:int32

type ImageViewDesc* = object
  image*:Image
  mipLevel*:int32
  slice*:int32

type TextureViewRange* = object
  base*:int32
  count*:int32

type TextureViewDesc* = object
  image*:Image
  mipLevels*:TextureViewRange
  slices*:TextureViewRange

type ViewDesc* = object
  startCanary:uint32
  texture*:TextureViewDesc
  storageBuffer*:BufferViewDesc
  storageImage*:ImageViewDesc
  colorAttachment*:ImageViewDesc
  resolveAttachment*:ImageViewDesc
  depthStencilAttachment*:ImageViewDesc
  label*:nil cstring
  endCanary:uint32

type DrawIndirectArgs* = object
  numElements*:uint32
  numInstances*:uint32
  baseElement*:uint32
  baseInstance*:uint32

type DrawIndirectIndexedArgs* = object
  numElements*:uint32
  numInstances*:uint32
  baseElement*:uint32
  baseVertex*:int32
  baseInstance*:uint32

type DispatchIndirectArgs* = object
  numGroupsX*:uint32
  numGroupsY*:uint32
  numGroupsZ*:uint32

type TraceHooks* = object
  userData*:nil pointer
  resetStateCache*:proc(a1:nil pointer) {.cdecl.}
  makeBuffer*:proc(a1:ptr BufferDesc, a2:Buffer, a3:nil pointer) {.cdecl.}
  makeImage*:proc(a1:ptr ImageDesc, a2:Image, a3:nil pointer) {.cdecl.}
  makeSampler*:proc(a1:ptr SamplerDesc, a2:Sampler, a3:nil pointer) {.cdecl.}
  makeShader*:proc(a1:ptr ShaderDesc, a2:Shader, a3:nil pointer) {.cdecl.}
  makePipeline*:proc(a1:ptr PipelineDesc, a2:Pipeline, a3:nil pointer) {.cdecl.}
  makeView*:proc(a1:ptr ViewDesc, a2:View, a3:nil pointer) {.cdecl.}
  destroyBuffer*:proc(a1:Buffer, a2:nil pointer) {.cdecl.}
  destroyImage*:proc(a1:Image, a2:nil pointer) {.cdecl.}
  destroySampler*:proc(a1:Sampler, a2:nil pointer) {.cdecl.}
  destroyShader*:proc(a1:Shader, a2:nil pointer) {.cdecl.}
  destroyPipeline*:proc(a1:Pipeline, a2:nil pointer) {.cdecl.}
  destroyView*:proc(a1:View, a2:nil pointer) {.cdecl.}
  writeBufferTransient*:proc(a1:ptr WriteBufferDesc, a2:nil pointer) {.cdecl.}
  writeImageTransient*:proc(a1:ptr WriteImageDesc, a2:nil pointer) {.cdecl.}
  writeBufferUnsealed*:proc(a1:ptr WriteBufferDesc, a2:nil pointer) {.cdecl.}
  writeImageUnsealed*:proc(a1:ptr WriteImageDesc, a2:nil pointer) {.cdecl.}
  sealBuffer*:proc(a1:Buffer, a2:nil pointer) {.cdecl.}
  sealImage*:proc(a1:Image, a2:nil pointer) {.cdecl.}
  copyBufferToBuffer*:proc(a1:ptr CopyBufferToBufferDesc, a2:nil pointer) {.cdecl.}
  copyBufferToImage*:proc(a1:ptr CopyBufferToImageDesc, a2:nil pointer) {.cdecl.}
  copyImageToImage*:proc(a1:ptr CopyImageToImageDesc, a2:nil pointer) {.cdecl.}
  beginPass*:proc(a1:ptr Pass, a2:nil pointer) {.cdecl.}
  applyViewport*:proc(a1:int32, a2:int32, a3:int32, a4:int32, a5:bool, a6:nil pointer) {.cdecl.}
  applyScissorRect*:proc(a1:int32, a2:int32, a3:int32, a4:int32, a5:bool, a6:nil pointer) {.cdecl.}
  applyPipeline*:proc(a1:Pipeline, a2:nil pointer) {.cdecl.}
  applyBindings*:proc(a1:ptr Bindings, a2:nil pointer) {.cdecl.}
  applyUniforms*:proc(a1:int32, a2:ptr Range, a3:nil pointer) {.cdecl.}
  applyStencilRef*:proc(a1:uint8, a2:nil pointer) {.cdecl.}
  applyBlendColor*:proc(a1:Color, a2:nil pointer) {.cdecl.}
  draw*:proc(a1:int32, a2:int32, a3:int32, a4:nil pointer) {.cdecl.}
  drawEx*:proc(a1:int32, a2:int32, a3:int32, a4:int32, a5:int32, a6:nil pointer) {.cdecl.}
  drawIndirect*:proc(a1:Buffer, a2:int32, a3:nil pointer) {.cdecl.}
  dispatch*:proc(a1:int32, a2:int32, a3:int32, a4:nil pointer) {.cdecl.}
  dispatchIndirect*:proc(a1:Buffer, a2:int32, a3:nil pointer) {.cdecl.}
  endPass*:proc(a1:nil pointer) {.cdecl.}
  commit*:proc(a1:nil pointer) {.cdecl.}
  allocBuffer*:proc(a1:Buffer, a2:nil pointer) {.cdecl.}
  allocImage*:proc(a1:Image, a2:nil pointer) {.cdecl.}
  allocSampler*:proc(a1:Sampler, a2:nil pointer) {.cdecl.}
  allocShader*:proc(a1:Shader, a2:nil pointer) {.cdecl.}
  allocPipeline*:proc(a1:Pipeline, a2:nil pointer) {.cdecl.}
  allocView*:proc(a1:View, a2:nil pointer) {.cdecl.}
  deallocBuffer*:proc(a1:Buffer, a2:nil pointer) {.cdecl.}
  deallocImage*:proc(a1:Image, a2:nil pointer) {.cdecl.}
  deallocSampler*:proc(a1:Sampler, a2:nil pointer) {.cdecl.}
  deallocShader*:proc(a1:Shader, a2:nil pointer) {.cdecl.}
  deallocPipeline*:proc(a1:Pipeline, a2:nil pointer) {.cdecl.}
  deallocView*:proc(a1:View, a2:nil pointer) {.cdecl.}
  initBuffer*:proc(a1:Buffer, a2:ptr BufferDesc, a3:nil pointer) {.cdecl.}
  initImage*:proc(a1:Image, a2:ptr ImageDesc, a3:nil pointer) {.cdecl.}
  initSampler*:proc(a1:Sampler, a2:ptr SamplerDesc, a3:nil pointer) {.cdecl.}
  initShader*:proc(a1:Shader, a2:ptr ShaderDesc, a3:nil pointer) {.cdecl.}
  initPipeline*:proc(a1:Pipeline, a2:ptr PipelineDesc, a3:nil pointer) {.cdecl.}
  initView*:proc(a1:View, a2:ptr ViewDesc, a3:nil pointer) {.cdecl.}
  uninitBuffer*:proc(a1:Buffer, a2:nil pointer) {.cdecl.}
  uninitImage*:proc(a1:Image, a2:nil pointer) {.cdecl.}
  uninitSampler*:proc(a1:Sampler, a2:nil pointer) {.cdecl.}
  uninitShader*:proc(a1:Shader, a2:nil pointer) {.cdecl.}
  uninitPipeline*:proc(a1:Pipeline, a2:nil pointer) {.cdecl.}
  uninitView*:proc(a1:View, a2:nil pointer) {.cdecl.}
  failBuffer*:proc(a1:Buffer, a2:nil pointer) {.cdecl.}
  failImage*:proc(a1:Image, a2:nil pointer) {.cdecl.}
  failSampler*:proc(a1:Sampler, a2:nil pointer) {.cdecl.}
  failShader*:proc(a1:Shader, a2:nil pointer) {.cdecl.}
  failPipeline*:proc(a1:Pipeline, a2:nil pointer) {.cdecl.}
  failView*:proc(a1:View, a2:nil pointer) {.cdecl.}
  pushDebugGroup*:proc(a1:nil cstring, a2:nil pointer) {.cdecl.}
  popDebugGroup*:proc(a1:nil pointer) {.cdecl.}

type SlotInfo* = object
  state*:ResourceState
  resId*:uint32
  uninitCount*:uint32

type BufferInfo* = object
  slot*:SlotInfo
  numSlots*:int32
  activeSlot*:int32

type ImageInfo* = object
  slot*:SlotInfo
  numSlots*:int32
  activeSlot*:int32

type SamplerInfo* = object
  slot*:SlotInfo

type ShaderInfo* = object
  slot*:SlotInfo

type PipelineInfo* = object
  slot*:SlotInfo

type ViewInfo* = object
  slot*:SlotInfo

type FrameStatsGl* = object
  numBindBuffer*:uint32
  numActiveTexture*:uint32
  numBindTexture*:uint32
  numBindSampler*:uint32
  numBindImageTexture*:uint32
  numUseProgram*:uint32
  numRenderState*:uint32
  numVertexAttribPointer*:uint32
  numVertexAttribDivisor*:uint32
  numEnableVertexAttribArray*:uint32
  numDisableVertexAttribArray*:uint32
  numUniform*:uint32
  numMemoryBarriers*:uint32

type FrameStatsD3d11Pass* = object
  numOmSetRenderTargets*:uint32
  numClearRenderTargetView*:uint32
  numClearDepthStencilView*:uint32
  numResolveSubresource*:uint32

type FrameStatsD3d11Pipeline* = object
  numRsSetState*:uint32
  numOmSetDepthStencilState*:uint32
  numOmSetBlendState*:uint32
  numIaSetPrimitiveTopology*:uint32
  numIaSetInputLayout*:uint32
  numVsSetShader*:uint32
  numVsSetConstantBuffers*:uint32
  numPsSetShader*:uint32
  numPsSetConstantBuffers*:uint32
  numCsSetShader*:uint32
  numCsSetConstantBuffers*:uint32

type FrameStatsD3d11Bindings* = object
  numIaSetVertexBuffers*:uint32
  numIaSetIndexBuffer*:uint32
  numVsSetShaderResources*:uint32
  numVsSetSamplers*:uint32
  numPsSetShaderResources*:uint32
  numPsSetSamplers*:uint32
  numCsSetShaderResources*:uint32
  numCsSetSamplers*:uint32
  numCsSetUnorderedAccessViews*:uint32
  numOmSetRtsAndUavs*:uint32

type FrameStatsD3d11Draw* = object
  numDrawIndexedInstanced*:uint32
  numDrawIndexed*:uint32
  numDrawInstanced*:uint32
  numDraw*:uint32
  numDrawIndexedInstancedIndirect*:uint32
  numDrawInstancedIndirect*:uint32

type FrameStatsD3d11Dispatch* = object
  numDispatch*:uint32
  numDispatchIndirect*:uint32

type FrameStatsD3d11* = object
  pass*:FrameStatsD3d11Pass
  pipeline*:FrameStatsD3d11Pipeline
  bindings*:FrameStatsD3d11Bindings
  draw*:FrameStatsD3d11Draw
  dispatch*:FrameStatsD3d11Dispatch
  numUpdateSubresource*:uint32
  numCopySubresourceRegion*:uint32
  numMap*:uint32
  numUnmap*:uint32

type FrameStatsMetalIdpool* = object
  numAdded*:uint32
  numReleased*:uint32
  numGarbageCollected*:uint32

type FrameStatsMetalPipeline* = object
  numSetBlendColor*:uint32
  numSetCullMode*:uint32
  numSetFrontFacingWinding*:uint32
  numSetStencilReferenceValue*:uint32
  numSetDepthBias*:uint32
  numSetRenderPipelineState*:uint32
  numSetDepthStencilState*:uint32

type FrameStatsMetalBindings* = object
  numSetVertexBuffer*:uint32
  numSetVertexBufferOffset*:uint32
  numSkipRedundantVertexBuffer*:uint32
  numSetVertexTexture*:uint32
  numSkipRedundantVertexTexture*:uint32
  numSetVertexSamplerState*:uint32
  numSkipRedundantVertexSamplerState*:uint32
  numSetFragmentBuffer*:uint32
  numSetFragmentBufferOffset*:uint32
  numSkipRedundantFragmentBuffer*:uint32
  numSetFragmentTexture*:uint32
  numSkipRedundantFragmentTexture*:uint32
  numSetFragmentSamplerState*:uint32
  numSkipRedundantFragmentSamplerState*:uint32
  numSetComputeBuffer*:uint32
  numSetComputeBufferOffset*:uint32
  numSkipRedundantComputeBuffer*:uint32
  numSetComputeTexture*:uint32
  numSkipRedundantComputeTexture*:uint32
  numSetComputeSamplerState*:uint32
  numSkipRedundantComputeSamplerState*:uint32

type FrameStatsMetalUniforms* = object
  numSetVertexBufferOffset*:uint32
  numSetFragmentBufferOffset*:uint32
  numSetComputeBufferOffset*:uint32

type FrameStatsMetal* = object
  idpool*:FrameStatsMetalIdpool
  pipeline*:FrameStatsMetalPipeline
  bindings*:FrameStatsMetalBindings
  uniforms*:FrameStatsMetalUniforms

type FrameStatsWgpuUniforms* = object
  numSetBindgroup*:uint32
  sizeWriteBuffer*:uint32

type FrameStatsWgpuBindings* = object
  numSetVertexBuffer*:uint32
  numSkipRedundantVertexBuffer*:uint32
  numSetIndexBuffer*:uint32
  numSkipRedundantIndexBuffer*:uint32
  numCreateBindgroup*:uint32
  numDiscardBindgroup*:uint32
  numSetBindgroup*:uint32
  numSkipRedundantBindgroup*:uint32
  numBindgroupCacheHits*:uint32
  numBindgroupCacheMisses*:uint32
  numBindgroupCacheCollisions*:uint32
  numBindgroupCacheInvalidates*:uint32
  numBindgroupCacheHashVsKeyMismatch*:uint32

type FrameStatsWgpu* = object
  uniforms*:FrameStatsWgpuUniforms
  bindings*:FrameStatsWgpuBindings

type FrameStatsVk* = object
  numCmdPipelineBarrier*:uint32
  numAllocateMemory*:uint32
  numFreeMemory*:uint32
  sizeAllocateMemory*:uint32
  numDeleteQueueAdded*:uint32
  numDeleteQueueCollected*:uint32
  numCmdCopyBuffer*:uint32
  numCmdCopyBufferToImage*:uint32
  numCmdCopyImage*:uint32
  numCmdSetDescriptorBufferOffsets*:uint32
  sizeDescriptorBufferWrites*:uint32

type FrameResourceStats* = object
  allocated*:uint32
  deallocated*:uint32
  inited*:uint32
  uninited*:uint32

type TotalResourceStats* = object
  alive*:uint32
  free*:uint32
  allocated*:uint32
  deallocated*:uint32
  inited*:uint32
  uninited*:uint32

type TotalStats* = object
  buffers*:TotalResourceStats
  images*:TotalResourceStats
  samplers*:TotalResourceStats
  views*:TotalResourceStats
  shaders*:TotalResourceStats
  pipelines*:TotalResourceStats

type FrameStats* = object
  frameIndex*:uint32
  numPasses*:uint32
  numApplyViewport*:uint32
  numApplyScissorRect*:uint32
  numApplyPipeline*:uint32
  numApplyStencilRef*:uint32
  numApplyBlendColor*:uint32
  numApplyBindings*:uint32
  numApplyUniforms*:uint32
  numDraw*:uint32
  numDrawEx*:uint32
  numDrawIndirect*:uint32
  numDispatch*:uint32
  numDispatchIndirect*:uint32
  numWriteBufferTransient*:uint32
  numWriteImageTransient*:uint32
  numWriteBufferUnsealed*:uint32
  numWriteImageUnsealed*:uint32
  numSealBuffer*:uint32
  numSealImage*:uint32
  numCopyBufferToBuffer*:uint32
  numCopyBufferToImage*:uint32
  numCopyImageToImage*:uint32
  sizeApplyUniforms*:uint32
  sizeCopyBufferToBuffer*:uint32
  sizeCopyBufferToImage*:uint32
  sizeCopyImageToImage*:uint32
  buffers*:FrameResourceStats
  images*:FrameResourceStats
  samplers*:FrameResourceStats
  views*:FrameResourceStats
  shaders*:FrameResourceStats
  pipelines*:FrameResourceStats
  gl*:FrameStatsGl
  d3d11*:FrameStatsD3d11
  metal*:FrameStatsMetal
  wgpu*:FrameStatsWgpu
  vk*:FrameStatsVk

type Stats* = object
  prevFrame*:FrameStats
  curFrame*:FrameStats
  total*:TotalStats

type
  LogItem* {.size:sizeof(int32).} = enum
    logitemOk,
    logitemMallocFailed,
    logitemGlTextureFormatNotSupported,
    logitemGl3dTexturesNotSupported,
    logitemGlArrayTexturesNotSupported,
    logitemGlStoragebufferGlslBindingOutOfRange,
    logitemGlStorageimageGlslBindingOutOfRange,
    logitemGlShaderCompilationFailed,
    logitemGlShaderLinkingFailed,
    logitemGlVertexAttributeNotFoundInShader,
    logitemGlUniformblockNameNotFoundInShader,
    logitemGlImageSamplerNameNotFoundInShader,
    logitemGlFramebufferStatusUndefined,
    logitemGlFramebufferStatusIncompleteAttachment,
    logitemGlFramebufferStatusIncompleteMissingAttachment,
    logitemGlFramebufferStatusUnsupported,
    logitemGlFramebufferStatusIncompleteMultisample,
    logitemGlFramebufferStatusUnknown,
    logitemGlApplePixelUnpackOffsetBug,
    logitemD3d11FeatureLevel0Detected,
    logitemD3d11CreateBufferFailed,
    logitemD3d11CreateBufferSrvFailed,
    logitemD3d11CreateBufferUavFailed,
    logitemD3d11CreateDepthTextureUnsupportedPixelFormat,
    logitemD3d11CreateDepthTextureFailed,
    logitemD3d11Create2dTextureUnsupportedPixelFormat,
    logitemD3d11Create2dTextureFailed,
    logitemD3d11Create2dSrvFailed,
    logitemD3d11Create3dTextureUnsupportedPixelFormat,
    logitemD3d11Create3dTextureFailed,
    logitemD3d11Create3dSrvFailed,
    logitemD3d11CreateMsaaTextureFailed,
    logitemD3d11CreateSamplerStateFailed,
    logitemD3d11UniformblockHlslRegisterBOutOfRange,
    logitemD3d11StoragebufferHlslRegisterTOutOfRange,
    logitemD3d11StoragebufferHlslRegisterUOutOfRange,
    logitemD3d11ImageHlslRegisterTOutOfRange,
    logitemD3d11StorageimageHlslRegisterUOutOfRange,
    logitemD3d11SamplerHlslRegisterSOutOfRange,
    logitemD3d11LoadD3dcompiler47DllFailed,
    logitemD3d11ShaderCompilationFailed,
    logitemD3d11ShaderCompilationOutput,
    logitemD3d11CreateConstantBufferFailed,
    logitemD3d11CreateInputLayoutFailed,
    logitemD3d11CreateRasterizerStateFailed,
    logitemD3d11CreateDepthStencilStateFailed,
    logitemD3d11CreateBlendStateFailed,
    logitemD3d11CreateRtvFailed,
    logitemD3d11CreateDsvFailed,
    logitemD3d11CreateUavFailed,
    logitemD3d11MapForWriteBufferTransientFailed,
    logitemMetalCreateBufferFailed,
    logitemMetalTextureFormatNotSupported,
    logitemMetalCreateTextureFailed,
    logitemMetalCreateSamplerFailed,
    logitemMetalShaderCompilationFailed,
    logitemMetalShaderCreationFailed,
    logitemMetalShaderCompilationOutput,
    logitemMetalShaderEntryNotFound,
    logitemMetalUniformblockMslBufferSlotOutOfRange,
    logitemMetalStoragebufferMslBufferSlotOutOfRange,
    logitemMetalStorageimageMslTextureSlotOutOfRange,
    logitemMetalImageMslTextureSlotOutOfRange,
    logitemMetalSamplerMslSamplerSlotOutOfRange,
    logitemMetalCreateCpsFailed,
    logitemMetalCreateCpsOutput,
    logitemMetalCreateRpsFailed,
    logitemMetalCreateRpsOutput,
    logitemMetalCreateDssFailed,
    logitemMetalCreateTextureviewFailed,
    logitemWgpuBindgroupsPoolExhausted,
    logitemWgpuBindgroupscacheSizeGreaterOne,
    logitemWgpuBindgroupscacheSizePow2,
    logitemWgpuCreatebindgroupFailed,
    logitemWgpuCreateBufferFailed,
    logitemWgpuCreateTextureFailed,
    logitemWgpuCreateTextureViewFailed,
    logitemWgpuCreateSamplerFailed,
    logitemWgpuCreateShaderModuleFailed,
    logitemWgpuShaderCreateBindgroupLayoutFailed,
    logitemWgpuUniformblockWgslGroup0BindingOutOfRange,
    logitemWgpuTextureWgslGroup1BindingOutOfRange,
    logitemWgpuStoragebufferWgslGroup1BindingOutOfRange,
    logitemWgpuStorageimageWgslGroup1BindingOutOfRange,
    logitemWgpuSamplerWgslGroup1BindingOutOfRange,
    logitemWgpuCreatePipelineLayoutFailed,
    logitemWgpuCreateRenderPipelineFailed,
    logitemWgpuCreateComputePipelineFailed,
    logitemVulkanRequiredExtensionFunctionMissing,
    logitemVulkanAllocDeviceMemoryNoSuitableMemoryType,
    logitemVulkanAllocateMemoryFailed,
    logitemVulkanAllocBufferDeviceMemoryFailed,
    logitemVulkanAllocImageDeviceMemoryFailed,
    logitemVulkanDeleteQueueExhausted,
    logitemVulkanStagingCreateBufferFailed,
    logitemVulkanStagingAllocateMemoryFailed,
    logitemVulkanStagingBindBufferMemoryFailed,
    logitemVulkanStagingTransientBufferOverflow,
    logitemVulkanStagingImageRowPitchGreaterStagingBuffer,
    logitemVulkanCreateSharedBufferFailed,
    logitemVulkanAllocateSharedBufferMemoryFailed,
    logitemVulkanBindSharedBufferMemoryFailed,
    logitemVulkanMapSharedBufferMemoryFailed,
    logitemVulkanCreateBufferFailed,
    logitemVulkanBindBufferMemoryFailed,
    logitemVulkanCreateImageFailed,
    logitemVulkanBindImageMemoryFailed,
    logitemVulkanCreateShaderModuleFailed,
    logitemVulkanUniformblockSpirvSet0BindingOutOfRange,
    logitemVulkanTextureSpirvSet1BindingOutOfRange,
    logitemVulkanStoragebufferSpirvSet1BindingOutOfRange,
    logitemVulkanStorageimageSpirvSet1BindingOutOfRange,
    logitemVulkanSamplerSpirvSet1BindingOutOfRange,
    logitemVulkanCreateDescriptorSetLayoutFailed,
    logitemVulkanShaderUniformDescriptorSetSizeVsCacheSize,
    logitemVulkanCreatePipelineLayoutFailed,
    logitemVulkanCreateGraphicsPipelineFailed,
    logitemVulkanCreateComputePipelineFailed,
    logitemVulkanCreateImageViewFailed,
    logitemVulkanViewMaxDescriptorSize,
    logitemVulkanCreateSamplerFailed,
    logitemVulkanSamplerMaxDescriptorSize,
    logitemVulkanWaitForFenceFailed,
    logitemVulkanUniformBufferOverflow,
    logitemVulkanDescriptorBufferOverflow,
    logitemIdenticalCommitListener,
    logitemCommitListenerArrayFull,
    logitemTraceHooksNotEnabled,
    logitemDeallocBufferInvalidState,
    logitemDeallocImageInvalidState,
    logitemDeallocSamplerInvalidState,
    logitemDeallocShaderInvalidState,
    logitemDeallocPipelineInvalidState,
    logitemDeallocViewInvalidState,
    logitemInitBufferInvalidState,
    logitemInitImageInvalidState,
    logitemInitSamplerInvalidState,
    logitemInitShaderInvalidState,
    logitemInitPipelineInvalidState,
    logitemInitViewInvalidState,
    logitemUninitBufferInvalidState,
    logitemUninitImageInvalidState,
    logitemUninitSamplerInvalidState,
    logitemUninitShaderInvalidState,
    logitemUninitPipelineInvalidState,
    logitemUninitViewInvalidState,
    logitemFailBufferInvalidState,
    logitemFailImageInvalidState,
    logitemFailSamplerInvalidState,
    logitemFailShaderInvalidState,
    logitemFailPipelineInvalidState,
    logitemFailViewInvalidState,
    logitemBufferPoolExhausted,
    logitemImagePoolExhausted,
    logitemSamplerPoolExhausted,
    logitemShaderPoolExhausted,
    logitemPipelinePoolExhausted,
    logitemViewPoolExhausted,
    logitemBeginpassTooManyColorAttachments,
    logitemBeginpassTooManyResolveAttachments,
    logitemBeginpassAttachmentsAlive,
    logitemDrawWithoutBindings,
    logitemWriteBufferTransientBufferAlive,
    logitemWriteBufferTransientBufferValid,
    logitemWriteImageTransientImageAlive,
    logitemWriteImageTransientImageValid,
    logitemWriteBufferUnsealedBufferAlive,
    logitemWriteBufferUnsealedBufferUnsealed,
    logitemWriteImageUnsealedImageAlive,
    logitemWriteImageUnsealedImageUnsealed,
    logitemSealBufferAlive,
    logitemSealImageAlive,
    logitemCopyBufferToBufferSrcAlive,
    logitemCopyBufferToBufferDstAlive,
    logitemCopyBufferToBufferSrcValid,
    logitemCopyBufferToBufferDstValid,
    logitemCopyBufferToImageSrcAlive,
    logitemCopyBufferToImageDstAlive,
    logitemCopyBufferToImageSrcValid,
    logitemCopyBufferToImageDstValid,
    logitemCopyImageToImageSrcAlive,
    logitemCopyImageToImageDstAlive,
    logitemCopyImageToImageSrcValid,
    logitemCopyImageToImageDstValid,
    logitemDrawIndirectBufferAlive,
    logitemDispatchIndirectBufferAlive,
    logitemShaderdescTooManyVertexstageTextures,
    logitemShaderdescTooManyFragmentstageTextures,
    logitemShaderdescTooManyComputestageTextures,
    logitemShaderdescTooManyVertexstageStoragebuffers,
    logitemShaderdescTooManyFragmentstageStoragebuffers,
    logitemShaderdescTooManyComputestageStoragebuffers,
    logitemShaderdescTooManyVertexstageStorageimages,
    logitemShaderdescTooManyFragmentstageStorageimages,
    logitemShaderdescTooManyComputestageStorageimages,
    logitemShaderdescTooManyVertexstageTexturesamplerpairs,
    logitemShaderdescTooManyFragmentstageTexturesamplerpairs,
    logitemShaderdescTooManyComputestageTexturesamplerpairs,
    logitemValidateBufferdescCanary,
    logitemValidateBufferdescExpectNonzeroSize,
    logitemValidateBufferdescStagingVsVertexbuffer,
    logitemValidateBufferdescStagingVsIndexbuffer,
    logitemValidateBufferdescStagingVsStoragebuffer,
    logitemValidateBufferdescStagingVsIndirectbuffer,
    logitemValidateBufferdescStagingVsInjected,
    logitemValidateBufferdescStagingVsCopydst,
    logitemValidateBufferdescStagingVsInitialdata,
    logitemValidateBufferdescStagingCopysrc,
    logitemValidateBufferdescSeparateBufferTypes,
    logitemValidateBufferdescWriteunsealedVsWritetransient,
    logitemValidateBufferdescWriteunsealedVsStaging,
    logitemValidateBufferdescWriteunsealedVsInitialdata,
    logitemValidateBufferdescWritetransientVsCopydst,
    logitemValidateBufferdescWritetransientVsInitialdata,
    logitemValidateBufferdescWritetransientVsInjected,
    logitemValidateBufferdescExpectMatchingDataSize,
    logitemValidateBufferdescExpectZeroDataSize,
    logitemValidateBufferdescExpectData,
    logitemValidateBufferdescStoragebufferSupported,
    logitemValidateBufferdescStoragebufferSizeMultiple4,
    logitemValidateBufferdescIndirectbufferSupported,
    logitemValidateBufferdescIndirectbufferSizeMultiple4,
    logitemValidateImagedescDataSize,
    logitemValidateImagedescCanary,
    logitemValidateImagedescAnyAttachmentVsCopydst,
    logitemValidateImagedescAnyAttachmentVsInitialdata,
    logitemValidateImagedescAnyAttachmentVsWritetransient,
    logitemValidateImagedescAnyAttachmentVsWriteunsealed,
    logitemValidateImagedescColorAttachmentPixelformat,
    logitemValidateImagedescColorAttachmentVsDepthstencilAttachment,
    logitemValidateImagedescResolveAttachmentExpectNoMsaa,
    logitemValidateImagedescResolveAttachmentVsDepthstencilAttachment,
    logitemValidateImagedescDepthformatVsInitialdata,
    logitemValidateImagedescDepthformatVsWriteunsealed,
    logitemValidateImagedescDepthformat3dImage,
    logitemValidateImagedescDepthformatAttachmentOrCopydst,
    logitemValidateImagedescDepthstencilAttachmentPixelformat,
    logitemValidateImagedescDepthstencilAttachmentVsStorageimage,
    logitemValidateImagedescStorageimageVsWritetransient,
    logitemValidateImagedescWritetransientVsCopydst,
    logitemValidateImagedescWritetransientVsInitialdata,
    logitemValidateImagedescWritetransientVsInjected,
    logitemValidateImagedescWriteunsealedVsInitialdata,
    logitemValidateImagedescWriteunsealedVsWritetransient,
    logitemValidateImagedescInitialDataRequired,
    logitemValidateImagedescInjectedExpectNoData,
    logitemValidateImagedescNoDataButSizeSet,
    logitemValidateImagedescImagetype2dNumslices,
    logitemValidateImagedescImagetypeCubeNumslices,
    logitemValidateImagedescImagetypeArrayNumslices,
    logitemValidateImagedescImagetype3dNumslices,
    logitemValidateImagedescWidth,
    logitemValidateImagedescHeight,
    logitemValidateImagedescNumMipmaps,
    logitemValidateImagedescMsaaButNoAttachment,
    logitemValidateImagedescAttachmentPixelformat,
    logitemValidateImagedescAttachmentMsaaVsCopy,
    logitemValidateImagedescAttachmentNoMsaaSupport,
    logitemValidateImagedescAttachmentMsaaNumMipmaps,
    logitemValidateImagedescAttachmentMsaa3dImage,
    logitemValidateImagedescAttachmentMsaaCubeImage,
    logitemValidateImagedescAttachmentMsaaArrayImage,
    logitemValidateImagedescStorageimagePixelformat,
    logitemValidateImagedescStorageimageExpectNoMsaa,
    logitemValidateSamplerdescCanary,
    logitemValidateSamplerdescAnistropicRequiresLinearFiltering,
    logitemValidateShaderdescCanary,
    logitemValidateShaderdescVertexSource,
    logitemValidateShaderdescFragmentSource,
    logitemValidateShaderdescComputeSource,
    logitemValidateShaderdescVertexSourceOrBytecode,
    logitemValidateShaderdescFragmentSourceOrBytecode,
    logitemValidateShaderdescComputeSourceOrBytecode,
    logitemValidateShaderdescInvalidShaderCombo,
    logitemValidateShaderdescNoBytecodeSize,
    logitemValidateShaderdescMetalThreadsPerThreadgroupInitialized,
    logitemValidateShaderdescMetalThreadsPerThreadgroupMultiple32,
    logitemValidateShaderdescUniformblockNoContMembers,
    logitemValidateShaderdescUniformblockSizeIsZero,
    logitemValidateShaderdescUniformblockMetalBufferSlotCollision,
    logitemValidateShaderdescUniformblockHlslRegisterBCollision,
    logitemValidateShaderdescUniformblockWgslGroup0BindingCollision,
    logitemValidateShaderdescUniformblockSpirvSet0BindingCollision,
    logitemValidateShaderdescUniformblockNoMembers,
    logitemValidateShaderdescUniformblockUniformGlslName,
    logitemValidateShaderdescUniformblockSizeMismatch,
    logitemValidateShaderdescUniformblockArrayCount,
    logitemValidateShaderdescUniformblockStd140ArrayType,
    logitemValidateShaderdescViewStoragebufferVertexshaderReadwrite,
    logitemValidateShaderdescViewStoragebufferMetalBufferSlotCollision,
    logitemValidateShaderdescViewStoragebufferHlslRegisterTCollision,
    logitemValidateShaderdescViewStoragebufferHlslRegisterUCollision,
    logitemValidateShaderdescViewStoragebufferGlslBindingCollision,
    logitemValidateShaderdescViewStoragebufferWgslGroup1BindingCollision,
    logitemValidateShaderdescViewStoragebufferSpirvSet1BindingCollision,
    logitemValidateShaderdescViewStorageimageExpectComputeStage,
    logitemValidateShaderdescViewStorageimageMetalTextureSlotCollision,
    logitemValidateShaderdescViewStorageimageHlslRegisterUCollision,
    logitemValidateShaderdescViewStorageimageGlslBindingCollision,
    logitemValidateShaderdescViewStorageimageWgslGroup1BindingCollision,
    logitemValidateShaderdescViewStorageimageSpirvSet1BindingCollision,
    logitemValidateShaderdescViewTextureMetalTextureSlotCollision,
    logitemValidateShaderdescViewTextureHlslRegisterTCollision,
    logitemValidateShaderdescViewTextureWgslGroup1BindingCollision,
    logitemValidateShaderdescViewTextureSpirvSet1BindingCollision,
    logitemValidateShaderdescSamplerMetalSamplerSlotCollision,
    logitemValidateShaderdescSamplerHlslRegisterSCollision,
    logitemValidateShaderdescSamplerWgslGroup1BindingCollision,
    logitemValidateShaderdescSamplerSpirvSet1BindingCollision,
    logitemValidateShaderdescTextureSamplerPairViewSlotOutOfRange,
    logitemValidateShaderdescTextureSamplerPairSamplerSlotOutOfRange,
    logitemValidateShaderdescTextureSamplerPairTextureStageMismatch,
    logitemValidateShaderdescTextureSamplerPairExpectTextureView,
    logitemValidateShaderdescTextureSamplerPairSamplerStageMismatch,
    logitemValidateShaderdescTextureSamplerPairGlslName,
    logitemValidateShaderdescNonfilteringSamplerRequired,
    logitemValidateShaderdescComparisonSamplerRequired,
    logitemValidateShaderdescTexviewNotReferencedByTextureSamplerPairs,
    logitemValidateShaderdescSamplerNotReferencedByTextureSamplerPairs,
    logitemValidateShaderdescAttrStringTooLong,
    logitemValidatePipelinedescCanary,
    logitemValidatePipelinedescShader,
    logitemValidatePipelinedescComputeShaderExpected,
    logitemValidatePipelinedescNoComputeShaderExpected,
    logitemValidatePipelinedescNoContAttrs,
    logitemValidatePipelinedescAttrBasetypeMismatch,
    logitemValidatePipelinedescAttrVertexformatInt10N2NotSupported,
    logitemValidatePipelinedescLayoutStride4,
    logitemValidatePipelinedescAttrSemantics,
    logitemValidatePipelinedescShaderReadonlyStoragebuffers,
    logitemValidatePipelinedescShaderHlslRegisterUVsColorCount,
    logitemValidatePipelinedescShaderHlslRegisterULimit,
    logitemValidatePipelinedescBlendopMinmaxRequiresBlendfactorOne,
    logitemValidatePipelinedescDualSourceBlendingNotSupported,
    logitemValidatePipelinedescDepthFormatNoneButDepthWriteEnabled,
    logitemValidatePipelinedescDepthFormatNoneCompareFuncMismatch,
    logitemValidatePipelinedescColorCount,
    logitemValidateViewdescCanary,
    logitemValidateViewdescUniqueViewtype,
    logitemValidateViewdescAnyViewtype,
    logitemValidateViewdescResourceAlive,
    logitemValidateViewdescResourceValid,
    logitemValidateViewdescImageValidUnsealed,
    logitemValidateViewdescStoragebufferOffsetVsBufferSize,
    logitemValidateViewdescStoragebufferOffsetMultiple256,
    logitemValidateViewdescStoragebufferUsage,
    logitemValidateViewdescStorageimageUsage,
    logitemValidateViewdescColorattachmentUsage,
    logitemValidateViewdescResolveattachmentUsage,
    logitemValidateViewdescDepthstencilattachmentUsage,
    logitemValidateViewdescImageMiplevel,
    logitemValidateViewdescImage2dSlice,
    logitemValidateViewdescImageCubemapSlice,
    logitemValidateViewdescImageArraySlice,
    logitemValidateViewdescImage3dSlice,
    logitemValidateViewdescTextureExpectNoMsaa,
    logitemValidateViewdescTextureMiplevels,
    logitemValidateViewdescTexture2dSlices,
    logitemValidateViewdescTextureCubemapSlices,
    logitemValidateViewdescTextureArraySlices,
    logitemValidateViewdescTexture3dSlices,
    logitemValidateBeginpassCanary,
    logitemValidateBeginpassComputepassExpectNoAttachments,
    logitemValidateBeginpassSwapchainExpectWidth,
    logitemValidateBeginpassSwapchainExpectWidthNotset,
    logitemValidateBeginpassSwapchainExpectHeight,
    logitemValidateBeginpassSwapchainExpectHeightNotset,
    logitemValidateBeginpassSwapchainExpectSamplecount,
    logitemValidateBeginpassSwapchainExpectSamplecountNotset,
    logitemValidateBeginpassSwapchainExpectColorformat,
    logitemValidateBeginpassSwapchainExpectColorformatNotset,
    logitemValidateBeginpassSwapchainExpectDepthformatNotset,
    logitemValidateBeginpassSwapchainMetalExpectCurrentdrawable,
    logitemValidateBeginpassSwapchainMetalExpectCurrentdrawableNotset,
    logitemValidateBeginpassSwapchainMetalExpectDepthstenciltexture,
    logitemValidateBeginpassSwapchainMetalExpectDepthstenciltextureNotset,
    logitemValidateBeginpassSwapchainMetalExpectMsaacolortexture,
    logitemValidateBeginpassSwapchainMetalExpectMsaacolortextureNotset,
    logitemValidateBeginpassSwapchainD3d11ExpectRenderview,
    logitemValidateBeginpassSwapchainD3d11ExpectRenderviewNotset,
    logitemValidateBeginpassSwapchainD3d11ExpectResolveview,
    logitemValidateBeginpassSwapchainD3d11ExpectResolveviewNotset,
    logitemValidateBeginpassSwapchainD3d11ExpectDepthstencilview,
    logitemValidateBeginpassSwapchainD3d11ExpectDepthstencilviewNotset,
    logitemValidateBeginpassSwapchainWgpuExpectRenderview,
    logitemValidateBeginpassSwapchainWgpuExpectRenderviewNotset,
    logitemValidateBeginpassSwapchainWgpuExpectResolveview,
    logitemValidateBeginpassSwapchainWgpuExpectResolveviewNotset,
    logitemValidateBeginpassSwapchainWgpuExpectDepthstencilview,
    logitemValidateBeginpassSwapchainWgpuExpectDepthstencilviewNotset,
    logitemValidateBeginpassSwapchainGlExpectFramebufferNotset,
    logitemValidateBeginpassSwapchainVulkanExpectRenderimage,
    logitemValidateBeginpassSwapchainVulkanExpectRenderimageNotset,
    logitemValidateBeginpassSwapchainVulkanExpectRenderview,
    logitemValidateBeginpassSwapchainVulkanExpectRenderviewNotset,
    logitemValidateBeginpassSwapchainVulkanExpectDepthstencilimage,
    logitemValidateBeginpassSwapchainVulkanExpectDepthstencilimageNotset,
    logitemValidateBeginpassSwapchainVulkanExpectDepthstencilview,
    logitemValidateBeginpassSwapchainVulkanExpectDepthstencilviewNotset,
    logitemValidateBeginpassSwapchainVulkanExpectResolveimage,
    logitemValidateBeginpassSwapchainVulkanExpectResolveimageNotset,
    logitemValidateBeginpassSwapchainVulkanExpectResolveview,
    logitemValidateBeginpassSwapchainVulkanExpectResolveviewNotset,
    logitemValidateBeginpassSwapchainVulkanExpectRenderfinishedsemaphore,
    logitemValidateBeginpassSwapchainVulkanExpectRenderfinishedsemaphoreNotset,
    logitemValidateBeginpassSwapchainVulkanExpectPresentcompletesemaphore,
    logitemValidateBeginpassSwapchainVulkanExpectPresentcompletesemaphoreNotset,
    logitemValidateBeginpassColorattachmentviewsContinuous,
    logitemValidateBeginpassColorattachmentviewAlive,
    logitemValidateBeginpassColorattachmentviewValid,
    logitemValidateBeginpassColorattachmentviewType,
    logitemValidateBeginpassColorattachmentviewImageAlive,
    logitemValidateBeginpassColorattachmentviewImageValid,
    logitemValidateBeginpassColorattachmentviewSizes,
    logitemValidateBeginpassColorattachmentviewSamplecount,
    logitemValidateBeginpassColorattachmentviewSamplecountsEqual,
    logitemValidateBeginpassColorattachmentviewIntClearvalueRange,
    logitemValidateBeginpassColorattachmentviewIntClearvalueFraction,
    logitemValidateBeginpassResolveattachmentviewNoColorattachmentview,
    logitemValidateBeginpassResolveattachmentviewAlive,
    logitemValidateBeginpassResolveattachmentviewValid,
    logitemValidateBeginpassResolveattachmentviewType,
    logitemValidateBeginpassResolveattachmentviewImageAlive,
    logitemValidateBeginpassResolveattachmentviewImageValid,
    logitemValidateBeginpassResolveattachmentviewSizes,
    logitemValidateBeginpassDepthstencilattachmentviewAlive,
    logitemValidateBeginpassDepthstencilattachmentviewValid,
    logitemValidateBeginpassDepthstencilattachmentviewType,
    logitemValidateBeginpassDepthstencilattachmentviewImageAlive,
    logitemValidateBeginpassDepthstencilattachmentviewImageValid,
    logitemValidateBeginpassDepthstencilattachmentviewSizes,
    logitemValidateBeginpassDepthstencilattachmentviewSamplecount,
    logitemValidateBeginpassAttachmentsExpected,
    logitemValidateAvpRenderpassExpected,
    logitemValidateAsrRenderpassExpected,
    logitemValidateApipPipelineValidId,
    logitemValidateApipPipelineExists,
    logitemValidateApipPipelineValid,
    logitemValidateApipPassExpected,
    logitemValidateApipPipelineShaderAlive,
    logitemValidateApipPipelineShaderValid,
    logitemValidateApipComputepassExpected,
    logitemValidateApipRenderpassExpected,
    logitemValidateApipSwapchainColorCount,
    logitemValidateApipSwapchainColorFormat,
    logitemValidateApipSwapchainDepthFormat,
    logitemValidateApipSwapchainSampleCount,
    logitemValidateApipAttachmentsAlive,
    logitemValidateApipColorattachmentsCount,
    logitemValidateApipColorattachmentsViewValid,
    logitemValidateApipColorattachmentsImageValid,
    logitemValidateApipColorattachmentsFormat,
    logitemValidateApipDepthstencilattachmentViewValid,
    logitemValidateApipDepthstencilattachmentImageValid,
    logitemValidateApipDepthstencilattachmentFormat,
    logitemValidateApipAttachmentSampleCount,
    logitemValidateAbndPassExpected,
    logitemValidateAbndEmptyBindings,
    logitemValidateAbndNoPipeline,
    logitemValidateAbndPipelineAlive,
    logitemValidateAbndPipelineValid,
    logitemValidateAbndPipelineShaderAlive,
    logitemValidateAbndPipelineShaderValid,
    logitemValidateAbndComputeExpectedNoVbufs,
    logitemValidateAbndComputeExpectedNoIbuf,
    logitemValidateAbndExpectedVbuf,
    logitemValidateAbndVbufAlive,
    logitemValidateAbndVbufUsage,
    logitemValidateAbndVbufVsSbviewReadwrite,
    logitemValidateAbndExpectedNoIbuf,
    logitemValidateAbndExpectedIbuf,
    logitemValidateAbndIbufAlive,
    logitemValidateAbndIbufUsage,
    logitemValidateAbndIbufVsSbviewReadwrite,
    logitemValidateAbndExpectedViewBinding,
    logitemValidateAbndViewAlive,
    logitemValidateAbndExpectTexview,
    logitemValidateAbndExpectSbview,
    logitemValidateAbndSbviewReadwriteVsWritetransient,
    logitemValidateAbndSbviewReadonlyVsReadwrite,
    logitemValidateAbndSbviewReadwriteVsRead,
    logitemValidateAbndExpectSimgview,
    logitemValidateAbndTexviewImagetypeMismatch,
    logitemValidateAbndTexviewExpectedMultisampledImage,
    logitemValidateAbndTexviewExpectedNonMultisampledImage,
    logitemValidateAbndTexviewExpectedFilterableImage,
    logitemValidateAbndTexviewExpectedDepthImage,
    logitemValidateAbndSimgviewComputePassExpected,
    logitemValidateAbndSimgviewImagetypeMismatch,
    logitemValidateAbndSimgviewAccessformat,
    logitemValidateAbndExpectedSamplerBinding,
    logitemValidateAbndUnexpectedSamplerCompareNever,
    logitemValidateAbndExpectedSamplerCompareNever,
    logitemValidateAbndExpectedNonfilteringSampler,
    logitemValidateAbndSamplerAlive,
    logitemValidateAbndSamplerValid,
    logitemValidateAbndTextureBindingVsDepthstencilAttachment,
    logitemValidateAbndTextureBindingVsColorAttachment,
    logitemValidateAbndTextureBindingVsResolveAttachment,
    logitemValidateAbndTextureVsStorageimageBinding,
    logitemValidateAuPassExpected,
    logitemValidateAuNoPipeline,
    logitemValidateAuPipelineAlive,
    logitemValidateAuPipelineValid,
    logitemValidateAuPipelineShaderAlive,
    logitemValidateAuPipelineShaderValid,
    logitemValidateAuSize,
    logitemValidateAsrefRenderpassExpected,
    logitemValidateAsrefNoPipeline,
    logitemValidateAsrefPipelineAlive,
    logitemValidateAbcRenderpassExpected,
    logitemValidateAbcNoPipeline,
    logitemValidateAbcPipelineAlive,
    logitemValidateDrawRenderpassExpected,
    logitemValidateDrawBaseelementGeZero,
    logitemValidateDrawNumelementsGeZero,
    logitemValidateDrawNuminstancesGeZero,
    logitemValidateDrawExRenderpassExpected,
    logitemValidateDrawExBaseelementGeZero,
    logitemValidateDrawExNumelementsGeZero,
    logitemValidateDrawExNuminstancesGeZero,
    logitemValidateDrawExBaseinstanceGeZero,
    logitemValidateDrawExBasevertexVsIndexed,
    logitemValidateDrawExBaseinstanceVsInstanced,
    logitemValidateDrawExBasevertexNotSupported,
    logitemValidateDrawExBaseinstanceNotSupported,
    logitemValidateDrawRequiredBindingsOrUniformsMissing,
    logitemValidateDrawWriteBufferTransientMissing,
    logitemValidateDrawWriteImageTransientMissing,
    logitemValidateDrawIndirectRenderpassExpected,
    logitemValidateDrawIndirectBufferUsage,
    logitemValidateDrawIndirectOffsetRange,
    logitemValidateDrawIndirectOffsetMultiple4,
    logitemValidateDrawIndirectIndexBufferOffset,
    logitemValidateDrawIndirectRequiredBindingsOrUniformsMissing,
    logitemValidateDrawIndirectWriteBufferTransientMissing,
    logitemValidateDrawIndirectWriteImageTransientMissing,
    logitemValidateDrawIndirectBufferWriteBufferTransientMissing,
    logitemValidateDrawIndirectBufferVsSbviewReadwrite,
    logitemValidateDispatchComputepassExpected,
    logitemValidateDispatchNumgroupsx,
    logitemValidateDispatchNumgroupsy,
    logitemValidateDispatchNumgroupsz,
    logitemValidateDispatchRequiredBindingsOrUniformsMissing,
    logitemValidateDispatchWriteBufferTransientMissing,
    logitemValidateDispatchWriteImageTransientMissing,
    logitemValidateDispatchIndirectComputepassExpected,
    logitemValidateDispatchIndirectBufferUsage,
    logitemValidateDispatchIndirectOffsetRange,
    logitemValidateDispatchIndirectOffsetMultiple4,
    logitemValidateDispatchIndirectRequiredBindingsOrUniformsMissing,
    logitemValidateDispatchIndirectWriteBufferTransientMissing,
    logitemValidateDispatchIndirectWriteImageTransientMissing,
    logitemValidateDispatchIndirectBufferWriteBufferTransientMissing,
    logitemValidateDispatchIndirectBufferVsSbviewReadwrite,
    logitemValidateWritebufferunsealedUsage,
    logitemValidateWritebuffertransientUsage,
    logitemValidateWritebuffertransientWriteBeforeBind,
    logitemValidateWritebuffertransientWriteBeforeCopy,
    logitemValidateWritebuffertransientWriteBeforeIndirect,
    logitemValidateWritebuffertransientDstOffsetAlignment,
    logitemValidateWritebufferSrcDataPointer,
    logitemValidateWritebufferSrcDataSize,
    logitemValidateWritebufferSize,
    logitemValidateWritebufferWriteOverflow,
    logitemValidateWritebufferReadOverflow,
    logitemValidateWriteimageunsealedUsage,
    logitemValidateWriteimagetransientUsage,
    logitemValidateWriteimagetransientWriteBeforeBind,
    logitemValidateWriteimagetransientWriteBeforeCopy,
    logitemValidateWriteimageSrcDataPointer,
    logitemValidateWriteimageSrcDataSize,
    logitemValidateWriteimageBytesperrow,
    logitemValidateWriteimageBytesperslice,
    logitemValidateWriteimageBytesperrowTooSmall,
    logitemValidateWriteimageBytespersliceTooSmall,
    logitemValidateWriteimageMiplevel,
    logitemValidateWriteimageWidth,
    logitemValidateWriteimageHeight,
    logitemValidateWriteimageNumslices,
    logitemValidateWriteimageReadOverflow,
    logitemValidateWriteimageDstXRange,
    logitemValidateWriteimageDstYRange,
    logitemValidateWriteimageDstSliceRange,
    logitemValidateWriteimageWriteWidthOverflow,
    logitemValidateWriteimageWriteHeightOverflow,
    logitemValidateWriteimageWriteNumslicesOverflow,
    logitemValidateWriteimageDstXAlignment,
    logitemValidateWriteimageDstYAlignment,
    logitemValidateWriteimageWidthMultiple,
    logitemValidateWriteimageHeightMultiple,
    logitemValidateSealbufferResourcestate,
    logitemValidateSealimageResourcestate,
    logitemValidateCopybuffertobufferInsidePass,
    logitemValidateCopybuffertobufferSrcVsDstBuffer,
    logitemValidateCopybuffertobufferCopySrc,
    logitemValidateCopybuffertobufferCopyDst,
    logitemValidateCopybuffertobufferZeroSize,
    logitemValidateCopybuffertobufferSrcOffsetAlignment,
    logitemValidateCopybuffertobufferDstOffsetAlignment,
    logitemValidateCopybuffertobufferSrcOverflow,
    logitemValidateCopybuffertobufferDstOverflow,
    logitemValidateCopybuffertobufferWebgl2IndexBuffer,
    logitemValidateCopybuffertobufferSrcTransientMissing,
    logitemValidateCopybuffertoimageDepthFormatNotAllowed,
    logitemValidateCopybuffertoimageWebgl2IndexBuffer,
    logitemValidateCopybuffertoimageBytesperrowTooSmall,
    logitemValidateCopybuffertoimageBytespersliceTooSmall,
    logitemValidateCopybuffertoimageSrcStagingIndexBuffer,
    logitemValidateCopybuffertoimageSrcStagingBuffer,
    logitemValidateCopybuffertoimageInsidePass,
    logitemValidateCopybuffertoimageCopySrc,
    logitemValidateCopybuffertoimageCopyDst,
    logitemValidateCopybuffertoimageSrcOffsetAlignment,
    logitemValidateCopybuffertoimageBytesperrowMultipleBlocksize,
    logitemValidateCopybuffertoimageBytesperrowMultiple256,
    logitemValidateCopybuffertoimageBytesperslice,
    logitemValidateCopybuffertoimageSrcOverflow,
    logitemValidateCopybuffertoimageDstMiplevel,
    logitemValidateCopybuffertoimageDstWidth,
    logitemValidateCopybuffertoimageDstHeight,
    logitemValidateCopybuffertoimageDstWidthMultiple,
    logitemValidateCopybuffertoimageDstHeightMultiple,
    logitemValidateCopybuffertoimageDstNumslices,
    logitemValidateCopybuffertoimageDstXRange,
    logitemValidateCopybuffertoimageDstYRange,
    logitemValidateCopybuffertoimageDstXAlignment,
    logitemValidateCopybuffertoimageDstYAlignment,
    logitemValidateCopybuffertoimageDstSliceRange,
    logitemValidateCopybuffertoimageDstWidthOverflow,
    logitemValidateCopybuffertoimageDstHeightOverflow,
    logitemValidateCopybuffertoimageDstNumslicesOverflow,
    logitemValidateCopybuffertoimageSrcTransientMissing,
    logitemValidateCopyimagetoimageSrcVsDstImage,
    logitemValidateCopyimagetoimageInsidePass,
    logitemValidateCopyimagetoimageCopySrc,
    logitemValidateCopyimagetoimageCopyDst,
    logitemValidateCopyimagetoimage3dVsOther,
    logitemValidateCopyimagetoimageSrcVsDstFormat,
    logitemValidateCopyimagetoimageRenderable,
    logitemValidateCopyimagetoimageMsaa,
    logitemValidateCopyimagetoimageWholeMiplevel,
    logitemValidateCopyimagetoimageSrcVsDstSize,
    logitemValidateCopyimagetoimageSrcMiplevel,
    logitemValidateCopyimagetoimageSrcWidth,
    logitemValidateCopyimagetoimageSrcHeight,
    logitemValidateCopyimagetoimageDstMiplevel,
    logitemValidateCopyimagetoimageDstWidth,
    logitemValidateCopyimagetoimageDstHeight,
    logitemValidateCopyimagetoimageSrcWidthMultiple,
    logitemValidateCopyimagetoimageSrcHeightMultiple,
    logitemValidateCopyimagetoimageDstWidthMultiple,
    logitemValidateCopyimagetoimageDstHeightMultiple,
    logitemValidateCopyimagetoimageSrcNumslices,
    logitemValidateCopyimagetoimageDstNumslices,
    logitemValidateCopyimagetoimageSrcXRange,
    logitemValidateCopyimagetoimageDstXRange,
    logitemValidateCopyimagetoimageSrcYRange,
    logitemValidateCopyimagetoimageDstYRange,
    logitemValidateCopyimagetoimageSrcXAlignment,
    logitemValidateCopyimagetoimageDstXAlignment,
    logitemValidateCopyimagetoimageSrcYAlignment,
    logitemValidateCopyimagetoimageDstYAlignment,
    logitemValidateCopyimagetoimageSrcSliceRange,
    logitemValidateCopyimagetoimageDstSliceRange,
    logitemValidateCopyimagetoimageSrcWidthOverflow,
    logitemValidateCopyimagetoimageDstWidthOverflow,
    logitemValidateCopyimagetoimageSrcHeightOverflow,
    logitemValidateCopyimagetoimageDstHeightOverflow,
    logitemValidateCopyimagetoimageSrcNumslicesOverflow,
    logitemValidateCopyimagetoimageDstNumslicesOverflow,
    logitemValidateCopyimagetoimageSrcTransientMissing,
    logitemValidationFailed,

type EnvironmentDefaults* = object
  colorFormat*:PixelFormat
  depthFormat*:PixelFormat
  sampleCount*:int32

type MetalEnvironment* = object
  device*:nil pointer

type D3d11Environment* = object
  device*:nil pointer
  deviceContext*:nil pointer

type WgpuEnvironment* = object
  device*:nil pointer

type VulkanEnvironment* = object
  instance*:nil pointer
  physicalDevice*:nil pointer
  device*:nil pointer
  queue*:nil pointer
  queueFamilyIndex*:uint32

type Environment* = object
  defaults*:EnvironmentDefaults
  metal*:MetalEnvironment
  d3d11*:D3d11Environment
  wgpu*:WgpuEnvironment
  vulkan*:VulkanEnvironment

type CommitListener* = object
  fn*:proc(a1:nil pointer) {.cdecl.}
  userData*:nil pointer

type Allocator* = object
  allocFn*:proc(a1:int, a2:nil pointer):nil pointer {.cdecl.}
  freeFn*:proc(a1:nil pointer, a2:nil pointer) {.cdecl.}
  userData*:nil pointer

type Logger* = object
  fn*:proc(a1:nil cstring, a2:uint32, a3:uint32, a4:nil cstring, a5:uint32, a6:nil cstring, a7:nil pointer) {.cdecl.}
  userData*:nil pointer

type D3d11Desc* = object
  shaderDebugging*:bool

type MetalDesc* = object
  forceManagedStorageMode*:bool
  useCommandBufferWithRetainedReferences*:bool

type WgpuDesc* = object
  disableBindgroupsCache*:bool
  bindgroupsCacheSize*:int32

type VulkanDesc* = object
  copyStagingBufferSize*:int32
  transientStagingBufferSize*:int32
  descriptorBufferSize*:int32

type Desc* = object
  startCanary:uint32
  bufferPoolSize*:int32
  imagePoolSize*:int32
  samplerPoolSize*:int32
  shaderPoolSize*:int32
  pipelinePoolSize*:int32
  viewPoolSize*:int32
  uniformBufferSize*:int32
  maxCommitListeners*:int32
  disableValidation*:bool
  enforcePortableLimits*:bool
  d3d11*:D3d11Desc
  metal*:MetalDesc
  wgpu*:WgpuDesc
  vulkan*:VulkanDesc
  allocator*:Allocator
  logger*:Logger
  environment*:Environment
  endCanary:uint32

proc c_setup(desc:ptr Desc):void {.cdecl, importc:"sg_setup".}
proc setup*(desc:Desc):void =
    c_setup(addr(desc))

proc c_shutdown():void {.cdecl, importc:"sg_shutdown".}
proc shutdown*():void =
    c_shutdown()

proc c_isvalid():bool {.cdecl, importc:"sg_isvalid".}
proc isvalid*():bool =
    c_isvalid()

proc c_resetStateCache():void {.cdecl, importc:"sg_reset_state_cache".}
proc resetStateCache*():void =
    c_resetStateCache()

proc c_installTraceHooks(traceHooks:ptr TraceHooks):TraceHooks {.cdecl, importc:"sg_install_trace_hooks".}
proc installTraceHooks*(traceHooks:TraceHooks):TraceHooks =
    c_installTraceHooks(addr(traceHooks))

proc c_pushDebugGroup(name:nil cstring):void {.cdecl, importc:"sg_push_debug_group".}
proc pushDebugGroup*(name:nil cstring):void =
    c_pushDebugGroup(name)

proc c_popDebugGroup():void {.cdecl, importc:"sg_pop_debug_group".}
proc popDebugGroup*():void =
    c_popDebugGroup()

proc c_addCommitListener(listener:CommitListener):bool {.cdecl, importc:"sg_add_commit_listener".}
proc addCommitListener*(listener:CommitListener):bool =
    c_addCommitListener(listener)

proc c_removeCommitListener(listener:CommitListener):bool {.cdecl, importc:"sg_remove_commit_listener".}
proc removeCommitListener*(listener:CommitListener):bool =
    c_removeCommitListener(listener)

proc c_makeBuffer(desc:ptr BufferDesc):Buffer {.cdecl, importc:"sg_make_buffer".}
proc makeBuffer*(desc:BufferDesc):Buffer =
    c_makeBuffer(addr(desc))

proc c_makeImage(desc:ptr ImageDesc):Image {.cdecl, importc:"sg_make_image".}
proc makeImage*(desc:ImageDesc):Image =
    c_makeImage(addr(desc))

proc c_makeSampler(desc:ptr SamplerDesc):Sampler {.cdecl, importc:"sg_make_sampler".}
proc makeSampler*(desc:SamplerDesc):Sampler =
    c_makeSampler(addr(desc))

proc c_makeShader(desc:ptr ShaderDesc):Shader {.cdecl, importc:"sg_make_shader".}
proc makeShader*(desc:ShaderDesc):Shader =
    c_makeShader(addr(desc))

proc c_makePipeline(desc:ptr PipelineDesc):Pipeline {.cdecl, importc:"sg_make_pipeline".}
proc makePipeline*(desc:PipelineDesc):Pipeline =
    c_makePipeline(addr(desc))

proc c_makeView(desc:ptr ViewDesc):View {.cdecl, importc:"sg_make_view".}
proc makeView*(desc:ViewDesc):View =
    c_makeView(addr(desc))

proc c_destroyBuffer(buf:Buffer):void {.cdecl, importc:"sg_destroy_buffer".}
proc destroyBuffer*(buf:Buffer):void =
    c_destroyBuffer(buf)

proc c_destroyImage(img:Image):void {.cdecl, importc:"sg_destroy_image".}
proc destroyImage*(img:Image):void =
    c_destroyImage(img)

proc c_destroySampler(smp:Sampler):void {.cdecl, importc:"sg_destroy_sampler".}
proc destroySampler*(smp:Sampler):void =
    c_destroySampler(smp)

proc c_destroyShader(shd:Shader):void {.cdecl, importc:"sg_destroy_shader".}
proc destroyShader*(shd:Shader):void =
    c_destroyShader(shd)

proc c_destroyPipeline(pip:Pipeline):void {.cdecl, importc:"sg_destroy_pipeline".}
proc destroyPipeline*(pip:Pipeline):void =
    c_destroyPipeline(pip)

proc c_destroyView(view:View):void {.cdecl, importc:"sg_destroy_view".}
proc destroyView*(view:View):void =
    c_destroyView(view)

proc c_beginPass(pass:ptr Pass):void {.cdecl, importc:"sg_begin_pass".}
proc beginPass*(pass:Pass):void =
    c_beginPass(addr(pass))

proc c_applyViewport(x:int32, y:int32, width:int32, height:int32, originTopLeft:bool):void {.cdecl, importc:"sg_apply_viewport".}
proc applyViewport*(x:int32, y:int32, width:int32, height:int32, originTopLeft:bool):void =
    c_applyViewport(x, y, width, height, originTopLeft)

proc c_applyViewportf(x:float32, y:float32, width:float32, height:float32, originTopLeft:bool):void {.cdecl, importc:"sg_apply_viewportf".}
proc applyViewportf*(x:float32, y:float32, width:float32, height:float32, originTopLeft:bool):void =
    c_applyViewportf(x, y, width, height, originTopLeft)

proc c_applyScissorRect(x:int32, y:int32, width:int32, height:int32, originTopLeft:bool):void {.cdecl, importc:"sg_apply_scissor_rect".}
proc applyScissorRect*(x:int32, y:int32, width:int32, height:int32, originTopLeft:bool):void =
    c_applyScissorRect(x, y, width, height, originTopLeft)

proc c_applyScissorRectf(x:float32, y:float32, width:float32, height:float32, originTopLeft:bool):void {.cdecl, importc:"sg_apply_scissor_rectf".}
proc applyScissorRectf*(x:float32, y:float32, width:float32, height:float32, originTopLeft:bool):void =
    c_applyScissorRectf(x, y, width, height, originTopLeft)

proc c_applyPipeline(pip:Pipeline):void {.cdecl, importc:"sg_apply_pipeline".}
proc applyPipeline*(pip:Pipeline):void =
    c_applyPipeline(pip)

proc c_applyBindings(bindings:ptr Bindings):void {.cdecl, importc:"sg_apply_bindings".}
proc applyBindings*(bindings:Bindings):void =
    c_applyBindings(addr(bindings))

proc c_applyUniforms(ubSlot:int32, data:ptr Range):void {.cdecl, importc:"sg_apply_uniforms".}
proc applyUniforms*(ubSlot:int32, data:Range):void =
    c_applyUniforms(ubSlot, addr(data))

proc c_applyStencilRef(sref:uint8):void {.cdecl, importc:"sg_apply_stencil_ref".}
proc applyStencilRef*(sref:uint8):void =
    c_applyStencilRef(sref)

proc c_applyBlendColor(color:Color):void {.cdecl, importc:"sg_apply_blend_color".}
proc applyBlendColor*(color:Color):void =
    c_applyBlendColor(color)

proc c_draw(baseElement:int32, numElements:int32, numInstances:int32):void {.cdecl, importc:"sg_draw".}
proc draw*(baseElement:int32, numElements:int32, numInstances:int32):void =
    c_draw(baseElement, numElements, numInstances)

proc c_drawEx(baseElement:int32, numElements:int32, numInstances:int32, baseVertex:int32, baseInstance:int32):void {.cdecl, importc:"sg_draw_ex".}
proc drawEx*(baseElement:int32, numElements:int32, numInstances:int32, baseVertex:int32, baseInstance:int32):void =
    c_drawEx(baseElement, numElements, numInstances, baseVertex, baseInstance)

proc c_drawIndirect(buf:Buffer, offset:int32):void {.cdecl, importc:"sg_draw_indirect".}
proc drawIndirect*(buf:Buffer, offset:int32):void =
    c_drawIndirect(buf, offset)

proc c_dispatch(numGroupsX:int32, numGroupsY:int32, numGroupsZ:int32):void {.cdecl, importc:"sg_dispatch".}
proc dispatch*(numGroupsX:int32, numGroupsY:int32, numGroupsZ:int32):void =
    c_dispatch(numGroupsX, numGroupsY, numGroupsZ)

proc c_dispatchIndirect(buf:Buffer, offset:int32):void {.cdecl, importc:"sg_dispatch_indirect".}
proc dispatchIndirect*(buf:Buffer, offset:int32):void =
    c_dispatchIndirect(buf, offset)

proc c_endPass():void {.cdecl, importc:"sg_end_pass".}
proc endPass*():void =
    c_endPass()

proc c_commit():void {.cdecl, importc:"sg_commit".}
proc commit*():void =
    c_commit()

proc c_writeBufferTransient(desc:ptr WriteBufferDesc):void {.cdecl, importc:"sg_write_buffer_transient".}
proc writeBufferTransient*(desc:WriteBufferDesc):void =
    c_writeBufferTransient(addr(desc))

proc c_writeImageTransient(desc:ptr WriteImageDesc):void {.cdecl, importc:"sg_write_image_transient".}
proc writeImageTransient*(desc:WriteImageDesc):void =
    c_writeImageTransient(addr(desc))

proc c_writeBufferUnsealed(desc:ptr WriteBufferDesc):void {.cdecl, importc:"sg_write_buffer_unsealed".}
proc writeBufferUnsealed*(desc:WriteBufferDesc):void =
    c_writeBufferUnsealed(addr(desc))

proc c_writeImageUnsealed(desc:ptr WriteImageDesc):void {.cdecl, importc:"sg_write_image_unsealed".}
proc writeImageUnsealed*(desc:WriteImageDesc):void =
    c_writeImageUnsealed(addr(desc))

proc c_sealBuffer(buf:Buffer):void {.cdecl, importc:"sg_seal_buffer".}
proc sealBuffer*(buf:Buffer):void =
    c_sealBuffer(buf)

proc c_sealImage(img:Image):void {.cdecl, importc:"sg_seal_image".}
proc sealImage*(img:Image):void =
    c_sealImage(img)

proc c_copyBufferToBuffer(desc:ptr CopyBufferToBufferDesc):void {.cdecl, importc:"sg_copy_buffer_to_buffer".}
proc copyBufferToBuffer*(desc:CopyBufferToBufferDesc):void =
    c_copyBufferToBuffer(addr(desc))

proc c_copyBufferToImage(desc:ptr CopyBufferToImageDesc):void {.cdecl, importc:"sg_copy_buffer_to_image".}
proc copyBufferToImage*(desc:CopyBufferToImageDesc):void =
    c_copyBufferToImage(addr(desc))

proc c_copyImageToImage(desc:ptr CopyImageToImageDesc):void {.cdecl, importc:"sg_copy_image_to_image".}
proc copyImageToImage*(desc:CopyImageToImageDesc):void =
    c_copyImageToImage(addr(desc))

proc c_queryDesc():Desc {.cdecl, importc:"sg_query_desc".}
proc queryDesc*():Desc =
    c_queryDesc()

proc c_queryBackend():Backend {.cdecl, importc:"sg_query_backend".}
proc queryBackend*():Backend =
    c_queryBackend()

proc c_queryFeatures():Features {.cdecl, importc:"sg_query_features".}
proc queryFeatures*():Features =
    c_queryFeatures()

proc c_queryLimits():Limits {.cdecl, importc:"sg_query_limits".}
proc queryLimits*():Limits =
    c_queryLimits()

proc c_queryPixelformat(fmt:PixelFormat):PixelformatInfo {.cdecl, importc:"sg_query_pixelformat".}
proc queryPixelformat*(fmt:PixelFormat):PixelformatInfo =
    c_queryPixelformat(fmt)

proc c_queryRowPitch(fmt:PixelFormat, width:int32, rowAlignBytes:int32):int32 {.cdecl, importc:"sg_query_row_pitch".}
proc queryRowPitch*(fmt:PixelFormat, width:int32, rowAlignBytes:int32):int32 =
    c_queryRowPitch(fmt, width, rowAlignBytes)

proc c_querySurfacePitch(fmt:PixelFormat, width:int32, height:int32, rowAlignBytes:int32):int32 {.cdecl, importc:"sg_query_surface_pitch".}
proc querySurfacePitch*(fmt:PixelFormat, width:int32, height:int32, rowAlignBytes:int32):int32 =
    c_querySurfacePitch(fmt, width, height, rowAlignBytes)

proc c_queryPassState():PassState {.cdecl, importc:"sg_query_pass_state".}
proc queryPassState*():PassState =
    c_queryPassState()

proc c_queryBufferState(buf:Buffer):ResourceState {.cdecl, importc:"sg_query_buffer_state".}
proc queryBufferState*(buf:Buffer):ResourceState =
    c_queryBufferState(buf)

proc c_queryImageState(img:Image):ResourceState {.cdecl, importc:"sg_query_image_state".}
proc queryImageState*(img:Image):ResourceState =
    c_queryImageState(img)

proc c_querySamplerState(smp:Sampler):ResourceState {.cdecl, importc:"sg_query_sampler_state".}
proc querySamplerState*(smp:Sampler):ResourceState =
    c_querySamplerState(smp)

proc c_queryShaderState(shd:Shader):ResourceState {.cdecl, importc:"sg_query_shader_state".}
proc queryShaderState*(shd:Shader):ResourceState =
    c_queryShaderState(shd)

proc c_queryPipelineState(pip:Pipeline):ResourceState {.cdecl, importc:"sg_query_pipeline_state".}
proc queryPipelineState*(pip:Pipeline):ResourceState =
    c_queryPipelineState(pip)

proc c_queryViewState(view:View):ResourceState {.cdecl, importc:"sg_query_view_state".}
proc queryViewState*(view:View):ResourceState =
    c_queryViewState(view)

proc c_queryBufferInfo(buf:Buffer):BufferInfo {.cdecl, importc:"sg_query_buffer_info".}
proc queryBufferInfo*(buf:Buffer):BufferInfo =
    c_queryBufferInfo(buf)

proc c_queryImageInfo(img:Image):ImageInfo {.cdecl, importc:"sg_query_image_info".}
proc queryImageInfo*(img:Image):ImageInfo =
    c_queryImageInfo(img)

proc c_querySamplerInfo(smp:Sampler):SamplerInfo {.cdecl, importc:"sg_query_sampler_info".}
proc querySamplerInfo*(smp:Sampler):SamplerInfo =
    c_querySamplerInfo(smp)

proc c_queryShaderInfo(shd:Shader):ShaderInfo {.cdecl, importc:"sg_query_shader_info".}
proc queryShaderInfo*(shd:Shader):ShaderInfo =
    c_queryShaderInfo(shd)

proc c_queryPipelineInfo(pip:Pipeline):PipelineInfo {.cdecl, importc:"sg_query_pipeline_info".}
proc queryPipelineInfo*(pip:Pipeline):PipelineInfo =
    c_queryPipelineInfo(pip)

proc c_queryViewInfo(view:View):ViewInfo {.cdecl, importc:"sg_query_view_info".}
proc queryViewInfo*(view:View):ViewInfo =
    c_queryViewInfo(view)

proc c_queryBufferDesc(buf:Buffer):BufferDesc {.cdecl, importc:"sg_query_buffer_desc".}
proc queryBufferDesc*(buf:Buffer):BufferDesc =
    c_queryBufferDesc(buf)

proc c_queryImageDesc(img:Image):ImageDesc {.cdecl, importc:"sg_query_image_desc".}
proc queryImageDesc*(img:Image):ImageDesc =
    c_queryImageDesc(img)

proc c_querySamplerDesc(smp:Sampler):SamplerDesc {.cdecl, importc:"sg_query_sampler_desc".}
proc querySamplerDesc*(smp:Sampler):SamplerDesc =
    c_querySamplerDesc(smp)

proc c_queryShaderDesc(shd:Shader):ShaderDesc {.cdecl, importc:"sg_query_shader_desc".}
proc queryShaderDesc*(shd:Shader):ShaderDesc =
    c_queryShaderDesc(shd)

proc c_queryPipelineDesc(pip:Pipeline):PipelineDesc {.cdecl, importc:"sg_query_pipeline_desc".}
proc queryPipelineDesc*(pip:Pipeline):PipelineDesc =
    c_queryPipelineDesc(pip)

proc c_queryViewDesc(view:View):ViewDesc {.cdecl, importc:"sg_query_view_desc".}
proc queryViewDesc*(view:View):ViewDesc =
    c_queryViewDesc(view)

proc c_queryBufferDefaults(desc:ptr BufferDesc):BufferDesc {.cdecl, importc:"sg_query_buffer_defaults".}
proc queryBufferDefaults*(desc:BufferDesc):BufferDesc =
    c_queryBufferDefaults(addr(desc))

proc c_queryImageDefaults(desc:ptr ImageDesc):ImageDesc {.cdecl, importc:"sg_query_image_defaults".}
proc queryImageDefaults*(desc:ImageDesc):ImageDesc =
    c_queryImageDefaults(addr(desc))

proc c_querySamplerDefaults(desc:ptr SamplerDesc):SamplerDesc {.cdecl, importc:"sg_query_sampler_defaults".}
proc querySamplerDefaults*(desc:SamplerDesc):SamplerDesc =
    c_querySamplerDefaults(addr(desc))

proc c_queryShaderDefaults(desc:ptr ShaderDesc):ShaderDesc {.cdecl, importc:"sg_query_shader_defaults".}
proc queryShaderDefaults*(desc:ShaderDesc):ShaderDesc =
    c_queryShaderDefaults(addr(desc))

proc c_queryPipelineDefaults(desc:ptr PipelineDesc):PipelineDesc {.cdecl, importc:"sg_query_pipeline_defaults".}
proc queryPipelineDefaults*(desc:PipelineDesc):PipelineDesc =
    c_queryPipelineDefaults(addr(desc))

proc c_queryViewDefaults(desc:ptr ViewDesc):ViewDesc {.cdecl, importc:"sg_query_view_defaults".}
proc queryViewDefaults*(desc:ViewDesc):ViewDesc =
    c_queryViewDefaults(addr(desc))

proc c_queryBufferSize(buf:Buffer):int {.cdecl, importc:"sg_query_buffer_size".}
proc queryBufferSize*(buf:Buffer):int =
    c_queryBufferSize(buf)

proc c_queryBufferUsage(buf:Buffer):BufferUsage {.cdecl, importc:"sg_query_buffer_usage".}
proc queryBufferUsage*(buf:Buffer):BufferUsage =
    c_queryBufferUsage(buf)

proc c_queryImageType(img:Image):ImageType {.cdecl, importc:"sg_query_image_type".}
proc queryImageType*(img:Image):ImageType =
    c_queryImageType(img)

proc c_queryImageWidth(img:Image):int32 {.cdecl, importc:"sg_query_image_width".}
proc queryImageWidth*(img:Image):int32 =
    c_queryImageWidth(img)

proc c_queryImageHeight(img:Image):int32 {.cdecl, importc:"sg_query_image_height".}
proc queryImageHeight*(img:Image):int32 =
    c_queryImageHeight(img)

proc c_queryImageNumSlices(img:Image):int32 {.cdecl, importc:"sg_query_image_num_slices".}
proc queryImageNumSlices*(img:Image):int32 =
    c_queryImageNumSlices(img)

proc c_queryImageNumMipmaps(img:Image):int32 {.cdecl, importc:"sg_query_image_num_mipmaps".}
proc queryImageNumMipmaps*(img:Image):int32 =
    c_queryImageNumMipmaps(img)

proc c_queryImagePixelformat(img:Image):PixelFormat {.cdecl, importc:"sg_query_image_pixelformat".}
proc queryImagePixelformat*(img:Image):PixelFormat =
    c_queryImagePixelformat(img)

proc c_queryImageUsage(img:Image):ImageUsage {.cdecl, importc:"sg_query_image_usage".}
proc queryImageUsage*(img:Image):ImageUsage =
    c_queryImageUsage(img)

proc c_queryImageSampleCount(img:Image):int32 {.cdecl, importc:"sg_query_image_sample_count".}
proc queryImageSampleCount*(img:Image):int32 =
    c_queryImageSampleCount(img)

proc c_queryViewType(view:View):ViewType {.cdecl, importc:"sg_query_view_type".}
proc queryViewType*(view:View):ViewType =
    c_queryViewType(view)

proc c_queryViewImage(view:View):Image {.cdecl, importc:"sg_query_view_image".}
proc queryViewImage*(view:View):Image =
    c_queryViewImage(view)

proc c_queryViewBuffer(view:View):Buffer {.cdecl, importc:"sg_query_view_buffer".}
proc queryViewBuffer*(view:View):Buffer =
    c_queryViewBuffer(view)

proc c_allocBuffer():Buffer {.cdecl, importc:"sg_alloc_buffer".}
proc allocBuffer*():Buffer =
    c_allocBuffer()

proc c_allocImage():Image {.cdecl, importc:"sg_alloc_image".}
proc allocImage*():Image =
    c_allocImage()

proc c_allocSampler():Sampler {.cdecl, importc:"sg_alloc_sampler".}
proc allocSampler*():Sampler =
    c_allocSampler()

proc c_allocShader():Shader {.cdecl, importc:"sg_alloc_shader".}
proc allocShader*():Shader =
    c_allocShader()

proc c_allocPipeline():Pipeline {.cdecl, importc:"sg_alloc_pipeline".}
proc allocPipeline*():Pipeline =
    c_allocPipeline()

proc c_allocView():View {.cdecl, importc:"sg_alloc_view".}
proc allocView*():View =
    c_allocView()

proc c_deallocBuffer(buf:Buffer):void {.cdecl, importc:"sg_dealloc_buffer".}
proc deallocBuffer*(buf:Buffer):void =
    c_deallocBuffer(buf)

proc c_deallocImage(img:Image):void {.cdecl, importc:"sg_dealloc_image".}
proc deallocImage*(img:Image):void =
    c_deallocImage(img)

proc c_deallocSampler(smp:Sampler):void {.cdecl, importc:"sg_dealloc_sampler".}
proc deallocSampler*(smp:Sampler):void =
    c_deallocSampler(smp)

proc c_deallocShader(shd:Shader):void {.cdecl, importc:"sg_dealloc_shader".}
proc deallocShader*(shd:Shader):void =
    c_deallocShader(shd)

proc c_deallocPipeline(pip:Pipeline):void {.cdecl, importc:"sg_dealloc_pipeline".}
proc deallocPipeline*(pip:Pipeline):void =
    c_deallocPipeline(pip)

proc c_deallocView(view:View):void {.cdecl, importc:"sg_dealloc_view".}
proc deallocView*(view:View):void =
    c_deallocView(view)

proc c_initBuffer(buf:Buffer, desc:ptr BufferDesc):void {.cdecl, importc:"sg_init_buffer".}
proc initBuffer*(buf:Buffer, desc:BufferDesc):void =
    c_initBuffer(buf, addr(desc))

proc c_initImage(img:Image, desc:ptr ImageDesc):void {.cdecl, importc:"sg_init_image".}
proc initImage*(img:Image, desc:ImageDesc):void =
    c_initImage(img, addr(desc))

proc c_initSampler(smg:Sampler, desc:ptr SamplerDesc):void {.cdecl, importc:"sg_init_sampler".}
proc initSampler*(smg:Sampler, desc:SamplerDesc):void =
    c_initSampler(smg, addr(desc))

proc c_initShader(shd:Shader, desc:ptr ShaderDesc):void {.cdecl, importc:"sg_init_shader".}
proc initShader*(shd:Shader, desc:ShaderDesc):void =
    c_initShader(shd, addr(desc))

proc c_initPipeline(pip:Pipeline, desc:ptr PipelineDesc):void {.cdecl, importc:"sg_init_pipeline".}
proc initPipeline*(pip:Pipeline, desc:PipelineDesc):void =
    c_initPipeline(pip, addr(desc))

proc c_initView(view:View, desc:ptr ViewDesc):void {.cdecl, importc:"sg_init_view".}
proc initView*(view:View, desc:ViewDesc):void =
    c_initView(view, addr(desc))

proc c_uninitBuffer(buf:Buffer):void {.cdecl, importc:"sg_uninit_buffer".}
proc uninitBuffer*(buf:Buffer):void =
    c_uninitBuffer(buf)

proc c_uninitImage(img:Image):void {.cdecl, importc:"sg_uninit_image".}
proc uninitImage*(img:Image):void =
    c_uninitImage(img)

proc c_uninitSampler(smp:Sampler):void {.cdecl, importc:"sg_uninit_sampler".}
proc uninitSampler*(smp:Sampler):void =
    c_uninitSampler(smp)

proc c_uninitShader(shd:Shader):void {.cdecl, importc:"sg_uninit_shader".}
proc uninitShader*(shd:Shader):void =
    c_uninitShader(shd)

proc c_uninitPipeline(pip:Pipeline):void {.cdecl, importc:"sg_uninit_pipeline".}
proc uninitPipeline*(pip:Pipeline):void =
    c_uninitPipeline(pip)

proc c_uninitView(view:View):void {.cdecl, importc:"sg_uninit_view".}
proc uninitView*(view:View):void =
    c_uninitView(view)

proc c_failBuffer(buf:Buffer):void {.cdecl, importc:"sg_fail_buffer".}
proc failBuffer*(buf:Buffer):void =
    c_failBuffer(buf)

proc c_failImage(img:Image):void {.cdecl, importc:"sg_fail_image".}
proc failImage*(img:Image):void =
    c_failImage(img)

proc c_failSampler(smp:Sampler):void {.cdecl, importc:"sg_fail_sampler".}
proc failSampler*(smp:Sampler):void =
    c_failSampler(smp)

proc c_failShader(shd:Shader):void {.cdecl, importc:"sg_fail_shader".}
proc failShader*(shd:Shader):void =
    c_failShader(shd)

proc c_failPipeline(pip:Pipeline):void {.cdecl, importc:"sg_fail_pipeline".}
proc failPipeline*(pip:Pipeline):void =
    c_failPipeline(pip)

proc c_failView(view:View):void {.cdecl, importc:"sg_fail_view".}
proc failView*(view:View):void =
    c_failView(view)

proc c_enableStats():void {.cdecl, importc:"sg_enable_stats".}
proc enableStats*():void =
    c_enableStats()

proc c_disableStats():void {.cdecl, importc:"sg_disable_stats".}
proc disableStats*():void =
    c_disableStats()

proc c_statsEnabled():bool {.cdecl, importc:"sg_stats_enabled".}
proc statsEnabled*():bool =
    c_statsEnabled()

proc c_queryStats():Stats {.cdecl, importc:"sg_query_stats".}
proc queryStats*():Stats =
    c_queryStats()

type D3d11BufferInfo* = object
  buf*:nil pointer

type D3d11ImageInfo* = object
  tex2d*:nil pointer
  tex3d*:nil pointer
  res*:nil pointer

type D3d11SamplerInfo* = object
  smp*:nil pointer

type D3d11ShaderInfo* = object
  cbufs*:array[8, nil pointer]
  vs*:nil pointer
  fs*:nil pointer

converter toD3d11ShaderInfocbufs*[N:static[int]](items: array[N, nil pointer]): array[8, nil pointer] {.requires: N<=8.} =
  for index,item in items.pairs: result[index]=item

type D3d11PipelineInfo* = object
  il*:nil pointer
  rs*:nil pointer
  dss*:nil pointer
  bs*:nil pointer

type D3d11ViewInfo* = object
  srv*:nil pointer
  uav*:nil pointer
  rtv*:nil pointer
  dsv*:nil pointer

type MtlBufferInfo* = object
  buf*:array[2, nil pointer]
  activeSlot*:int32

converter toMtlBufferInfobuf*[N:static[int]](items: array[N, nil pointer]): array[2, nil pointer] {.requires: N<=2.} =
  for index,item in items.pairs: result[index]=item

type MtlImageInfo* = object
  tex*:array[2, nil pointer]
  activeSlot*:int32

converter toMtlImageInfotex*[N:static[int]](items: array[N, nil pointer]): array[2, nil pointer] {.requires: N<=2.} =
  for index,item in items.pairs: result[index]=item

type MtlSamplerInfo* = object
  smp*:nil pointer

type MtlShaderInfo* = object
  vertexLib*:nil pointer
  fragmentLib*:nil pointer
  vertexFunc*:nil pointer
  fragmentFunc*:nil pointer

type MtlPipelineInfo* = object
  rps*:nil pointer
  dss*:nil pointer

type WgpuBufferInfo* = object
  buf*:nil pointer

type WgpuImageInfo* = object
  tex*:nil pointer

type WgpuSamplerInfo* = object
  smp*:nil pointer

type WgpuShaderInfo* = object
  vsMod*:nil pointer
  fsMod*:nil pointer
  bgl*:nil pointer

type WgpuPipelineInfo* = object
  renderPipeline*:nil pointer
  computePipeline*:nil pointer

type WgpuViewInfo* = object
  view*:nil pointer

type GlBufferInfo* = object
  buf*:array[2, uint32]
  activeSlot*:int32

converter toGlBufferInfobuf*[N:static[int]](items: array[N, uint32]): array[2, uint32] {.requires: N<=2.} =
  for index,item in items.pairs: result[index]=item

type GlImageInfo* = object
  tex*:array[2, uint32]
  texTarget*:uint32
  activeSlot*:int32

converter toGlImageInfotex*[N:static[int]](items: array[N, uint32]): array[2, uint32] {.requires: N<=2.} =
  for index,item in items.pairs: result[index]=item

type GlSamplerInfo* = object
  smp*:uint32

type GlShaderInfo* = object
  prog*:uint32

type GlViewInfo* = object
  texView*:array[2, uint32]
  msaaRenderBuffer*:uint32
  msaaResolveFrameBuffer*:uint32

converter toGlViewInfotexView*[N:static[int]](items: array[N, uint32]): array[2, uint32] {.requires: N<=2.} =
  for index,item in items.pairs: result[index]=item

proc c_d3d11Device():nil pointer {.cdecl, importc:"sg_d3d11_device".}
proc d3d11Device*():nil pointer =
    c_d3d11Device()

proc c_d3d11DeviceContext():nil pointer {.cdecl, importc:"sg_d3d11_device_context".}
proc d3d11DeviceContext*():nil pointer =
    c_d3d11DeviceContext()

proc c_d3d11QueryBufferInfo(buf:Buffer):D3d11BufferInfo {.cdecl, importc:"sg_d3d11_query_buffer_info".}
proc d3d11QueryBufferInfo*(buf:Buffer):D3d11BufferInfo =
    c_d3d11QueryBufferInfo(buf)

proc c_d3d11QueryImageInfo(img:Image):D3d11ImageInfo {.cdecl, importc:"sg_d3d11_query_image_info".}
proc d3d11QueryImageInfo*(img:Image):D3d11ImageInfo =
    c_d3d11QueryImageInfo(img)

proc c_d3d11QuerySamplerInfo(smp:Sampler):D3d11SamplerInfo {.cdecl, importc:"sg_d3d11_query_sampler_info".}
proc d3d11QuerySamplerInfo*(smp:Sampler):D3d11SamplerInfo =
    c_d3d11QuerySamplerInfo(smp)

proc c_d3d11QueryShaderInfo(shd:Shader):D3d11ShaderInfo {.cdecl, importc:"sg_d3d11_query_shader_info".}
proc d3d11QueryShaderInfo*(shd:Shader):D3d11ShaderInfo =
    c_d3d11QueryShaderInfo(shd)

proc c_d3d11QueryPipelineInfo(pip:Pipeline):D3d11PipelineInfo {.cdecl, importc:"sg_d3d11_query_pipeline_info".}
proc d3d11QueryPipelineInfo*(pip:Pipeline):D3d11PipelineInfo =
    c_d3d11QueryPipelineInfo(pip)

proc c_d3d11QueryViewInfo(view:View):D3d11ViewInfo {.cdecl, importc:"sg_d3d11_query_view_info".}
proc d3d11QueryViewInfo*(view:View):D3d11ViewInfo =
    c_d3d11QueryViewInfo(view)

proc c_mtlDevice():nil pointer {.cdecl, importc:"sg_mtl_device".}
proc mtlDevice*():nil pointer =
    c_mtlDevice()

proc c_mtlRenderCommandEncoder():nil pointer {.cdecl, importc:"sg_mtl_render_command_encoder".}
proc mtlRenderCommandEncoder*():nil pointer =
    c_mtlRenderCommandEncoder()

proc c_mtlComputeCommandEncoder():nil pointer {.cdecl, importc:"sg_mtl_compute_command_encoder".}
proc mtlComputeCommandEncoder*():nil pointer =
    c_mtlComputeCommandEncoder()

proc c_mtlCommandQueue():nil pointer {.cdecl, importc:"sg_mtl_command_queue".}
proc mtlCommandQueue*():nil pointer =
    c_mtlCommandQueue()

proc c_mtlQueryBufferInfo(buf:Buffer):MtlBufferInfo {.cdecl, importc:"sg_mtl_query_buffer_info".}
proc mtlQueryBufferInfo*(buf:Buffer):MtlBufferInfo =
    c_mtlQueryBufferInfo(buf)

proc c_mtlQueryImageInfo(img:Image):MtlImageInfo {.cdecl, importc:"sg_mtl_query_image_info".}
proc mtlQueryImageInfo*(img:Image):MtlImageInfo =
    c_mtlQueryImageInfo(img)

proc c_mtlQuerySamplerInfo(smp:Sampler):MtlSamplerInfo {.cdecl, importc:"sg_mtl_query_sampler_info".}
proc mtlQuerySamplerInfo*(smp:Sampler):MtlSamplerInfo =
    c_mtlQuerySamplerInfo(smp)

proc c_mtlQueryShaderInfo(shd:Shader):MtlShaderInfo {.cdecl, importc:"sg_mtl_query_shader_info".}
proc mtlQueryShaderInfo*(shd:Shader):MtlShaderInfo =
    c_mtlQueryShaderInfo(shd)

proc c_mtlQueryPipelineInfo(pip:Pipeline):MtlPipelineInfo {.cdecl, importc:"sg_mtl_query_pipeline_info".}
proc mtlQueryPipelineInfo*(pip:Pipeline):MtlPipelineInfo =
    c_mtlQueryPipelineInfo(pip)

proc c_wgpuDevice():nil pointer {.cdecl, importc:"sg_wgpu_device".}
proc wgpuDevice*():nil pointer =
    c_wgpuDevice()

proc c_wgpuQueue():nil pointer {.cdecl, importc:"sg_wgpu_queue".}
proc wgpuQueue*():nil pointer =
    c_wgpuQueue()

proc c_wgpuCommandEncoder():nil pointer {.cdecl, importc:"sg_wgpu_command_encoder".}
proc wgpuCommandEncoder*():nil pointer =
    c_wgpuCommandEncoder()

proc c_wgpuRenderPassEncoder():nil pointer {.cdecl, importc:"sg_wgpu_render_pass_encoder".}
proc wgpuRenderPassEncoder*():nil pointer =
    c_wgpuRenderPassEncoder()

proc c_wgpuComputePassEncoder():nil pointer {.cdecl, importc:"sg_wgpu_compute_pass_encoder".}
proc wgpuComputePassEncoder*():nil pointer =
    c_wgpuComputePassEncoder()

proc c_wgpuQueryBufferInfo(buf:Buffer):WgpuBufferInfo {.cdecl, importc:"sg_wgpu_query_buffer_info".}
proc wgpuQueryBufferInfo*(buf:Buffer):WgpuBufferInfo =
    c_wgpuQueryBufferInfo(buf)

proc c_wgpuQueryImageInfo(img:Image):WgpuImageInfo {.cdecl, importc:"sg_wgpu_query_image_info".}
proc wgpuQueryImageInfo*(img:Image):WgpuImageInfo =
    c_wgpuQueryImageInfo(img)

proc c_wgpuQuerySamplerInfo(smp:Sampler):WgpuSamplerInfo {.cdecl, importc:"sg_wgpu_query_sampler_info".}
proc wgpuQuerySamplerInfo*(smp:Sampler):WgpuSamplerInfo =
    c_wgpuQuerySamplerInfo(smp)

proc c_wgpuQueryShaderInfo(shd:Shader):WgpuShaderInfo {.cdecl, importc:"sg_wgpu_query_shader_info".}
proc wgpuQueryShaderInfo*(shd:Shader):WgpuShaderInfo =
    c_wgpuQueryShaderInfo(shd)

proc c_wgpuQueryPipelineInfo(pip:Pipeline):WgpuPipelineInfo {.cdecl, importc:"sg_wgpu_query_pipeline_info".}
proc wgpuQueryPipelineInfo*(pip:Pipeline):WgpuPipelineInfo =
    c_wgpuQueryPipelineInfo(pip)

proc c_wgpuQueryViewInfo(view:View):WgpuViewInfo {.cdecl, importc:"sg_wgpu_query_view_info".}
proc wgpuQueryViewInfo*(view:View):WgpuViewInfo =
    c_wgpuQueryViewInfo(view)

proc c_glQueryBufferInfo(buf:Buffer):GlBufferInfo {.cdecl, importc:"sg_gl_query_buffer_info".}
proc glQueryBufferInfo*(buf:Buffer):GlBufferInfo =
    c_glQueryBufferInfo(buf)

proc c_glQueryImageInfo(img:Image):GlImageInfo {.cdecl, importc:"sg_gl_query_image_info".}
proc glQueryImageInfo*(img:Image):GlImageInfo =
    c_glQueryImageInfo(img)

proc c_glQuerySamplerInfo(smp:Sampler):GlSamplerInfo {.cdecl, importc:"sg_gl_query_sampler_info".}
proc glQuerySamplerInfo*(smp:Sampler):GlSamplerInfo =
    c_glQuerySamplerInfo(smp)

proc c_glQueryShaderInfo(shd:Shader):GlShaderInfo {.cdecl, importc:"sg_gl_query_shader_info".}
proc glQueryShaderInfo*(shd:Shader):GlShaderInfo =
    c_glQueryShaderInfo(shd)

proc c_glQueryViewInfo(view:View):GlViewInfo {.cdecl, importc:"sg_gl_query_view_info".}
proc glQueryViewInfo*(view:View):GlViewInfo =
    c_glQueryViewInfo(view)

when defined emscripten:
  const gl*    = true
  const d3d11* = false
  const metal* = false
  const emscripten* = true
elif defined gl:
  const gl*    = true
  const d3d11* = false
  const metal* = false
  const emscripten* = false
elif defined windows:
  const gl*    = false
  const d3d11* = true
  const metal* = false
  const emscripten* = false
elif defined macosx:
  const gl*    = false
  const d3d11* = false
  const metal* = true
  const emscripten* = false
elif defined linux:
  const gl*    = true
  const d3d11* = false
  const metal* = false
  const emscripten* = false
else:
  error("unsupported platform")

when defined emscripten:
  {.passL:"-lGL -ldl".}
  {.passC:"-DSOKOL_GLES3".}
  {.passL: "-s MIN_WEBGL_VERSION=2 -s MAX_WEBGL_VERSION=2".}
elif defined windows:
  when not defined vcc:
    {.passL:"-lkernel32 -luser32 -lshell32 -lgdi32".}
  when defined gl:
    {.passC:"-DSOKOL_GLCORE".}
  else:
    {.passC:"-DSOKOL_D3D11".}
    when not defined vcc:
      {.passL:"-ld3d11 -ldxgi".}
elif defined macosx:
  {.passC:"-x objective-c".}
  {.passL:"-framework Cocoa -framework QuartzCore".}
  when defined gl:
    {.passC:"-DSOKOL_GLCORE".}
    {.passL:"-framework OpenGL".}
  else:
    {.passC:"-DSOKOL_METAL".}
    {.passL:"-framework Metal".}
elif defined linux:
  {.passC:"-DSOKOL_GLCORE".}
  {.passL:"-lX11 -lXi -lXcursor -lGL -lm -ldl -lpthread".}
else:
  error("unsupported platform")

## Convert a 4-element tuple of numbers to a gfx.Color
converter toColor*[R:SomeNumber,G:SomeNumber,B:SomeNumber,A:SomeNumber](rgba: tuple [r:R,g:G,b:B,a:A]):Color =
  Color(r:rgba.r.float32, g:rgba.g.float32, b:rgba.b.float32, a:rgba.a.float32)

## Convert a 3-element tuple of numbers to a gfx.Color
converter toColor*[R:SomeNumber,G:SomeNumber,B:SomeNumber](rgba: tuple [r:R,g:G,b:B]):Color =
  Color(r:rgba.r.float32, g:rgba.g.float32, b:rgba.b.float32, a:1.float32)

{.passC:"-DIMPL".}
when defined(release):
  {.passC:"-DNDEBUG".}
{.compile:"c/sokol_gfx.c".}
