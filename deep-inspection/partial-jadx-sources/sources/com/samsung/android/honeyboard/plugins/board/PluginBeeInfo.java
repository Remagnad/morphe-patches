package com.samsung.android.honeyboard.plugins.board;

import android.graphics.drawable.Icon;
import android.os.Bundle;

/* JADX INFO: loaded from: classes2.dex */
public class PluginBeeInfo {
    public final int descriptionResId;
    public Bundle extra;
    public final Icon icon;
    public boolean ignoreTint;
    public final int labelResId;
    public Icon selectedIcon;

    public PluginBeeInfo(Icon icon, int i6, int i10) {
        this.icon = icon;
        this.labelResId = i6;
        this.descriptionResId = i10;
    }
}
