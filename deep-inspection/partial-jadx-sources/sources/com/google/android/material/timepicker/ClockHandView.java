package com.google.android.material.timepicker;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.Pair;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityManager;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.WeakHashMap;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
class ClockHandView extends View {

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final /* synthetic */ int f5343x = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ValueAnimator f5344e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f5345h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f5346i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f5347j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f5348k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f5349l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList f5350m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f5351n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final float f5352o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final Paint f5353p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final RectF f5354q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f5355r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public float f5356s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f5357t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public f f5358u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public double f5359v;
    public int w;

    public ClockHandView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.materialClockStyle);
        this.f5350m = new ArrayList();
        Paint paint = new Paint();
        this.f5353p = paint;
        this.f5354q = new RectF();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d6.a.f8342h, R.attr.materialClockStyle, 2132018693);
        this.w = typedArrayObtainStyledAttributes.getDimensionPixelSize(1, 0);
        this.f5351n = typedArrayObtainStyledAttributes.getDimensionPixelSize(2, 0);
        Resources resources = getResources();
        this.f5355r = resources.getDimensionPixelSize(R.dimen.material_clock_hand_stroke_width);
        this.f5352o = resources.getDimensionPixelSize(R.dimen.material_clock_hand_center_dot_radius);
        int color = typedArrayObtainStyledAttributes.getColor(0, 0);
        paint.setAntiAlias(true);
        paint.setColor(color);
        b(0.0f, false);
        this.f5349l = ViewConfiguration.get(context).getScaledTouchSlop();
        WeakHashMap weakHashMap = y0.f25901a;
        k0.s(this, 2);
        typedArrayObtainStyledAttributes.recycle();
    }

    public final int a(float f10, float f11) {
        int degrees = ((int) Math.toDegrees(Math.atan2(f11 - (getHeight() / 2), f10 - (getWidth() / 2)))) + 90;
        return degrees < 0 ? degrees + 360 : degrees;
    }

    public final void b(float f10, boolean z2) {
        ValueAnimator valueAnimator = this.f5344e;
        if (valueAnimator != null) {
            valueAnimator.cancel();
        }
        if (!z2) {
            c(f10, false);
            return;
        }
        float f11 = this.f5356s;
        if (Math.abs(f11 - f10) > 180.0f) {
            if (f11 > 180.0f && f10 < 180.0f) {
                f10 += 360.0f;
            }
            if (f11 < 180.0f && f10 > 180.0f) {
                f11 += 360.0f;
            }
        }
        Pair pair = new Pair(Float.valueOf(f11), Float.valueOf(f10));
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(((Float) pair.first).floatValue(), ((Float) pair.second).floatValue());
        this.f5344e = valueAnimatorOfFloat;
        valueAnimatorOfFloat.setDuration(200L);
        this.f5344e.addUpdateListener(new d(this));
        this.f5344e.addListener(new e());
        this.f5344e.start();
    }

    public final void c(float f10, boolean z2) {
        float f11 = f10 % 360.0f;
        this.f5356s = f11;
        this.f5359v = Math.toRadians(f11 - 90.0f);
        int height = getHeight() / 2;
        float fCos = (this.w * ((float) Math.cos(this.f5359v))) + (getWidth() / 2);
        float fSin = (this.w * ((float) Math.sin(this.f5359v))) + height;
        float f12 = this.f5351n;
        this.f5354q.set(fCos - f12, fSin - f12, fCos + f12, fSin + f12);
        Iterator it = this.f5350m.iterator();
        while (it.hasNext()) {
            ((g) it.next()).a(f11, z2);
        }
        invalidate();
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int height = getHeight() / 2;
        int width = getWidth() / 2;
        float f10 = width;
        float fCos = (this.w * ((float) Math.cos(this.f5359v))) + f10;
        float f11 = height;
        float fSin = (this.w * ((float) Math.sin(this.f5359v))) + f11;
        Paint paint = this.f5353p;
        paint.setStrokeWidth(0.0f);
        int i6 = this.f5351n;
        canvas.drawCircle(fCos, fSin, i6, paint);
        double dSin = Math.sin(this.f5359v);
        double dCos = Math.cos(this.f5359v);
        double d3 = this.w - i6;
        paint.setStrokeWidth(this.f5355r);
        canvas.drawLine(f10, f11, width + ((int) (dCos * d3)), height + ((int) (d3 * dSin)), paint);
        canvas.drawCircle(f10, f11, this.f5352o, paint);
    }

    @Override // android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        b(this.f5356s, false);
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z2;
        boolean z3;
        boolean z9;
        boolean z10;
        f fVar;
        int actionMasked = motionEvent.getActionMasked();
        float x2 = motionEvent.getX();
        float y2 = motionEvent.getY();
        if (actionMasked == 0) {
            this.f5346i = x2;
            this.f5347j = y2;
            this.f5348k = true;
            this.f5357t = false;
            z2 = true;
            z3 = false;
            z9 = false;
        } else if (actionMasked == 1 || actionMasked == 2) {
            int i6 = (int) (x2 - this.f5346i);
            int i10 = (int) (y2 - this.f5347j);
            this.f5348k = (i10 * i10) + (i6 * i6) > this.f5349l;
            z9 = this.f5357t;
            z3 = actionMasked == 1;
            z2 = false;
        } else {
            z3 = false;
            z9 = false;
            z2 = false;
        }
        boolean z11 = this.f5357t;
        float fA = a(x2, y2);
        boolean z12 = this.f5356s != fA;
        if (z2 && z12) {
            z10 = true;
        } else if (z12 || z9) {
            b(fA, z3 && this.f5345h);
            z10 = true;
        } else {
            z10 = false;
        }
        boolean z13 = z10 | z11;
        this.f5357t = z13;
        if (z13 && z3 && (fVar = this.f5358u) != null) {
            float fA2 = a(x2, y2);
            boolean z14 = this.f5348k;
            n nVar = (n) fVar;
            nVar.f5415k = true;
            l lVar = nVar.f5412h;
            int i11 = lVar.f5403k;
            int i12 = lVar.f5402j;
            int i13 = lVar.f5404l;
            TimePickerView timePickerView = nVar.f5411e;
            if (i13 == 10) {
                timePickerView.f5382i.b(nVar.f5414j, false);
                Context context = timePickerView.getContext();
                Object obj = n0.g.f17990a;
                AccessibilityManager accessibilityManager = (AccessibilityManager) o0.c.b(context, AccessibilityManager.class);
                if (!(accessibilityManager != null && accessibilityManager.isTouchExplorationEnabled())) {
                    nVar.e(12, true);
                }
            } else {
                int iRound = Math.round(fA2);
                if (!z14) {
                    int i14 = (((iRound + 15) / 30) * 5) % 60;
                    lVar.f5403k = i14;
                    nVar.f5413i = i14 * 6;
                }
                timePickerView.f5382i.b(nVar.f5413i, z14);
            }
            nVar.f5415k = false;
            nVar.f();
            if (lVar.f5403k != i11 || lVar.f5402j != i12) {
                timePickerView.performHapticFeedback(4);
            }
        }
        return true;
    }
}
