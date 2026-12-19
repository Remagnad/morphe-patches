package com.android.systemui.plugins.keyguardstatusview;

import com.honeyspace.ui.common.parser.a;
import i4.e;

/* JADX INFO: loaded from: classes.dex */
public final class PluginFaceWidgetColorScheme {
    private int accentPrimaryFromScheme;
    private int accentSecondaryFromScheme;
    private int backgroundEndFromScheme;
    private int backgroundStartFromScheme;
    private int surfaceFromScheme;

    public PluginFaceWidgetColorScheme(int i6, int i10, int i11, int i12, int i13) {
        this.surfaceFromScheme = i6;
        this.accentPrimaryFromScheme = i10;
        this.accentSecondaryFromScheme = i11;
        this.backgroundStartFromScheme = i12;
        this.backgroundEndFromScheme = i13;
    }

    public static /* synthetic */ PluginFaceWidgetColorScheme copy$default(PluginFaceWidgetColorScheme pluginFaceWidgetColorScheme, int i6, int i10, int i11, int i12, int i13, int i14, Object obj) {
        if ((i14 & 1) != 0) {
            i6 = pluginFaceWidgetColorScheme.surfaceFromScheme;
        }
        if ((i14 & 2) != 0) {
            i10 = pluginFaceWidgetColorScheme.accentPrimaryFromScheme;
        }
        int i15 = i10;
        if ((i14 & 4) != 0) {
            i11 = pluginFaceWidgetColorScheme.accentSecondaryFromScheme;
        }
        int i16 = i11;
        if ((i14 & 8) != 0) {
            i12 = pluginFaceWidgetColorScheme.backgroundStartFromScheme;
        }
        int i17 = i12;
        if ((i14 & 16) != 0) {
            i13 = pluginFaceWidgetColorScheme.backgroundEndFromScheme;
        }
        return pluginFaceWidgetColorScheme.copy(i6, i15, i16, i17, i13);
    }

    public final int component1() {
        return this.surfaceFromScheme;
    }

    public final int component2() {
        return this.accentPrimaryFromScheme;
    }

    public final int component3() {
        return this.accentSecondaryFromScheme;
    }

    public final int component4() {
        return this.backgroundStartFromScheme;
    }

    public final int component5() {
        return this.backgroundEndFromScheme;
    }

    public final PluginFaceWidgetColorScheme copy(int i6, int i10, int i11, int i12, int i13) {
        return new PluginFaceWidgetColorScheme(i6, i10, i11, i12, i13);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof PluginFaceWidgetColorScheme)) {
            return false;
        }
        PluginFaceWidgetColorScheme pluginFaceWidgetColorScheme = (PluginFaceWidgetColorScheme) obj;
        return this.surfaceFromScheme == pluginFaceWidgetColorScheme.surfaceFromScheme && this.accentPrimaryFromScheme == pluginFaceWidgetColorScheme.accentPrimaryFromScheme && this.accentSecondaryFromScheme == pluginFaceWidgetColorScheme.accentSecondaryFromScheme && this.backgroundStartFromScheme == pluginFaceWidgetColorScheme.backgroundStartFromScheme && this.backgroundEndFromScheme == pluginFaceWidgetColorScheme.backgroundEndFromScheme;
    }

    public final int getAccentPrimaryFromScheme() {
        return this.accentPrimaryFromScheme;
    }

    public final int getAccentSecondaryFromScheme() {
        return this.accentSecondaryFromScheme;
    }

    public final int getBackgroundEndFromScheme() {
        return this.backgroundEndFromScheme;
    }

    public final int getBackgroundStartFromScheme() {
        return this.backgroundStartFromScheme;
    }

    public final int getSurfaceFromScheme() {
        return this.surfaceFromScheme;
    }

    public int hashCode() {
        return Integer.hashCode(this.backgroundEndFromScheme) + e.e(this.backgroundStartFromScheme, e.e(this.accentSecondaryFromScheme, e.e(this.accentPrimaryFromScheme, Integer.hashCode(this.surfaceFromScheme) * 31, 31), 31), 31);
    }

    public final void setAccentPrimaryFromScheme(int i6) {
        this.accentPrimaryFromScheme = i6;
    }

    public final void setAccentSecondaryFromScheme(int i6) {
        this.accentSecondaryFromScheme = i6;
    }

    public final void setBackgroundEndFromScheme(int i6) {
        this.backgroundEndFromScheme = i6;
    }

    public final void setBackgroundStartFromScheme(int i6) {
        this.backgroundStartFromScheme = i6;
    }

    public final void setSurfaceFromScheme(int i6) {
        this.surfaceFromScheme = i6;
    }

    public String toString() {
        int i6 = this.surfaceFromScheme;
        int i10 = this.accentPrimaryFromScheme;
        int i11 = this.accentSecondaryFromScheme;
        int i12 = this.backgroundStartFromScheme;
        int i13 = this.backgroundEndFromScheme;
        StringBuilder sbS = android.support.v4.media.e.s("PluginFaceWidgetColorScheme(surfaceFromScheme=", i6, ", accentPrimaryFromScheme=", i10, ", accentSecondaryFromScheme=");
        e.u(sbS, i11, ", backgroundStartFromScheme=", i12, ", backgroundEndFromScheme=");
        return a.l(sbS, i13, ")");
    }
}
