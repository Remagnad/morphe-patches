package androidx.picker3.widget;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import java.lang.reflect.Array;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
class SeslColorSwatchView extends View {
    public int A;
    public final int[][] B;
    public final int[][] C;
    public float[] D;
    public final StringBuilder[][] E;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f2866e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public i f2867h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public GradientDrawable f2868i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Rect f2869j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Rect f2870k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Resources f2871l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final float f2872m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final float f2873n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Point f2874o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f2875p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f2876q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f2877r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f2878s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f2879t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final Paint f2880u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final Paint f2881v;
    public Paint w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final RectF f2882x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final RectF f2883y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public m f2884z;

    public SeslColorSwatchView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0, 0);
        this.f2866e = 0;
        this.f2875p = -1;
        this.f2878s = false;
        this.f2879t = true;
        this.B = new int[][]{new int[]{-1, -3355444, -5000269, -6710887, -8224126, -10066330, -11711155, -13421773, -15066598, TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR}, new int[]{-22360, -38037, -49859, -60396, -65536, -393216, -2424832, -5767168, -10747904, -13434880}, new int[]{-11096, -19093, -25544, -30705, -32768, -361216, -2396672, -5745664, -10736128, -13428224}, new int[]{-88, -154, -200, -256, -328704, -329216, -2368768, -6053120, -10724352, -13421824}, new int[]{-5701720, -10027162, -13041864, -16056566, -16711936, -16713216, -16721152, -16735488, -16753664, -16764160}, new int[]{-5701685, -10027101, -13041784, -15728785, -16711834, -16714398, -16721064, -16735423, -16753627, -16764140}, new int[]{-5701633, -10027009, -12713985, -16056321, -16711681, -16714251, -16720933, -16735325, -16753572, -16764109}, new int[]{-5712641, -9718273, -13067009, -15430913, -16744193, -16744966, -16748837, -16755544, -16764575, -16770509}, new int[]{-5723905, -9737217, -13092609, -16119041, -16776961, -16776966, -16776997, -16777048, -16777119, -16777165}, new int[]{-3430145, -5870593, -7849729, -9498625, -10092289, -10223366, -11009829, -12386136, -14352292, -15466445}, new int[]{-22273, -39169, -50945, -61441, -65281, -392966, -2424613, -5767000, -10420127, -13434829}};
        this.C = new int[][]{new int[]{100, 80, 70, 60, 51, 40, 30, 20, 10, 0}, new int[]{83, 71, 62, 54, 50, 49, 43, 33, 18, 10}, new int[]{83, 71, 61, 53, 50, 49, 43, 33, 18, 10}, new int[]{83, 70, 61, 50, 51, 49, 43, 32, 18, 10}, new int[]{83, 70, 61, 52, 50, 49, 43, 32, 18, 10}, new int[]{83, 70, 61, 53, 50, 48, 43, 32, 18, 10}, new int[]{83, 70, 62, 52, 50, 48, 43, 32, 18, 10}, new int[]{83, 71, 61, 54, 50, 49, 43, 33, 19, 10}, new int[]{83, 71, 61, 52, 50, 49, 43, 33, 19, 10}, new int[]{83, 71, 61, 53, 50, 49, 43, 33, 18, 10}, new int[]{83, 70, 61, 53, 50, 49, 43, 33, 19, 10}};
        this.E = (StringBuilder[][]) Array.newInstance((Class<?>) StringBuilder.class, 11, 10);
        Resources resources = context.getResources();
        this.f2871l = resources;
        this.f2868i = (GradientDrawable) resources.getDrawable(R.drawable.sesl_color_swatch_view_cursor);
        this.f2869j = new Rect();
        this.f2870k = new Rect();
        Paint paint = new Paint();
        this.w = paint;
        paint.setStyle(Paint.Style.FILL);
        this.w.setColor(resources.getColor(R.color.sesl_color_picker_shadow));
        this.w.setMaskFilter(new BlurMaskFilter(10.0f, BlurMaskFilter.Blur.NORMAL));
        m mVar = new m(this, this);
        this.f2884z = mVar;
        y0.j(this, mVar);
        setImportantForAccessibility(1);
        this.f2872m = resources.getDimension(R.dimen.sesl_color_picker_oneui_3_color_swatch_view_height) / 10.0f;
        this.f2873n = resources.getDimension(R.dimen.sesl_color_picker_oneui_3_color_swatch_view_width) / 11.0f;
        int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.sesl_swatch_rect_starting);
        this.f2876q = dimensionPixelSize;
        int dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.sesl_swatch_rect_top);
        this.f2877r = dimensionPixelSize2;
        this.f2882x = new RectF(dimensionPixelSize + 4.5f, dimensionPixelSize2 + 4.5f, resources.getDimensionPixelSize(R.dimen.sesl_color_picker_oneui_3_color_swatch_view_width) + dimensionPixelSize + 4.5f, resources.getDimensionPixelSize(R.dimen.sesl_color_picker_oneui_3_color_swatch_view_height) + dimensionPixelSize2 + 4.5f);
        this.f2883y = new RectF(0.0f, 0.0f, resources.getDimensionPixelSize(R.dimen.sesl_color_picker_oneui_3_color_swatch_view_width_background), resources.getDimensionPixelSize(R.dimen.sesl_color_picker_oneui_3_color_swatch_view_height_background));
        this.f2874o = new Point(-1, -1);
        this.f2866e = (int) (4 * Resources.getSystem().getDisplayMetrics().density);
        Paint paint2 = new Paint();
        this.f2880u = paint2;
        paint2.setStyle(Paint.Style.STROKE);
        paint2.setColor(resources.getColor(R.color.sesl_color_picker_stroke_color_swatchview));
        paint2.setStrokeWidth(0.25f);
        Paint paint3 = new Paint();
        this.f2881v = paint3;
        paint3.setStyle(Paint.Style.FILL);
        paint3.setColor(resources.getColor(R.color.sesl_color_picker_transparent));
    }

    public final StringBuilder a(int i6) {
        Point pointB = b(i6);
        if (!this.f2878s) {
            return null;
        }
        int i10 = pointB.x;
        StringBuilder[] sbArr = this.E[i10];
        int i11 = pointB.y;
        StringBuilder sb2 = sbArr[i11];
        if (sb2 != null) {
            return sb2;
        }
        m mVar = this.f2884z;
        int i12 = (i11 * 11) + i10;
        int i13 = m.f2921l;
        return mVar.d(i12);
    }

    public final Point b(int i6) {
        int iArgb = Color.argb(ScoverState.TYPE_NFC_SMART_COVER, (i6 >> 16) & ScoverState.TYPE_NFC_SMART_COVER, (i6 >> 8) & ScoverState.TYPE_NFC_SMART_COVER, i6 & ScoverState.TYPE_NFC_SMART_COVER);
        Point point = new Point(-1, -1);
        this.f2878s = false;
        for (int i10 = 0; i10 < 11; i10++) {
            for (int i11 = 0; i11 < 10; i11++) {
                if (this.B[i10][i11] == iArgb) {
                    point.set(i10, i11);
                    this.f2878s = true;
                }
            }
        }
        this.f2879t = true;
        if (!this.f2878s && !this.f2874o.equals(-1, -1)) {
            this.f2879t = false;
            invalidate();
        }
        return point;
    }

    public final void c(Rect rect) {
        Point point = this.f2874o;
        int i6 = point.x;
        float f10 = this.f2873n;
        int i10 = this.f2876q;
        int i11 = point.y;
        float f11 = this.f2872m;
        int i12 = this.f2877r;
        rect.set((int) (((((double) i6) - 0.05d) * ((double) f10)) + 4.5d + ((double) i10)), (int) (((((double) i11) - 0.05d) * ((double) f11)) + 4.5d + ((double) i12)), (int) (((((double) (i6 + 1)) + 0.05d) * ((double) f10)) + 4.5d + ((double) i10)), (int) (((((double) (i11 + 1)) + 0.05d) * ((double) f11)) + 4.5d + ((double) i12)));
    }

    public final void d(Rect rect) {
        Point point = this.f2874o;
        int i6 = point.x;
        float f10 = this.f2873n;
        int i10 = this.f2876q;
        int i11 = point.y;
        float f11 = this.f2872m;
        int i12 = this.f2877r;
        rect.set((int) ((i6 * f10) + 4.5f + i10), (int) ((i11 * f11) + 4.5f + i12), (int) (((((double) (i6 + 1)) + 0.05d) * ((double) f10)) + 4.5d + ((double) i10)), (int) (((((double) (i11 + 1)) + 0.1d) * ((double) f11)) + 4.5d + ((double) i12)));
    }

    @Override // android.view.View
    public final boolean dispatchHoverEvent(MotionEvent motionEvent) {
        return this.f2884z.dispatchHoverEvent(motionEvent) || super.dispatchHoverEvent(motionEvent);
    }

    /* JADX WARN: Code duplicated, block: B:25:0x01c8  */
    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        Paint paint = new Paint();
        RectF rectF = this.f2883y;
        int i6 = this.f2866e;
        canvas.drawRoundRect(rectF, i6, i6, this.f2881v);
        int i10 = 0;
        while (true) {
            int i11 = 8;
            if (i10 >= 11) {
                break;
            }
            int i12 = 0;
            while (i12 < 10) {
                paint.setColor(this.B[i10][i12]);
                float f10 = this.f2872m;
                int i13 = this.f2877r;
                float f11 = this.f2873n;
                int i14 = this.f2876q;
                if (i10 == 0 && i12 == 0) {
                    float[] fArr = new float[i11];
                    fArr[0] = i6;
                    fArr[1] = i6;
                    fArr[2] = 0.0f;
                    fArr[3] = 0.0f;
                    fArr[4] = 0.0f;
                    fArr[5] = 0.0f;
                    fArr[6] = 0.0f;
                    fArr[7] = 0.0f;
                    this.D = fArr;
                    Path path = new Path();
                    path.addRoundRect((int) android.support.v4.media.e.f(i10, f11, i14, 4.5f), (int) android.support.v4.media.e.f(i12, f10, i13, 4.5f), (int) android.support.v4.media.e.f(f11, i10 + 1, i14, 4.5f), (int) android.support.v4.media.e.f(f10, i12 + 1, i13, 4.5f), this.D, Path.Direction.CW);
                    canvas.drawPath(path, paint);
                } else if (i10 == 0 && i12 == 9) {
                    this.D = new float[]{0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, i6, i6};
                    Path path2 = new Path();
                    path2.addRoundRect((int) android.support.v4.media.e.f(i10, f11, i14, 4.5f), (int) android.support.v4.media.e.f(i12, f10, i13, 4.5f), (int) android.support.v4.media.e.f(f11, i10 + 1, i14, 4.5f), (int) android.support.v4.media.e.f(f10, i12 + 1, i13, 4.5f), this.D, Path.Direction.CW);
                    canvas.drawPath(path2, paint);
                } else {
                    int i15 = 10;
                    if (i10 != 10) {
                        if (i10 == i15 || i12 != 9) {
                            canvas.drawRect((int) android.support.v4.media.e.f(i10, f11, i14, 4.5f), (int) android.support.v4.media.e.f(i12, f10, i13, 4.5f), (int) android.support.v4.media.e.f(f11, i10 + 1, i14, 4.5f), (int) android.support.v4.media.e.f(f10, i12 + 1, i13, 4.5f), paint);
                        } else {
                            this.D = new float[]{0.0f, 0.0f, 0.0f, 0.0f, i6, i6, 0.0f, 0.0f};
                            Path path3 = new Path();
                            path3.addRoundRect((int) android.support.v4.media.e.f(i10, f11, i14, 4.5f), (int) android.support.v4.media.e.f(i12, f10, i13, 4.5f), (int) android.support.v4.media.e.f(f11, i10 + 1, i14, 4.5f), (int) android.support.v4.media.e.f(f10, i12 + 1, i13, 4.5f), this.D, Path.Direction.CW);
                            canvas.drawPath(path3, paint);
                        }
                    } else if (i12 == 0) {
                        this.D = new float[]{0.0f, 0.0f, i6, i6, 0.0f, 0.0f, 0.0f, 0.0f};
                        Path path4 = new Path();
                        path4.addRoundRect((int) android.support.v4.media.e.f(i10, f11, i14, 4.5f), (int) android.support.v4.media.e.f(i12, f10, i13, 4.5f), (int) android.support.v4.media.e.f(f11, i10 + 1, i14, 4.5f), (int) android.support.v4.media.e.f(f10, i12 + 1, i13, 4.5f), this.D, Path.Direction.CW);
                        canvas.drawPath(path4, paint);
                    } else {
                        i15 = 10;
                        if (i10 == i15) {
                            canvas.drawRect((int) android.support.v4.media.e.f(i10, f11, i14, 4.5f), (int) android.support.v4.media.e.f(i12, f10, i13, 4.5f), (int) android.support.v4.media.e.f(f11, i10 + 1, i14, 4.5f), (int) android.support.v4.media.e.f(f10, i12 + 1, i13, 4.5f), paint);
                        } else {
                            canvas.drawRect((int) android.support.v4.media.e.f(i10, f11, i14, 4.5f), (int) android.support.v4.media.e.f(i12, f10, i13, 4.5f), (int) android.support.v4.media.e.f(f11, i10 + 1, i14, 4.5f), (int) android.support.v4.media.e.f(f10, i12 + 1, i13, 4.5f), paint);
                        }
                    }
                }
                i12++;
                i11 = 8;
            }
            i10++;
        }
        canvas.drawRoundRect(this.f2882x, i6, i6, this.f2880u);
        if (this.f2879t) {
            canvas.drawRect(this.f2870k, this.w);
            int i16 = this.f2874o.y;
            Resources resources = this.f2871l;
            if (i16 == 8 || i16 == 9) {
                this.f2868i = (GradientDrawable) resources.getDrawable(R.drawable.sesl_color_swatch_view_cursor);
            } else {
                this.f2868i = (GradientDrawable) resources.getDrawable(R.drawable.sesl_color_swatch_view_cursor_gray);
            }
            this.f2868i.setColor(this.A);
            this.f2868i.setBounds(this.f2869j);
            this.f2868i.draw(canvas);
        }
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 2 && getParent() != null) {
            getParent().requestDisallowInterceptTouchEvent(true);
        }
        float x2 = motionEvent.getX() - this.f2876q;
        float y2 = motionEvent.getY() - this.f2877r;
        float f10 = this.f2873n;
        float f11 = 11.0f * f10;
        float f12 = this.f2872m;
        float f13 = 10.0f * f12;
        if (x2 >= f11) {
            x2 = f11 - 1.0f;
        } else if (x2 < 0.0f) {
            x2 = 0.0f;
        }
        if (y2 >= f13) {
            y2 = f13 - 1.0f;
        } else if (y2 < 0.0f) {
            y2 = 0.0f;
        }
        Point point = this.f2874o;
        Point point2 = new Point(point.x, point.y);
        point.set((int) (x2 / f10), (int) (y2 / f12));
        if ((!point2.equals(point)) || !this.f2879t) {
            int i6 = point.x;
            int[][] iArr = this.B;
            int i10 = iArr[i6][point.y];
            this.A = i10;
            this.A = r0.a.j(i10, ScoverState.TYPE_NFC_SMART_COVER);
            d(this.f2870k);
            c(this.f2869j);
            this.f2875p = (point.y * 11) + point.x;
            invalidate();
            i iVar = this.f2867h;
            if (iVar != null) {
                iVar.a(iArr[point.x][point.y]);
            }
        }
        return true;
    }
}
