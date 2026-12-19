package com.honeyspace.ui.honeypots.homescreen.pageedit;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HomeScreen;
import gi.k;
import wb.c;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetButton extends c {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f6902j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public WidgetButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6902j = SALogging.Constants.Event.EDIT_ENTER_WIDGETS;
    }

    @Override // wb.c
    public String getClickEventId() {
        return this.f6902j;
    }

    @Override // wb.c
    public final void onClick(View view) {
        k.m(view, "v");
        um.c cVar = getManager().f25002c;
        if (cVar != null) {
            cVar.invoke(HomeScreen.WidgetList.INSTANCE);
        } else {
            k.Z("showWidgetList");
            throw null;
        }
    }
}
