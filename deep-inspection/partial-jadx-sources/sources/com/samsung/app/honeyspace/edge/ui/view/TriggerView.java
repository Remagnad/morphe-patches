package com.samsung.app.honeyspace.edge.ui.view;

import android.content.Context;
import android.graphics.PorterDuff;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.sec.android.app.launcher.R;
import hk.t;

/* JADX INFO: loaded from: classes2.dex */
public class TriggerView extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ImageView f8103e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ImageView f8104h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f8105i;

    public TriggerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        LayoutInflater.from(getContext()).inflate(R.layout.trigger_layout, this);
        this.f8103e = (ImageView) findViewById(R.id.default_trigger);
        ImageView imageView = (ImageView) findViewById(R.id.default_trigger_stroke);
        this.f8104h = imageView;
        imageView.setColorFilter(getResources().getColor(R.color.trigger_stroke_color, null), PorterDuff.Mode.SRC_IN);
        this.f8105i = t.a(getContext());
    }

    public void setHandlerAlpha(int i6) {
        float f10 = (100 - i6) / 100.0f;
        if (i6 > 70) {
            this.f8104h.setAlpha(f10);
        } else {
            this.f8104h.setAlpha(1.0f);
        }
        this.f8103e.setAlpha(f10);
    }

    public void setHandlerColor(int i6) {
        this.f8105i = i6;
        this.f8103e.getDrawable().setColorFilter(i6, PorterDuff.Mode.SRC_IN);
    }
}
