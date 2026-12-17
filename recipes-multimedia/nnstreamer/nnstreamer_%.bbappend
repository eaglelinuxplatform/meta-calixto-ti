# Build nnstreamer without onnxruntime if anything still pulls it in
PACKAGECONFIG:remove = "onnxruntime"
