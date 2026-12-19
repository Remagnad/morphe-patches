package com.honeyspace.ui.common.iconview.style;

import android.content.Context;
import android.graphics.Point;
import gi.k;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class FoldCoverMainSyncIconStyleFactory extends FoldMainIconStyleFactory {
    private IconDisplayOption defaultOption;
    private final String tag;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FoldCoverMainSyncIconStyleFactory(Context context) {
        super(context);
        k.m(context, "context");
        this.tag = "FoldCoverMainSyncIconStyleFactory";
    }

    @Override // com.honeyspace.ui.common.iconview.style.FoldMainIconStyleFactory, com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory
    public IconDisplayOption getDefaultDisplayOption() {
        IconDisplayOption iconDisplayOption = this.defaultOption;
        if (iconDisplayOption != null) {
            return iconDisplayOption;
        }
        k.Z("defaultOption");
        throw null;
    }

    @Override // com.honeyspace.ui.common.iconview.style.FoldMainIconStyleFactory, com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.ui.common.iconview.style.FoldMainIconStyleFactory, com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory
    public void setDisplayOptionList(HashMap<Point, IconDisplayOption> map, int i6) {
        k.m(map, "map");
        super.setDisplayOptionList(map, i6);
        IconDisplayOption iconDisplayOption = map.get(new Point(8, 5));
        k.j(iconDisplayOption);
        this.defaultOption = iconDisplayOption;
    }
}
