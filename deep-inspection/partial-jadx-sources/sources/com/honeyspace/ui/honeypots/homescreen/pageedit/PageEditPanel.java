package com.honeyspace.ui.honeypots.homescreen.pageedit;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.LinearLayout;
import com.honeyspace.common.log.LogTag;
import gi.k;
import mm.j;
import r9.b;
import wb.d;

/* JADX INFO: loaded from: classes2.dex */
public final class PageEditPanel extends LinearLayout implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6892e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j f6893h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PageEditPanel(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6892e = "PageEditPanel";
        this.f6893h = k.G(new b(23, this));
    }

    public final d getManager() {
        return (d) this.f6893h.getValue();
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6892e;
    }
}
