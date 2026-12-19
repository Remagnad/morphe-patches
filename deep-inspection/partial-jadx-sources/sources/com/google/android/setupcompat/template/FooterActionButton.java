package com.google.android.setupcompat.template;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.widget.Button;
import i7.b;

/* JADX INFO: loaded from: classes.dex */
public class FooterActionButton extends Button {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b f5458e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f5459h;

    public FooterActionButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5459h = false;
    }

    @Override // android.widget.TextView, android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            b bVar = this.f5458e;
        }
        return super.onTouchEvent(motionEvent);
    }

    public void setFooterButton(b bVar) {
        this.f5458e = bVar;
    }

    public void setPrimaryButtonStyle(boolean z2) {
        this.f5459h = z2;
    }
}
