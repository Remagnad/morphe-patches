package com.honeyspace.sdk;

import android.content.res.Resources;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public abstract class FinderScreen implements HoneyState {
    private final float capturedBlurFactor;
    private final HoneyScreen.Name name;

    public static final class Normal extends FinderScreen implements NormalMode {
        public static final Normal INSTANCE = new Normal();

        /* JADX WARN: Multi-variable type inference failed */
        private Normal() {
            super(null, 1, 0 == true ? 1 : 0);
        }
    }

    public /* synthetic */ FinderScreen(HoneyScreen.Name name, f fVar) {
        this(name);
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public float getBlurFactor(BackgroundUtils backgroundUtils) {
        k.m(backgroundUtils, "backgroundUtils");
        return BackgroundUtils.DefaultImpls.useHomeUpBlurFactor$default(backgroundUtils, null, 1, null) ? 1.0f : 2.0f;
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public float getCapturedBlurFactor() {
        return this.capturedBlurFactor;
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public int getDimColor(BackgroundUtils backgroundUtils) {
        return HoneyState.DefaultImpls.getDimColor(this, backgroundUtils);
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public int getDimColorResourceId(BackgroundUtils backgroundUtils) {
        k.m(backgroundUtils, "backgroundUtils");
        return R.color.apps_dim_color;
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public float getDimFactor(Resources resources, BackgroundUtils backgroundUtils) {
        k.m(resources, "res");
        k.m(backgroundUtils, "backgroundUtils");
        if (backgroundUtils.isCurveEffectNeeded()) {
            return 0.0f;
        }
        return (backgroundUtils.isDimOnly() ? resources.getInteger(R.integer.config_appsBgDarkenDimOnly) : resources.getInteger(R.integer.config_appsBgDarken)) / 100.0f;
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public float getMaxY(Resources resources, BackgroundUtils backgroundUtils) {
        k.m(resources, "res");
        k.m(backgroundUtils, "backgroundUtils");
        return AppScreen.Normal.INSTANCE.getMaxY(resources, backgroundUtils);
    }

    public final HoneyScreen.Name getName() {
        return this.name;
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public boolean getNeedToUpdateDimColor() {
        return HoneyState.DefaultImpls.getNeedToUpdateDimColor(this);
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public boolean getNeedToUpdateProperty() {
        return HoneyState.DefaultImpls.getNeedToUpdateProperty(this);
    }

    @Override // com.honeyspace.sdk.HoneyState
    public HoneyScreen.Name getScreenName() {
        return this.name;
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public boolean supportHomeUpBlur() {
        return HoneyState.DefaultImpls.supportHomeUpBlur(this);
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public boolean supportHomeUpDim() {
        return HoneyState.DefaultImpls.supportHomeUpDim(this);
    }

    private FinderScreen(HoneyScreen.Name name) {
        this.name = name;
        this.capturedBlurFactor = 2.0f;
    }

    public /* synthetic */ FinderScreen(HoneyScreen.Name name, int i6, f fVar) {
        this((i6 & 1) != 0 ? HoneyScreen.Name.FINDER : name, null);
    }
}
