#include "EffectRegistry.hpp"

static const std::string DUST_FRAG = R"#(
uniform float uGrainSize;
uniform float uDriftSpeed;
uniform float uSeed;

void main() {
    float progress = uForOpening ? 1.0 - uProgress : uProgress;

    vec2 pixelCoord = iTexCoord.st * uSize;
    vec2 grain = floor(pixelCoord / uGrainSize);

    float particleNoise = hash12(grain + uSeed);
    float particleNoise2 = hash12(grain * 1.7 + uSeed + 31.0);

    float spawnTime = particleNoise * 0.6;
    float localProgress = clamp((progress - spawnTime) / (1.0 - spawnTime), 0.0, 1.0);

    if (localProgress <= 0.0) {
        vec4 oColor = getInputColor(iTexCoord.st);
        setOutputColor(oColor);
        return;
    }

    float eased = localProgress * localProgress;

    float driftX = (particleNoise2 - 0.5) * 2.0 * uDriftSpeed * eased;
    float driftY = -eased * uDriftSpeed * (0.5 + particleNoise * 0.5);

    vec2 srcUV = iTexCoord.st + vec2(driftX, driftY) / uSize * uGrainSize;

    vec4 oColor = getInputColor(srcUV);

    float fadeOut = 1.0 - smoothstep(0.3, 1.0, localProgress);

    float shrink = 1.0 - eased * 0.5;
    vec2 grainCenter = (grain + 0.5) * uGrainSize / uSize;
    vec2 fromCenter = iTexCoord.st - grainCenter;
    float distFromCenter = length(fromCenter * uSize / uGrainSize);
    float particleMask = smoothstep(0.5 * shrink, 0.45 * shrink, distFromCenter);

    oColor.a *= fadeOut * particleMask;

    setOutputColor(oColor);
}
)#";

class DustEffect : public IEffect {
  public:
    std::string name() const override { return "dust"; }
    std::string fragmentSource() const override { return DUST_FRAG; }

    void registerConfig(HANDLE handle) const override {
        HyprlandAPI::addConfigValue(handle, "plugin:hfx:dust_grain_size", Hyprlang::FLOAT{6.0});
        HyprlandAPI::addConfigValue(handle, "plugin:hfx:dust_drift_speed", Hyprlang::FLOAT{80.0});
    }

    std::vector<std::string> uniformNames() const override {
        return {"uGrainSize", "uDriftSpeed", "uSeed"};
    }

    void setUniforms(const SHFXShader& shader, HANDLE handle, float seed) const override {
        static auto* const PGRAIN = (Hyprlang::FLOAT* const*)
            HyprlandAPI::getConfigValue(handle, "plugin:hfx:dust_grain_size")->getDataStaticPtr();
        static auto* const PDRIFT = (Hyprlang::FLOAT* const*)
            HyprlandAPI::getConfigValue(handle, "plugin:hfx:dust_drift_speed")->getDataStaticPtr();

        glUniform1f(shader.uniforms.at("uGrainSize"), static_cast<float>(**PGRAIN));
        glUniform1f(shader.uniforms.at("uDriftSpeed"), static_cast<float>(**PDRIFT));
        glUniform1f(shader.uniforms.at("uSeed"), seed);
    }
};

static bool _reg = [] {
    EffectRegistry::instance().registerEffect(std::make_unique<DustEffect>());
    return true;
}();
