package com.android.systemui.shared.controls;

import android.graphics.drawable.Icon;
import android.os.SystemProperties;
import android.service.controls.Control;
import android.service.controls.CustomControl;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* JADX INFO: loaded from: classes.dex */
public class StatelessBuilderWrapper {
    public static final int LAYOUT_TYPE_NORMAL = 0;
    public static final int LAYOUT_TYPE_SMALL = 1;
    private static final int ONEUI_5_0 = 50000;
    private static final int ONEUI_5_1 = 50100;
    private static final String ONEUI_VERSION = "ro.build.version.oneui";
    private Control.StatelessBuilder mBuilder;
    private CustomControl.CustomStatelessBuilder mCustomBuilder;
    private int mOneUIVersion;

    @Retention(RetentionPolicy.SOURCE)
    public @interface LayoutType {
    }

    public StatelessBuilderWrapper(Control.StatelessBuilder statelessBuilder) {
        this.mBuilder = statelessBuilder;
        int i6 = SystemProperties.getInt(ONEUI_VERSION, 0);
        this.mOneUIVersion = i6;
        if (ONEUI_5_0 <= i6) {
            this.mCustomBuilder = statelessBuilder.getCustomStatelessBuilder();
        }
    }

    public Control build() {
        return this.mBuilder.build();
    }

    public StatelessBuilderWrapper setCustomIconAnimationJson(String str, String str2) {
        this.mBuilder.setCustomIconAnimationJson(str, str2);
        return this;
    }

    public StatelessBuilderWrapper setCustomIconAnimationRepeatCount(int i6) {
        this.mBuilder.setCustomIconAnimationRepeatCount(i6);
        return this;
    }

    public StatelessBuilderWrapper setCustomIconAnimationStartAndEndFrame(int i6, int i10) {
        this.mBuilder.setCustomIconAnimationStartAndEndFrame(i6, i10);
        return this;
    }

    public StatelessBuilderWrapper setLayoutType(int i6) {
        this.mBuilder.setLayoutType(i6);
        return this;
    }

    public StatelessBuilderWrapper setOverlayCustomIcon(Icon icon) {
        if (ONEUI_5_1 <= this.mOneUIVersion) {
            this.mCustomBuilder.setOverlayCustomIcon(icon);
        }
        return this;
    }

    public StatelessBuilderWrapper setUseCustomIconWithoutPadding(Boolean bool) {
        this.mBuilder.setUseCustomIconWithoutPadding(bool.booleanValue());
        return this;
    }

    public StatelessBuilderWrapper setUseCustomIconWithoutShadowBg(Boolean bool) {
        this.mBuilder.setUseCustomIconWithoutShadowBg(bool.booleanValue());
        return this;
    }
}
