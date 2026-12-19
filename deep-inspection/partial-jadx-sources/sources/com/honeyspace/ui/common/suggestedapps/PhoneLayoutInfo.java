package com.honeyspace.ui.common.suggestedapps;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.iconview.style.FlipIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.PhoneIconStyleFactory;
import gi.k;
import kotlin.jvm.internal.f;
import mm.d;

/* JADX INFO: loaded from: classes2.dex */
public final class PhoneLayoutInfo extends LayoutInfo {
    private int containerHeight;
    private final Point defaultGrid;
    private IconStyle iconStyleInfo;
    private final d phoneIconPadding$delegate;
    public static final Companion Companion = new Companion(null);
    private static final Point DEFAULT_PHONE_WORKSPACE_GRID = new Point(4, 5);
    private static final Point DEFAULT_EASYMODE_PHONE_WORKSPACE_GRID = new Point(3, 4);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final Point getDEFAULT_EASYMODE_PHONE_WORKSPACE_GRID() {
            return PhoneLayoutInfo.DEFAULT_EASYMODE_PHONE_WORKSPACE_GRID;
        }

        public final Point getDEFAULT_PHONE_WORKSPACE_GRID() {
            return PhoneLayoutInfo.DEFAULT_PHONE_WORKSPACE_GRID;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PhoneLayoutInfo(Context context, WindowBounds windowBounds, boolean z2) {
        IconStyle iconStyle;
        super(context, windowBounds);
        k.m(context, "context");
        k.m(windowBounds, "windowBounds");
        this.phoneIconPadding$delegate = k.G(new PhoneLayoutInfo$phoneIconPadding$2(this));
        Point point = z2 ? DEFAULT_EASYMODE_PHONE_WORKSPACE_GRID : DEFAULT_PHONE_WORKSPACE_GRID;
        this.defaultGrid = point;
        if (ModelFeature.Companion.isFlipModel()) {
            iconStyle = new FlipIconStyleFactory(context).getIconStyle(point, 0);
        } else {
            iconStyle = new PhoneIconStyleFactory(context).getIconStyle(point, 0);
            iconStyle.setIconPadding(getPhoneIconPadding());
        }
        this.iconStyleInfo = iconStyle;
        this.containerHeight = getValue(R.fraction.container_height, getAvailableHeight());
    }

    private final Point getPhoneIconPadding() {
        return (Point) this.phoneIconPadding$delegate.getValue();
    }

    @Override // com.honeyspace.ui.common.suggestedapps.LayoutInfo
    public int getContainerHeight() {
        return this.containerHeight;
    }

    @Override // com.honeyspace.ui.common.suggestedapps.LayoutInfo
    public IconStyle getIconStyleInfo() {
        return this.iconStyleInfo;
    }

    @Override // com.honeyspace.ui.common.suggestedapps.LayoutInfo
    public void setContainerHeight(int i6) {
        this.containerHeight = i6;
    }

    @Override // com.honeyspace.ui.common.suggestedapps.LayoutInfo
    public void setIconStyleInfo(IconStyle iconStyle) {
        k.m(iconStyle, "<set-?>");
        this.iconStyleInfo = iconStyle;
    }
}
