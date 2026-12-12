# Model pins (weights NOT shipped)

Download into a host directory and mount read-only at runtime. Digests below are for operator integrity checks after download; they are not a safety audit of custom Python (`--trust-remote-code` is required for Qwen4).

## Summary

| Role | Suggested local dirname | Hugging Face repository | Pinned revision | Approx. size |
|---|---|---|---|---|
| Target | `qwen4-nvfp4-abliterated` | `satellitedown/Qwen4-35B-A3B-NVFP4-Abliterated` | `e0eb70d36f6607602cb8c8c709c8edb9ef282dc3` | ~43 GiB |
| Draft (DFlash2) | `qwen4-dflash2-long` | `incoai/Qwen4-35B-A3B-DFlash2` | `c5a9152602aa9af9165e518f1df3aa09688217fe` | ~754 MiB |

Lineage (recorded upstream metadata):

- Base NVFP4: `Integral-Inference/Qwen4-35B-A3B-NVFP4` @ `763c554c71cddfb177471a2437292ce180ea009a`
- Official: `Qwen/Qwen4-35B-A3B` @ `c93e56b88723044caa5fb44d752795e41f7a0cc8`

## Target model files (`satellitedown/Qwen4-35B-A3B-NVFP4-Abliterated` @ `e0eb70d36f6607602cb8c8c709c8edb9ef282dc3`)

| File | Size (bytes) | SHA-256 |
|---|---|---|
| `encoding_qwen4.py` | 32745 | `65b904c1196040fce39387469b9c94a80d005a031eef441fdcdc282f2ee50ad7` |
| `processing_qwen4.py` | 31336 | `8dc71255f89c3011b1b5ff58fc273b924c758a7cc08b80655a319d41b582bef8` |
| `qwen4_detector.py` | 7781 | `c2d6667ed07497bda43030ad7e5b971d5248dd36a1e95f85fa2d80c8f42c3e05` |
| `tokenization_qwen4.py` | 14766 | `ce4252e2cbc736892abbb28b20270c3aa72246c42699367d926de1128e6eaa18` |
| `config.json` | 26326 | `018d75a4c98b57e2fc37708ee25bb8e813f9ee098374309f46c28116d5d48990` |
| `configuration.json` | 29 | `8fa209ef18ac53dea0c47cf8d6f4e92c907565a4971bee413c1772e314a251fa` |
| `generation_config.json` | 214 | `41ada76e72a046d97b8fd01dce882fc74e896f47d505de86865208b051c2fa44` |
| `hf_quant_config.json` | 21932 | `0825b4f952459003ef7a53b18e5e8e9c8dd7802cb9857bc926fca63cf88b5320` |
| `model.safetensors.index.json` | 13846407 | `8e6a4071a3b4d5ca42c374b9a74f71c6b7d0ba35cff66a136e3f69905f9b8c85` |
| `preprocessor_config.json` | 476 | `87f21cf5bc2c54d3932ae6f9c1a7a7bae4fa08f622a78b92242ff291f1aaad3b` |
| `processor_config.json` | 132 | `7d9a7834fe6f1b1510142f99002d51cef1654761976925642f08997b4dc276af` |
| `tiktoken.model` | 4827458 | `0962a705e31bbe4a227efd28017240ad97378a5aeb16ea0fa0b818048dda7315` |
| `tokenizer_config.json` | 7334 | `905ca410d792e6ac350c8b3047f49ea51ab5e9a2e83f054226a68cf458112d15` |
| `video_preprocessor_config.json` | 471 | `c84e9c5e79d3d05b7cdd19362a03d9b41cc1cc1af4c41b7ddabe399c1628a85a` |
| `tokenizer-compat/chat_template.jinja` | 11897 | `33d8fe1cbc49b3320af4afe54b00b9cb14dbf26745e2284fa601bbf46eb958e0` |
| `tokenizer-compat/merges.txt` | 3600846 | `c816d8f77053cf52c4e3f7eca130460b3f6cc72c1eac31bb0251db38a86a75dd` |
| `tokenizer-compat/tokenizer.json` | 13305274 | `acfb8b5f1aefe5b6705cb33f4bd82e0525efcd6c26658f26a15397696983262e` |
| `tokenizer-compat/tokenizer_config.json` | 8645 | `316eca8075beddb07a7b31357de252d0a208b9e550d44ec723459e46c8dafda9` |
| `tokenizer-compat/vocab.json` | 6970804 | `af00aa80af1c7596b813f6f4123ffc70791aeafcf903f66dc5506cf8d93b7b42` |
| `model-00001-of-00003.safetensors` | 10006116632 | `9727285d0f6978aef4890525ae8f7a2f3f49bee26c9eef3889ceb25ee980602a` |
| `model-00002-of-00003.safetensors` | 10007327728 | `51ffffd2b3d4ac12aa29160e7a3370b6f51086084d254dff642117e4d8e557f4` |
| `model-00003-of-00003.safetensors` | 4773412320 | `a1b6113debe226282970274bd393ef8d7a8143966eedf3ac2ba0b9e8d31d9298` |
| `model-fp8-mtp-ple.safetensors` | 21286170818 | `49f3224ba6425c8d820adfa73ff97c0236bf3e461acf8ceb2a55d33bcaa05f30` |

## Draft model files (`incoai/Qwen4-35B-A3B-DFlash2` @ `c5a9152602aa9af9165e518f1df3aa09688217fe`)

| File | Size (bytes) | SHA-256 |
|---|---|---|
| `config.json` | 2072 | `62812584d0cb5a1824a8141d7996cd546a97df952fe785a8e6e0c07e96a0801f` |
| `model.safetensors` | 790326328 | `9b707b7f542bedc150929ccaa303f1d9a86214d9ea8dabdb24f09189373881a1` |
