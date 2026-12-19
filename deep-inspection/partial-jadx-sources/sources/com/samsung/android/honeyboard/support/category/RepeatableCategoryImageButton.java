package com.samsung.android.honeyboard.support.category;

import android.content.Context;
import android.os.Handler;
import android.util.AttributeSet;
import com.google.api.client.http.HttpStatusCodes;
import fe.g;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class RepeatableCategoryImageButton extends CategoryImageButton {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g f7648e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RepeatableCategoryImageButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0, 0);
        k.n(context, "context");
        this.f7648e = new g(this);
    }

    public static final void a(RepeatableCategoryImageButton repeatableCategoryImageButton, boolean z2) {
        g gVar = repeatableCategoryImageButton.f7648e;
        if (z2) {
            gVar.k();
            ((Handler) gVar.f11185h).postDelayed((Runnable) gVar.f11186i, HttpStatusCodes.STATUS_CODE_BAD_REQUEST);
            return;
        }
        gVar.k();
        Handler handler = (Handler) gVar.f11185h;
        Runnable runnable = (Runnable) gVar.f11186i;
        ((RepeatableCategoryImageButton) gVar.f11187j).getClass();
        handler.postDelayed(runnable, 20);
    }
}
