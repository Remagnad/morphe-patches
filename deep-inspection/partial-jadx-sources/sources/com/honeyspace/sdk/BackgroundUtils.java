package com.honeyspace.sdk;

import android.graphics.Bitmap;
import android.graphics.Rect;
import com.honeyspace.sdk.source.HomeUpDataSource;

/* JADX INFO: loaded from: classes.dex */
public interface BackgroundUtils {

    public enum CustomBlurSetting {
        DefaultSetting,
        FolderSetting
    }

    public static final class DefaultImpls {
        public static /* synthetic */ boolean useDimForBlur$default(BackgroundUtils backgroundUtils, CustomBlurSetting customBlurSetting, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: useDimForBlur");
            }
            if ((i6 & 1) != 0) {
                customBlurSetting = CustomBlurSetting.DefaultSetting;
            }
            return backgroundUtils.useDimForBlur(customBlurSetting);
        }

        public static /* synthetic */ boolean useHomeUpBlurFactor$default(BackgroundUtils backgroundUtils, CustomBlurSetting customBlurSetting, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: useHomeUpBlurFactor");
            }
            if ((i6 & 1) != 0) {
                customBlurSetting = CustomBlurSetting.DefaultSetting;
            }
            return backgroundUtils.useHomeUpBlurFactor(customBlurSetting);
        }
    }

    float getHomeUpBlurFactor();

    int getHomeUpDimColor();

    float getHomeUpDimFactor();

    boolean getSupportCapturedBlur();

    boolean isCurveEffectNeeded();

    boolean isDimOnly();

    boolean isReduceTransparencyEnabled();

    Bitmap takeScreenshot(int i6, int i10, boolean z2, Rect rect, int i11, int i12, boolean z3, int i13, boolean z9);

    void updateHomeUpBackgroundBlurData(HomeUpDataSource.BackgroundBlurData backgroundBlurData);

    void updateHomeUpBackgroundDimData(HomeUpDataSource.BackgroundDimData backgroundDimData);

    boolean useDimForBlur(CustomBlurSetting customBlurSetting);

    boolean useHomeUpBlurFactor(CustomBlurSetting customBlurSetting);

    boolean useHomeUpDimFactor();
}
