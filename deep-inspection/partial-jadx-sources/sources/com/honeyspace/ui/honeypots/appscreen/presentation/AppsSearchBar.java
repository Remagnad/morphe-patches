package com.honeyspace.ui.honeypots.appscreen.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.LinearLayout;
import com.honeyspace.common.log.LogTag;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class AppsSearchBar extends LinearLayout implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6709e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppsSearchBar(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6709e = "AppsSearchBar";
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6709e;
    }
}
