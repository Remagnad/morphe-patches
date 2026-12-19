package androidx.picker.widget;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathDashPathEffect;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.RectF;
import android.graphics.SweepGradient;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.PathInterpolator;
import com.honeyspace.gesture.presentation.TaskListContainer;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
class SeslCircularSeekBarView extends View {

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public static final int f2347t0 = Paint.Cap.ROUND.ordinal();

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public static final int f2348u0 = Color.argb(ScoverState.TYPE_NFC_SMART_COVER, 133, 135, TaskListContainer.ACTION_MOVE_ALLOW_EASY_FLING);

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public static final int f2349v0 = Color.argb(ScoverState.TYPE_NFC_SMART_COVER, 133, 135, TaskListContainer.ACTION_MOVE_ALLOW_EASY_FLING);

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public static final int f2350w0 = Color.argb(ScoverState.TYPE_NFC_SMART_COVER, 133, 135, TaskListContainer.ACTION_MOVE_ALLOW_EASY_FLING);

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public static final int f2351x0 = Color.argb(ScoverState.TYPE_NFC_SMART_COVER, ScoverState.TYPE_NFC_SMART_COVER, 167, 0);

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public static final int f2352y0 = Color.argb(ScoverState.TYPE_NFC_SMART_COVER, ScoverState.TYPE_NFC_SMART_COVER, 167, 0);
    public float A;
    public float B;
    public final RectF C;
    public final RectF D;
    public final RectF E;
    public final RectF F;
    public int G;
    public int H;
    public int I;
    public int J;
    public int K;
    public int L;
    public int M;
    public int N;
    public int O;
    public Paint P;
    public Paint Q;
    public float R;
    public float S;
    public Path T;
    public Path U;
    public Path V;
    public Path W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public Path f2353a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public float f2354b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public float f2355c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public boolean f2356d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f2357e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f2358e0;
    public boolean f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public boolean f2359g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Paint f2360h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public boolean f2361h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Paint f2362i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public int f2363i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Paint f2364j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public float f2365j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Paint f2366k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public float f2367k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Paint f2368l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public float f2369l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Paint f2370m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public float f2371m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Paint f2372n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public Drawable f2373n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Paint f2374o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public Drawable f2375o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Paint f2376p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public v f2377p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Paint.Cap f2378q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public x f2379q0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public float f2380r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public w f2381r0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public float f2382s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public boolean f2383s0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public float f2384t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public float f2385u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public float f2386v;
    public float w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public float f2387x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public float f2388y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public float f2389z;

