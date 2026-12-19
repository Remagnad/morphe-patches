package com.honeyspace.transition.data;

import com.honeyspace.common.constants.ParserConstants;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class WidgetConfigInfoHolder {
    private String packageName;
    private int viewId;

    public WidgetConfigInfoHolder(int i6, String str) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        this.viewId = i6;
        this.packageName = str;
    }

    public static /* synthetic */ WidgetConfigInfoHolder copy$default(WidgetConfigInfoHolder widgetConfigInfoHolder, int i6, String str, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = widgetConfigInfoHolder.viewId;
        }
        if ((i10 & 2) != 0) {
            str = widgetConfigInfoHolder.packageName;
        }
        return widgetConfigInfoHolder.copy(i6, str);
    }

    public final void clear() {
        this.viewId = -1;
        this.packageName = "";
    }

    public final int component1() {
        return this.viewId;
    }

    public final String component2() {
        return this.packageName;
    }

    public final WidgetConfigInfoHolder copy(int i6, String str) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        return new WidgetConfigInfoHolder(i6, str);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof WidgetConfigInfoHolder)) {
            return false;
        }
        WidgetConfigInfoHolder widgetConfigInfoHolder = (WidgetConfigInfoHolder) obj;
        return this.viewId == widgetConfigInfoHolder.viewId && k.d(this.packageName, widgetConfigInfoHolder.packageName);
    }

    public final String getPackageName() {
        return this.packageName;
    }

    public final int getViewId() {
        return this.viewId;
    }

    public int hashCode() {
        return this.packageName.hashCode() + (Integer.hashCode(this.viewId) * 31);
    }

    public final void setPackageName(String str) {
        k.m(str, "<set-?>");
        this.packageName = str;
    }

    public final void setViewId(int i6) {
        this.viewId = i6;
    }

    public String toString() {
        return "WidgetConfigInfoHolder(viewId=" + this.viewId + ", packageName=" + this.packageName + ")";
    }
}
