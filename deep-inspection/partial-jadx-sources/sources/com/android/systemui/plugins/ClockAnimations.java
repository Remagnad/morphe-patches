package com.android.systemui.plugins;

/* JADX INFO: loaded from: classes.dex */
public interface ClockAnimations {
    void charge();

    void doze(float f10);

    void enter();

    void fold(float f10);

    void onPickerCarouselSwiping(float f10);

    void onPositionUpdated(int i6, int i10, float f10);
}
