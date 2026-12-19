package com.honeyspace.sdk;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.view.ViewGroup;
import androidx.lifecycle.Lifecycle;

/* JADX INFO: loaded from: classes.dex */
public interface BackgroundManager {

    public static final class DefaultImpls {
        public static /* synthetic */ void checkAndUpdateBackgroundEffect$default(BackgroundManager backgroundManager, Resources resources, int i6, HoneyBackground honeyBackground, boolean z2, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: checkAndUpdateBackgroundEffect");
            }
            if ((i10 & 1) != 0) {
                resources = null;
            }
            backgroundManager.checkAndUpdateBackgroundEffect(resources, i6, honeyBackground, z2);
        }

        public static /* synthetic */ void setProgress$default(BackgroundManager backgroundManager, Resources resources, HoneyBackground honeyBackground, float f10, int i6, boolean z2, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: setProgress");
            }
            if ((i10 & 16) != 0) {
                z2 = true;
            }
            backgroundManager.setProgress(resources, honeyBackground, f10, i6, z2);
        }

        public static /* synthetic */ void updateProperties$default(BackgroundManager backgroundManager, int i6, HoneyBackground honeyBackground, boolean z2, boolean z3, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: updateProperties");
            }
            if ((i10 & 4) != 0) {
                z2 = true;
            }
            if ((i10 & 8) != 0) {
                z3 = false;
            }
            backgroundManager.updateProperties(i6, honeyBackground, z2, z3);
        }
    }

    public enum PropertyType {
        WALLPAPER_BLUR,
        DIM
    }

    void addViews(Context context, ViewGroup viewGroup, Lifecycle lifecycle);

    void addWallpaperView(Context context, ViewGroup viewGroup, Lifecycle lifecycle);

    void checkAndUpdateBackgroundEffect(Resources resources, int i6, HoneyBackground honeyBackground, boolean z2);

    void forceUpdateLastProperty(int i6, PropertyType propertyType, float f10);

    float getBlurFactor(HoneyState honeyState);

    Bitmap getCapturedBlurBitmap(Rect rect);

    void onConfigurationChanged(Resources resources, Context context);

    void setProgress(Resources resources, HoneyBackground honeyBackground, float f10, int i6, boolean z2);

    void updateEffectByReduceTransparency();

    void updateLastBackgroundEffect(int i6);

    void updateProperties(int i6, HoneyBackground honeyBackground, boolean z2, boolean z3);

    boolean useHomeUpDimOrBlurFactor();

    void wallpaperShowAndFadeout(Context context, Bitmap bitmap);
}
