package com.honeyspace.sdk.transition;

import android.content.Intent;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public interface AnimatableIconView extends SearchableView {
    Drawable currentDrawable();

    void forceHideBadge();

    boolean getHorizontalStyle();

    int iconSize();

    boolean isBadgeDecoratedIcon(Intent intent);

    boolean isSuppliedIcon();

    void setIconVisible(boolean z2);
}