    public SeslCircularSeekBarView(Context context, AttributeSet attributeSet) {
        Drawable drawable;
        super(context, attributeSet);
        this.f2357e = getResources().getDisplayMetrics().density;
        this.C = new RectF();
        this.D = new RectF();
        this.E = new RectF();
        this.F = new RectF();
        this.f2358e0 = true;
        this.f0 = true;
        this.f2359g0 = false;
        this.f2383s0 = false;
        new PathInterpolator(0.22f, 0.25f, 0.0f, 1.0f);
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, s1.a.f21851g, 0, 0);
        if (typedArrayObtainStyledAttributes != null) {
            this.w = typedArrayObtainStyledAttributes.getDimension(23, 65.0f);
            this.f2387x = typedArrayObtainStyledAttributes.getDimension(13, 50.0f);
            typedArrayObtainStyledAttributes.getDimension(22, 15.0f);
            this.f2380r = typedArrayObtainStyledAttributes.getDimension(6, 15.0f);
            this.f2382s = getResources().getDimension(R.dimen.sesl_sleep_goal_wheel_width);
            this.f2384t = getResources().getDimension(R.dimen.sesl_dot_line_stroke_width);
            this.f2378q = Paint.Cap.values()[typedArrayObtainStyledAttributes.getInt(0, f2347t0)];
            this.I = typedArrayObtainStyledAttributes.getColor(17, f2349v0);
            this.H = typedArrayObtainStyledAttributes.getColor(10, f2348u0);
            this.K = typedArrayObtainStyledAttributes.getColor(11, f2350w0);
            this.G = typedArrayObtainStyledAttributes.getColor(25, f2351x0);
            this.J = typedArrayObtainStyledAttributes.getColor(26, f2352y0);
            this.L = typedArrayObtainStyledAttributes.getColor(1, -3355444);
            this.M = typedArrayObtainStyledAttributes.getColor(2, 0);
            this.N = typedArrayObtainStyledAttributes.getColor(4, -3355444);
            this.O = typedArrayObtainStyledAttributes.getColor(3, -7829368);
            this.f2354b0 = typedArrayObtainStyledAttributes.getInt(16, 100);
            this.f2355c0 = typedArrayObtainStyledAttributes.getInt(24, 40);
            this.f2356d0 = typedArrayObtainStyledAttributes.getBoolean(15, true);
            typedArrayObtainStyledAttributes.getBoolean(18, true);
            this.f2358e0 = typedArrayObtainStyledAttributes.getBoolean(14, true);
            this.f2361h0 = typedArrayObtainStyledAttributes.getBoolean(12, false);
            this.f2369l0 = 7.5f;
            this.f2371m0 = 225.0f;
            this.A = ((typedArrayObtainStyledAttributes.getFloat(27, 270.0f) % 360.0f) + 360.0f) % 360.0f;
            float f10 = ((typedArrayObtainStyledAttributes.getFloat(9, 270.0f) % 360.0f) + 360.0f) % 360.0f;
            this.B = f10;
            if (this.A % 360.0f == f10 % 360.0f) {
                this.B = f10 - 0.1f;
            }
            float f11 = ((typedArrayObtainStyledAttributes.getFloat(20, 0.0f) % 360.0f) + 360.0f) % 360.0f;
            this.f2388y = f11;
            if (f11 == 0.0f) {
                this.f2388y = 0.1f;
            }
            float f12 = ((typedArrayObtainStyledAttributes.getFloat(20, 0.0f) % 360.0f) + 360.0f) % 360.0f;
            this.f2389z = f12;
            if (f12 == 0.0f) {
                this.f2389z = 0.1f;
            }
            this.f2377p0 = new v(this);
            typedArrayObtainStyledAttributes.recycle();
        }
        this.f2375o0 = getResources().getDrawable(R.drawable.sesl_bedtime, null).mutate().getConstantState().newDrawable().mutate();
        this.f2373n0 = getResources().getDrawable(R.drawable.sesl_wakeup, null).mutate().getConstantState().newDrawable().mutate();
        PorterDuffColorFilter porterDuffColorFilter = new PorterDuffColorFilter(getContext().getResources().getColor(R.color.sesl_picker_thumb_icon_color), PorterDuff.Mode.SRC_ATOP);
        if (this.f2375o0 != null && (drawable = this.f2373n0) != null) {
            drawable.setColorFilter(porterDuffColorFilter);
            this.f2375o0.setColorFilter(porterDuffColorFilter);
        }
        c();
        this.T = new Path();
        this.U = new Path();
        this.V = new Path();
        this.W = new Path();
        this.f2353a0 = new Path();
        new Path();
        this.f2379q0 = new x();
        this.f2381r0 = new w();
    }

    public final void a(Canvas canvas) {
        RectF rectF;
        canvas.drawPath(this.f2353a0, this.f2374o);
        if (this.f2383s0) {
            canvas.drawPath(this.f2353a0, this.f2376p);
        }
        Drawable drawable = this.f2375o0;
        if (drawable == null || (rectF = this.D) == null) {
            return;
        }
        drawable.setBounds((int) rectF.left, (int) rectF.top, (int) rectF.right, (int) rectF.bottom);
        this.f2375o0.draw(canvas);
    }

    public final void b(Canvas canvas) {
        RectF rectF;
        canvas.drawPath(this.W, this.f2370m);
        if (this.f2383s0) {
            canvas.drawPath(this.W, this.f2372n);
        }
        Drawable drawable = this.f2373n0;
        if (drawable == null || (rectF = this.E) == null) {
            return;
        }
        drawable.setBounds((int) rectF.left, (int) rectF.top, (int) rectF.right, (int) rectF.bottom);
        this.f2373n0.draw(canvas);
    }

    public final void c() {
        Paint paint = new Paint();
        this.f2360h = paint;
        paint.setAntiAlias(true);
        this.f2360h.setDither(true);
        this.f2360h.setColor(this.L);
        this.f2360h.setStrokeWidth(this.f2380r);
        this.f2360h.setStyle(Paint.Style.STROKE);
        this.f2360h.setStrokeJoin(Paint.Join.ROUND);
        this.f2360h.setStrokeCap(this.f2378q);
        Paint paint2 = new Paint();
        this.f2362i = paint2;
        paint2.setAntiAlias(true);
        this.f2362i.setDither(true);
        this.f2362i.setColor(this.M);
        this.f2362i.setStyle(Paint.Style.FILL);
        Paint paint3 = new Paint();
        this.f2364j = paint3;
        paint3.setAntiAlias(true);
        this.f2364j.setDither(true);
        this.f2364j.setStrokeWidth(this.f2380r);
        this.f2364j.setStyle(Paint.Style.STROKE);
        this.f2364j.setStrokeJoin(Paint.Join.ROUND);
        this.f2364j.setStrokeCap(this.f2378q);
        Paint paint4 = new Paint();
        this.f2366k = paint4;
        paint4.setAntiAlias(true);
        this.f2366k.setDither(true);
        this.f2366k.setStrokeWidth(this.f2382s);
        this.f2366k.setStyle(Paint.Style.STROKE);
        this.f2366k.setStrokeJoin(Paint.Join.ROUND);
        this.f2366k.setStrokeCap(Paint.Cap.ROUND);
        this.f2366k.setColor(getResources().getColor(R.color.sesl_sleep_goal_wheel_color));
        Paint paint5 = new Paint();
        this.f2370m = paint5;
        paint5.setAntiAlias(true);
        this.f2370m.setDither(true);
        this.f2370m.setColor(this.G);
        this.f2370m.setStrokeWidth(this.w);
        this.f2370m.setStyle(Paint.Style.STROKE);
        this.f2370m.setStrokeJoin(Paint.Join.ROUND);
        this.f2370m.setStrokeCap(this.f2378q);
        Paint paint6 = new Paint();
        this.f2372n = paint6;
        paint6.set(this.f2370m);
        this.f2372n.setColor(this.J);
        this.f2372n.setStrokeWidth(this.w);
        Paint paint7 = new Paint();
        this.f2374o = paint7;
        paint7.set(this.f2370m);
        this.f2374o.setColor(this.H);
        Paint paint8 = new Paint();
        this.f2376p = paint8;
        paint8.set(this.f2372n);
        this.f2376p.setColor(this.K);
        this.f2376p.setStrokeWidth(this.w);
        Paint paint9 = new Paint(1);
        this.P = paint9;
        float f10 = this.f2357e * 1.0f;
        paint9.setStrokeWidth(f10);
        this.P.setColor(this.N);
        this.P.setStyle(Paint.Style.STROKE);
        Paint paint10 = new Paint(1);
        this.Q = paint10;
        paint10.setStrokeWidth(f10);
        this.Q.setColor(this.O);
        this.Q.setStyle(Paint.Style.STROKE);
        Path path = new Path();
        float f11 = this.f2384t / 2.0f;
        path.addCircle(f11, 0.0f, f11, Path.Direction.CW);
        Paint paint11 = new Paint();
        this.f2368l = paint11;
        paint11.setStyle(Paint.Style.STROKE);
        this.f2368l.setStrokeWidth(this.f2384t);
        this.f2368l.setColor(getResources().getColor(R.color.sesl_dotted_line_color));
        this.f2368l.setPathEffect(new PathDashPathEffect(path, getResources().getDimension(R.dimen.sesl_dot_line_gap_width) + this.f2384t, 0.0f, PathDashPathEffect.Style.ROTATE));
    }

    public final void d() {
        float f10 = (360.0f - (this.A - this.B)) % 360.0f;
        this.R = f10;
        if (f10 <= 0.0f) {
            this.R = 360.0f;
        }
        float f11 = this.f2369l0 - this.f2371m0;
        this.S = f11;
        if (f11 < 0.0f) {
            f11 += 360.0f;
        }
        this.S = f11;
        RectF rectF = this.C;
        float f12 = this.f2365j0;
        float f13 = this.f2367k0;
        rectF.set(-f12, -f13, f12, f13);
        RectF rectF2 = this.F;
        rectF2.left = rectF.centerX() - (this.f2385u - 5.0f);
        rectF2.top = rectF.centerY() - (this.f2385u - 5.0f);
        rectF2.right = (this.f2385u - 5.0f) + rectF.centerY();
        rectF2.bottom = (this.f2385u - 5.0f) + rectF.centerY();
        this.T.reset();
        this.T.addArc(rectF, this.A, this.R);
        float f14 = this.f2371m0;
        float f15 = this.f2388y;
        float f16 = f14 - (f15 / 2.0f);
        float f17 = this.S + f15;
        if (f17 >= 360.0f) {
            f17 = 359.9f;
        }
        this.U.reset();
        this.U.addArc(rectF, f16, f17);
        this.V.reset();
        if (this.f2355c0 > 6.5d) {
            this.V.addArc(rectF, f16, f17);
        }
        float f18 = this.f2369l0 - (this.f2388y / 2.0f);
        this.W.reset();
        this.W.addArc(rectF, f18, this.f2388y);
        float f19 = this.f2371m0 - (this.f2389z / 2.0f);
        this.f2353a0.reset();
        this.f2353a0.addArc(rectF, f19, this.f2389z);
        double d3 = ((double) (this.f2371m0 / 180.0f)) * 3.141592653589793d;
        RectF rectF3 = this.D;
        rectF3.left = ((float) ((Math.cos(d3) * ((double) this.f2386v)) + ((double) rectF.centerX()))) - (this.f2387x / 2.0f);
        float fSin = (float) ((Math.sin(d3) * ((double) this.f2386v)) + ((double) rectF.centerY()));
        float f20 = this.f2387x;
        float f21 = fSin - (f20 / 2.0f);
        rectF3.top = f21;
        rectF3.right = rectF3.left + f20;
        rectF3.bottom = f21 + f20;
        double d5 = ((double) (this.f2369l0 / 180.0f)) * 3.141592653589793d;
        RectF rectF4 = this.E;
        rectF4.left = ((float) ((Math.cos(d5) * ((double) this.f2386v)) + ((double) rectF.centerX()))) - (this.f2387x / 2.0f);
        float fSin2 = (float) ((Math.sin(d5) * ((double) this.f2386v)) + ((double) rectF.centerY()));
        float f22 = this.f2387x;
        float f23 = fSin2 - (f22 / 2.0f);
        rectF4.top = f23;
        rectF4.right = rectF4.left + f22;
        rectF4.bottom = f23 + f22;
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        requestLayout();
        invalidate();
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        RectF rectF;
        super.onDraw(canvas);
        canvas.translate(getWidth() / 2.0f, getHeight() / 2.0f);
        canvas.drawPath(this.T, this.f2362i);
        canvas.drawPath(this.T, this.f2360h);
        double d3 = 0.0d;
        while (true) {
            rectF = this.C;
            if (d3 > 360.0d) {
                break;
            }
            double d5 = ((((double) this.A) + d3) / 180.0d) * 3.141592653589793d;
            double dCenterX = rectF.centerX();
            float f10 = this.f2385u;
            float f11 = this.f2357e * 2.5f;
            float fCos = (float) (dCenterX + (Math.cos(d5) * ((double) (f10 - f11))));
            float fSin = (float) ((Math.sin(d5) * ((double) (this.f2385u - f11))) + ((double) rectF.centerY()));
            float fCos2 = (float) ((Math.cos(d5) * ((double) (this.f2385u + f11))) + ((double) rectF.centerX()));
            float fSin2 = (float) ((Math.sin(d5) * ((double) (f11 + this.f2385u))) + ((double) rectF.centerY()));
            double d10 = d3 % 90.0d;
            if (d10 != 0.0d && d10 != 2.5d && d10 != 3.0d && d10 != 87.0d && d10 != 87.5d && d3 != 175.0d && d3 != 185.0d) {
                if (d3 % 15.0d == 0.0d) {
                    canvas.drawLine(fCos, fSin, fCos2, fSin2, this.Q);
                } else {
                    canvas.drawLine(fCos, fSin, fCos2, fSin2, this.P);
                }
            }
            d3 += 2.5d;
        }
        w wVar = this.f2381r0;
        int[] iArr = wVar.f2785a;
        int i6 = this.H;
        iArr[0] = i6;
        iArr[1] = i6;
        iArr[2] = this.I;
        int i10 = this.G;
        iArr[3] = i10;
        iArr[4] = i10;
        float[] fArr = wVar.f2786b;
        fArr[0] = 0.0f;
        float f12 = this.f2355c0 / this.f2354b0;
        fArr[1] = 0.1f * f12;
        fArr[2] = 0.5f * f12;
        fArr[3] = 0.9f * f12;
        fArr[4] = f12;
        float fCenterX = rectF.centerX();
        float fCenterY = rectF.centerY();
        w wVar2 = this.f2381r0;
        SweepGradient sweepGradient = new SweepGradient(fCenterX, fCenterY, wVar2.f2785a, wVar2.f2786b);
        Matrix matrix = new Matrix();
        matrix.setRotate(this.f2371m0, rectF.centerX(), rectF.centerY());
        sweepGradient.setLocalMatrix(matrix);
        this.f2364j.setShader(sweepGradient);
        canvas.drawPath(this.U, this.f2364j);
        canvas.drawPath(this.V, this.f2368l);
        if (this.f2363i0 == 0) {
            b(canvas);
            a(canvas);
        } else {
            a(canvas);
            b(canvas);
        }
    }

    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        int defaultSize = View.getDefaultSize(getSuggestedMinimumHeight(), i10);
        int defaultSize2 = View.getDefaultSize(getSuggestedMinimumWidth(), i6);
        if (defaultSize == 0) {
            defaultSize = defaultSize2;
        }
        if (defaultSize2 == 0) {
            defaultSize2 = defaultSize;
        }
        if (this.f2356d0) {
            int iMin = Math.min(defaultSize2, defaultSize);
            setMeasuredDimension(iMin, iMin);
        } else {
            setMeasuredDimension(defaultSize2, defaultSize);
        }
        this.w = getResources().getDimension(R.dimen.sesl_sleep_time_pointer_size);
        float dimension = (this.w / 2.0f) + getResources().getDimension(R.dimen.sesl_sleep_time_icon_touch_width);
        float f10 = getResources().getConfiguration().screenWidthDp * getResources().getDisplayMetrics().density;
        float f11 = getResources().getConfiguration().screenHeightDp;
        float dimension2 = getResources().getDimension(R.dimen.sesl_sleep_visual_edit_outer_circle_size);
        if (f11 < 420.0f) {
            dimension2 = (int) getResources().getDimension(R.dimen.sesl_sleep_visual_edit_outer_circle_min_size);
        }
        float f12 = (f10 / 2.0f) - dimension;
        this.f2365j0 = f12;
        float f13 = (dimension2 / 2.0f) - dimension;
        this.f2367k0 = f13;
        if (this.f2356d0) {
            float fMin = Math.min(f13, f12);
            this.f2367k0 = fMin;
            this.f2365j0 = fMin;
        }
        TypedValue typedValue = new TypedValue();
        getResources().getValue(R.dimen.sesl_time_picker_inner_circle_container_ratio, typedValue, true);
        float f14 = this.f2367k0;
        this.f2386v = f14;
        this.f2385u = typedValue.getFloat() * f14;
        d();
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        Bundle bundle = (Bundle) parcelable;
        super.onRestoreInstanceState(bundle.getParcelable("PARENT"));
        this.f2354b0 = bundle.getFloat("MAX");
        this.f2355c0 = bundle.getFloat("PROGRESS");
        this.S = bundle.getFloat("mProgressDegrees");
        this.f2369l0 = bundle.getFloat("mSecondPointerPosition");
        this.f2371m0 = bundle.getFloat("mFirstPointerPosition");
        this.f2388y = bundle.getFloat("mSecondPointerAngle");
        this.f2358e0 = bundle.getBoolean("mLockEnabled");
        this.f0 = bundle.getBoolean("mLockAtStart");
        this.f2359g0 = bundle.getBoolean("mLockAtEnd");
        this.f2378q = Paint.Cap.values()[bundle.getInt("mCircleStyle")];
        this.f2363i0 = bundle.getInt("mLastPointerTouched");
        this.f2361h0 = bundle.getBoolean("mHideProgressWhenEmpty");
        c();
        d();
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        Parcelable parcelableOnSaveInstanceState = super.onSaveInstanceState();
        Bundle bundle = new Bundle();
        bundle.putParcelable("PARENT", parcelableOnSaveInstanceState);
        bundle.putFloat("MAX", this.f2354b0);
        bundle.putFloat("PROGRESS", this.f2355c0);
        bundle.putFloat("mProgressDegrees", this.S);
        bundle.putFloat("mSecondPointerPosition", this.f2369l0);
        bundle.putFloat("mFirstPointerPosition", this.f2371m0);
        bundle.putFloat("mSecondPointerAngle", this.f2388y);
        bundle.putBoolean("mLockEnabled", this.f2358e0);
        bundle.putBoolean("mLockAtStart", this.f0);
        bundle.putBoolean("mLockAtEnd", this.f2359g0);
        bundle.putInt("mCircleStyle", this.f2378q.ordinal());
        bundle.putInt("mLastPointerTouched", this.f2363i0);
        bundle.putBoolean("mHideProgressWhenEmpty", this.f2361h0);
        return bundle;
    }

    @Override // android.view.View
    public final void onSizeChanged(int i6, int i10, int i11, int i12) {
        super.onSizeChanged(i6, i10, i11, i12);
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (!isEnabled()) {
            return false;
        }
        this.f2377p0.getClass();
        this.f2379q0.f2791a = motionEvent.getX() - (getWidth() / 2.0f);
        this.f2379q0.f2792b = motionEvent.getY() - (getHeight() / 2.0f);
        x xVar = this.f2379q0;
        RectF rectF = this.C;
        float fCenterX = rectF.centerX();
        x xVar2 = this.f2379q0;
        xVar.f2793c = fCenterX - xVar2.f2791a;
        float fCenterY = rectF.centerY();
        x xVar3 = this.f2379q0;
        xVar2.f2794d = fCenterY - xVar3.f2792b;
        xVar3.f2795e = (float) Math.sqrt(Math.pow(this.f2379q0.f2794d, 2.0d) + Math.pow(xVar3.f2793c, 2.0d));
        x xVar4 = this.f2379q0;
        float f10 = this.f2357e * 48.0f;
        xVar4.getClass();
        float f11 = this.f2380r;
        xVar4.f2796f = f11 < f10 ? f10 / 2.0f : f11 / 2.0f;
        float fMax = Math.max(this.f2367k0, this.f2365j0);
        x xVar5 = this.f2379q0;
        xVar4.f2797g = fMax + xVar5.f2796f;
        float fMin = Math.min(this.f2367k0, this.f2365j0);
        x xVar6 = this.f2379q0;
        xVar5.f2798h = fMin - xVar6.f2796f;
        xVar6.f2799i = (float) (((Math.atan2(xVar6.f2792b, xVar6.f2791a) / 3.141592653589793d) * 180.0d) % 360.0d);
        x xVar7 = this.f2379q0;
        float f12 = xVar7.f2799i;
        if (f12 < 0.0f) {
            f12 += 360.0f;
        }
        xVar7.f2799i = f12;
        int action = motionEvent.getAction();
        if (action != 0) {
            if (action != 1) {
                if (action != 2) {
                    if (action != 3) {
                        return true;
                    }
                    Log.d("CircularSeekBar", "MotionEvent.ACTION_CANCEL");
                    return false;
                }
                float f13 = this.f2379q0.f2797g;
            }
            return false;
        }
        x xVar8 = this.f2379q0;
        float f14 = xVar8.f2799i;
        float f15 = xVar8.f2795e;
        float f16 = xVar8.f2798h;
        float f17 = xVar8.f2797g;
        float fMax2 = Math.max((float) (((double) (this.w * 180.0f)) / (((double) Math.max(this.f2367k0, this.f2365j0)) * 3.141592653589793d)), this.f2388y / 2.0f);
        float f18 = f14 - this.f2369l0;
        if (f18 < 0.0f) {
            f18 += 360.0f;
        }
        float f19 = 360.0f - f18;
        float f20 = this.f2371m0;
        float f21 = f14 - f20;
        if (f21 < 0.0f) {
            f21 += 360.0f;
        }
        float f22 = 360.0f - f21;
        boolean z2 = f15 >= f16 && f15 <= f17;
        boolean z3 = f18 <= fMax2 || f19 <= fMax2;
        boolean z9 = f21 <= fMax2 || f22 <= fMax2;
        float fQ = k9.a.q(f20);
        float fQ2 = k9.a.q(this.f2369l0);
        float fQ3 = k9.a.q(f14);
        return (z2 && z3 && z9) || (z2 && z3) || ((z2 && z9) || (z2 && ((fQ > fQ2 ? 1 : (fQ == fQ2 ? 0 : -1)) >= 0 ? !((fQ > fQ2 ? 1 : (fQ == fQ2 ? 0 : -1)) <= 0 || (((fQ3 > fQ ? 1 : (fQ3 == fQ ? 0 : -1)) <= 0 || (fQ3 > 1440.0f ? 1 : (fQ3 == 1440.0f ? 0 : -1)) > 0) && ((fQ3 > fQ2 ? 1 : (fQ3 == fQ2 ? 0 : -1)) >= 0 || (fQ3 > 0.0f ? 1 : (fQ3 == 0.0f ? 0 : -1)) <= 0))) : !((fQ3 > fQ ? 1 : (fQ3 == fQ ? 0 : -1)) <= 0 || (fQ3 > fQ2 ? 1 : (fQ3 == fQ2 ? 0 : -1)) >= 0))));
    }
}
