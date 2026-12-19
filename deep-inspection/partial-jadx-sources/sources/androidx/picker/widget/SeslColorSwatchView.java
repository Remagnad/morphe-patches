package androidx.picker.widget;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import java.lang.reflect.Array;

/* JADX INFO: loaded from: classes.dex */
class SeslColorSwatchView extends View {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public f0 f2409e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public GradientDrawable f2410h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Rect f2411i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Resources f2412j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final float f2413k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final float f2414l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Point f2415m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f2416n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f2417o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f2418p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public d0 f2419q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int[][] f2420r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int[][] f2421s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final StringBuilder[][] f2422t;

    public SeslColorSwatchView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0, 0);
        this.f2416n = -1;
        this.f2417o = false;
        this.f2418p = true;
        this.f2420r = new int[][]{new int[]{-1, -3355444, -5000269, -6710887, -8224126, -10066330, -11711155, -13421773, -15066598, TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR}, new int[]{-22360, -38037, -49859, -60396, -65536, -393216, -2424832, -5767168, -10747904, -13434880}, new int[]{-11096, -19093, -25544, -30705, -32768, -361216, -2396672, -5745664, -10736128, -13428224}, new int[]{-88, -154, -200, -256, -256, -329216, -2368768, -6053120, -10724352, -13421824}, new int[]{-5701720, -10027162, -13041864, -16056566, -16711936, -16713216, -16721152, -16735488, -16753664, -16764160}, new int[]{-5701685, -10027101, -13041784, -15728785, -16711834, -16714398, -16721064, -16735423, -16753627, -16764140}, new int[]{-5701633, -10027009, -12713985, -16056321, -16711681, -16714251, -16720933, -16735325, -16753572, -16764109}, new int[]{-5712641, -9718273, -13067009, -15430913, -16744193, -16744966, -16748837, -16755544, -16764575, -16770509}, new int[]{-5723905, -9737217, -13092609, -16119041, -16776961, -16776966, -16776997, -16777048, -16777119, -16777165}, new int[]{-3430145, -5870593, -7849729, -9498625, -10092289, -10223366, -11009829, -12386136, -14352292, -15466445}, new int[]{-22273, -39169, -50945, -61441, -65281, -392966, -2424613, -5767000, -10420127, -13434829}};
        this.f2421s = new int[][]{new int[]{100, 80, 70, 60, 51, 40, 30, 20, 10, 0}, new int[]{83, 71, 62, 54, 50, 49, 43, 33, 18, 10}, new int[]{83, 71, 61, 53, 50, 49, 43, 33, 18, 10}, new int[]{83, 70, 61, 50, 50, 49, 43, 32, 18, 10}, new int[]{83, 70, 61, 52, 50, 49, 43, 32, 18, 10}, new int[]{83, 70, 61, 53, 50, 48, 43, 32, 18, 10}, new int[]{83, 70, 62, 52, 50, 48, 43, 32, 18, 10}, new int[]{83, 71, 61, 54, 50, 49, 43, 33, 19, 10}, new int[]{83, 71, 61, 52, 50, 49, 43, 33, 19, 10}, new int[]{83, 71, 61, 53, 50, 49, 43, 33, 18, 10}, new int[]{83, 70, 61, 53, 50, 49, 43, 33, 19, 10}};
        this.f2422t = (StringBuilder[][]) Array.newInstance((Class<?>) StringBuilder.class, 11, 10);
        Resources resources = context.getResources();
        this.f2412j = resources;
        this.f2410h = (GradientDrawable) resources.getDrawable(R.drawable.sesl_color_swatch_view_cursor);
        this.f2411i = new Rect();
        d0 d0Var = new d0(this, this);
        this.f2419q = d0Var;
        y0.y0.j(this, d0Var);
        setImportantForAccessibility(1);
        this.f2413k = resources.getDimension(R.dimen.sesl_color_picker_color_swatch_view_height) / 10.0f;
        this.f2414l = resources.getDimension(R.dimen.sesl_color_picker_color_swatch_view_width) / 11.0f;
        this.f2415m = new Point(-1, -1);
    }

    public final StringBuilder a(int i6) {
        Point pointB = b(i6);
        if (!this.f2417o) {
            return null;
        }
        int i10 = pointB.x;
        StringBuilder[] sbArr = this.f2422t[i10];
        int i11 = pointB.y;
        StringBuilder sb2 = sbArr[i11];
        if (sb2 != null) {
            return sb2;
        }
        d0 d0Var = this.f2419q;
        int i12 = (i11 * 11) + i10;
        int i13 = d0.f2535l;
        return d0Var.d(i12);
    }

    public final Point b(int i6) {
        int iArgb = Color.argb(ScoverState.TYPE_NFC_SMART_COVER, (i6 >> 16) & ScoverState.TYPE_NFC_SMART_COVER, (i6 >> 8) & ScoverState.TYPE_NFC_SMART_COVER, i6 & ScoverState.TYPE_NFC_SMART_COVER);
        Point point = new Point(-1, -1);
        this.f2417o = false;
        for (int i10 = 0; i10 < 11; i10++) {
            for (int i11 = 0; i11 < 10; i11++) {
                if (this.f2420r[i10][i11] == iArgb) {
                    point.set(i10, i11);
                    this.f2417o = true;
                }
            }
        }
        this.f2418p = true;
        if (!this.f2417o && !this.f2415m.equals(-1, -1)) {
            this.f2418p = false;
            invalidate();
        }
        return point;
    }

    public final void c(Rect rect) {
        Point point = this.f2415m;
        int i6 = point.x;
        float f10 = this.f2414l;
        int i10 = point.y;
        float f11 = this.f2413k;
        rect.set((int) ((i6 * f10) + 0.5f), (int) ((i10 * f11) + 0.5f), (int) (((i6 + 1) * f10) + 0.5f), (int) (((i10 + 1) * f11) + 0.5f));
    }

    @Override // android.view.View
    public final boolean dispatchHoverEvent(MotionEvent motionEvent) {
        return this.f2419q.dispatchHoverEvent(motionEvent) || super.dispatchHoverEvent(motionEvent);
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        Paint paint = new Paint();
        for (int i6 = 0; i6 < 11; i6++) {
            int i10 = 0;
            while (i10 < 10) {
                paint.setColor(this.f2420r[i6][i10]);
                float f10 = this.f2414l;
                float f11 = this.f2413k;
                int i11 = i10 + 1;
                canvas.drawRect((int) ((i6 * f10) + 0.5f), (int) ((i10 * f11) + 0.5f), (int) ((f10 * (i6 + 1)) + 0.5f), (int) ((f11 * i11) + 0.5f), paint);
                i10 = i11;
            }
        }
        if (this.f2418p) {
            boolean zEquals = this.f2415m.equals(0, 0);
            Resources resources = this.f2412j;
            if (zEquals) {
                this.f2410h = (GradientDrawable) resources.getDrawable(R.drawable.sesl_color_swatch_view_cursor_gray_old);
            } else {
                this.f2410h = (GradientDrawable) resources.getDrawable(R.drawable.sesl_color_swatch_view_cursor_old);
            }
            this.f2410h.setBounds(this.f2411i);
            this.f2410h.draw(canvas);
        }
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 2 && getParent() != null) {
            getParent().requestDisallowInterceptTouchEvent(true);
        }
        float x2 = motionEvent.getX();
        float y2 = motionEvent.getY();
        float f10 = this.f2414l;
        float f11 = 11.0f * f10;
        float f12 = this.f2413k;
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
        Point point = this.f2415m;
        Point point2 = new Point(point.x, point.y);
        point.set((int) (x2 / f10), (int) (y2 / f12));
        if ((!point2.equals(point)) || !this.f2418p) {
            c(this.f2411i);
            this.f2416n = (point.y * 11) + point.x;
            invalidate();
            f0 f0Var = this.f2409e;
            if (f0Var != null) {
                int i6 = this.f2420r[point.x][point.y];
                SeslColorPicker seslColorPicker = (SeslColorPicker) f0Var.f2600e;
                seslColorPicker.getClass();
                seslColorPicker.f2392i.c(i6);
                seslColorPicker.d();
            }
        }
        return true;
    }
}
