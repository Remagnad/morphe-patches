package com.android.systemui.surfaceeffects.ripple;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.View;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class MultiRippleView extends View {
    public static final Companion Companion = new Companion(null);
    private static final String TAG = "MultiRippleView";
    private final Paint ripplePaint;
    private final ArrayList<RippleAnimation> ripples;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public MultiRippleView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.ripples = new ArrayList<>();
        this.ripplePaint = new Paint();
    }

    public static /* synthetic */ void getRipples$annotations() {
    }

    public final ArrayList<RippleAnimation> getRipples() {
        return this.ripples;
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        boolean z2;
        k.m(canvas, "canvas");
        if (canvas.isHardwareAccelerated()) {
            Iterator<T> it = this.ripples.iterator();
            loop0: while (true) {
                z2 = false;
                while (true) {
                    if (!it.hasNext()) {
                        break loop0;
                    }
                    RippleAnimation rippleAnimation = (RippleAnimation) it.next();
                    this.ripplePaint.setShader(rippleAnimation.getRippleShader());
                    canvas.drawPaint(this.ripplePaint);
                    if (z2 || rippleAnimation.isPlaying()) {
                        z2 = true;
                    }
                }
            }
            if (z2) {
                invalidate();
            }
        }
    }
}
