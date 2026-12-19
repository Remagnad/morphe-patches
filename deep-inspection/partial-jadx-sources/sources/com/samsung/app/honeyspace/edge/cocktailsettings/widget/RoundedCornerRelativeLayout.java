package com.samsung.app.honeyspace.edge.cocktailsettings.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.widget.RelativeLayout;
import com.sec.android.app.launcher.R;
import hi.a;
import i.b;

/* JADX INFO: loaded from: classes2.dex */
public class RoundedCornerRelativeLayout extends RelativeLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final b f7988e;

    public RoundedCornerRelativeLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f7988e = new b(context, false);
        setBackgroundResource(R.drawable.rounded_with_stroke_bg);
    }

    public static void a(Context context, View view) {
        if (view == null) {
            Log.i("Edge.RoundedCornerRelativeLayout", " setRoundedCornerNColor view is null");
            return;
        }
        if (!(view instanceof RoundedCornerRelativeLayout)) {
            a.Z0(view);
            a.Y0(view, context.getColor(R.color.sec_widget_round_and_bgcolor));
            return;
        }
        RoundedCornerRelativeLayout roundedCornerRelativeLayout = (RoundedCornerRelativeLayout) view;
        int color = context.getColor(R.color.sec_widget_round_and_bgcolor);
        b bVar = roundedCornerRelativeLayout.f7988e;
        bVar.d(15);
        bVar.c(15, color);
        a.Z0(roundedCornerRelativeLayout);
        a.Y0(roundedCornerRelativeLayout, context.getColor(R.color.sec_widget_round_and_bgcolor));
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        b bVar = this.f7988e;
        canvas.getClipBounds(bVar.f13994h);
        bVar.b(canvas);
    }

    public void setRoundedCorners(int i6) {
        this.f7988e.d(i6);
    }
}
