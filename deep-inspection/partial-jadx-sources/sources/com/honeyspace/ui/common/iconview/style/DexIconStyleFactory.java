package com.honeyspace.ui.common.iconview.style;

import android.content.Context;
import android.graphics.Point;
import gi.k;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class DexIconStyleFactory extends AbsIconStyleFactory {
    private final String tag;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DexIconStyleFactory(Context context) {
        super(context);
        k.m(context, "context");
        this.tag = "DexIconStyleFactory";
    }

    @Override // com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory
    public IconDisplayOption getDefaultDisplayOption() {
        return new IconDisplayOption(0.025f, 0.025f, 0.03f, 0.0f, 0.0f, 0.0f, 56, null);
    }

    @Override // com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory
    public void setDisplayOptionList(HashMap<Point, IconDisplayOption> map, int i6) {
        k.m(map, "map");
        map.put(new Point(14, 7), new IconDisplayOption(0.025f, 0.025f, 0.03f, 0.0f, 0.0f, 0.0f, 56, null));
    }
}
