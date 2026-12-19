package androidx.recyclerview.widget;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.os.Build;
import android.util.Log;
import android.view.View;
import android.view.animation.PathInterpolator;
import android.widget.SectionIndexer;
import com.google.api.client.http.HttpStatusCodes;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class q1 extends View {
    public static final /* synthetic */ int K = 0;
    public boolean A;
    public Object[] B;
    public SectionIndexer C;
    public ValueAnimator D;
    public int E;
    public final PathInterpolator F;
    public final PathInterpolator G;
    public final p1 H;
    public final p1 I;
    public final /* synthetic */ RecyclerView J;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Paint f3386e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Paint f3387h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f3388i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f3389j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f3390k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f3391l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f3392m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f3393n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f3394o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f3395p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f3396q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public float f3397r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public float f3398s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f3399t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public String f3400u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public String f3401v;
    public String w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public String f3402x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Rect f3403y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f3404z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q1(RecyclerView recyclerView, Context context) {
        super(context);
        this.J = recyclerView;
        this.f3388i = false;
        this.f3404z = false;
        this.A = false;
        this.F = new PathInterpolator(0.0f, 0.0f, 1.0f, 1.0f);
        this.G = new PathInterpolator(0.22f, 0.25f, 0.0f, 1.0f);
        this.H = new p1(this, 0);
        this.I = new p1(this, 1);
        SectionIndexer sectionIndexer = (SectionIndexer) recyclerView.mAdapter;
        this.C = sectionIndexer;
        if (sectionIndexer != null) {
            Object[] sections = sectionIndexer.getSections();
            this.B = sections;
            if (sections == null) {
                throw new IllegalStateException("Section is null. This array, or its contents should be non-null");
            }
            b();
        }
        Resources resources = recyclerView.mContext.getResources();
        int color = k9.a.a0(recyclerView.mContext) ? resources.getColor(R.color.sesl_scrollbar_index_tip_color) : resources.getColor(R.color.sesl_scrollbar_index_tip_color_dark);
        Paint paint = new Paint();
        this.f3386e = paint;
        paint.setStyle(Paint.Style.FILL);
        this.f3386e.setAntiAlias(true);
        this.f3386e.setColor(Color.argb(Math.round(Color.alpha(color) * 0.9f), Color.red(color), Color.green(color), Color.blue(color)));
        Paint paint2 = new Paint();
        this.f3387h = paint2;
        paint2.setAntiAlias(true);
        if (Build.VERSION.SDK_INT >= 34) {
            this.f3387h.setTypeface(Typeface.create(Typeface.create("sec", 0), HttpStatusCodes.STATUS_CODE_BAD_REQUEST, false));
        } else {
            this.f3387h.setTypeface(Typeface.create(recyclerView.mContext.getString(R.string.sesl_font_family_regular), 0));
        }
        this.f3387h.setTextAlign(Paint.Align.CENTER);
        this.f3387h.setTextSize(resources.getDimensionPixelSize(R.dimen.sesl_index_tip_text_size));
        this.f3387h.setColor(resources.getColor(R.color.sesl_white));
        this.f3403y = new Rect();
        this.f3400u = "";
        this.f3401v = "";
        this.f3402x = "";
        this.f3397r = 0.0f;
        this.f3396q = 0.0f;
        this.f3393n = resources.getDimensionPixelSize(R.dimen.sesl_index_tip_height);
        this.f3392m = resources.getDimensionPixelSize(R.dimen.sesl_index_tip_padding);
        this.f3395p = resources.getDimensionPixelSize(R.dimen.sesl_index_tip_min_width);
        this.f3394o = resources.getDimensionPixelSize(R.dimen.sesl_index_tip_max_width);
        this.f3391l = resources.getDimensionPixelSize(R.dimen.sesl_index_tip_margin_top);
        this.f3398s = resources.getDimension(R.dimen.sesl_index_tip_radius);
        this.f3390k = Math.round(this.f3393n / 2.0f) + this.f3391l;
        int identifier = resources.getIdentifier("status_bar_height", "dimen", "android");
        if (identifier > 0) {
            this.f3399t = recyclerView.mContext.getResources().getDimensionPixelSize(identifier);
        } else {
            this.f3399t = 0;
        }
        setAlpha(0.0f);
    }

    public static void a(q1 q1Var, int i6, int i10, int i11, int i12) {
        q1Var.layout(0, 0, i6, i10);
        q1Var.f3389j = Math.round((((i6 - 0) - i11) - i12) / 2.0f) + i11;
        int i13 = q1Var.J.mContext.getResources().getConfiguration().orientation;
        q1Var.E = i13;
        if (i13 == 2) {
            q1Var.f3388i = false;
        }
        q1Var.b();
    }

    public final void b() {
        boolean z2 = this.f3404z;
        p1 p1Var = this.I;
        if (z2) {
            removeCallbacks(p1Var);
            postDelayed(p1Var, 300L);
        } else {
            this.f3404z = false;
            removeCallbacks(p1Var);
            setAlpha(0.0f);
            invalidate();
        }
    }

    public final void c() {
        boolean z2 = this.f3404z;
        RecyclerView recyclerView = this.J;
        ObjectAnimator objectAnimatorOfFloat = z2 ? ObjectAnimator.ofFloat(recyclerView.mIndexTip, "alpha", recyclerView.mIndexTip.getAlpha(), 0.0f) : ObjectAnimator.ofFloat(recyclerView.mIndexTip, "alpha", recyclerView.mIndexTip.getAlpha(), 1.0f);
        objectAnimatorOfFloat.setDuration(150L);
        objectAnimatorOfFloat.setInterpolator(this.F);
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.play(objectAnimatorOfFloat);
        animatorSet.start();
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        Object obj;
        int recyclerViewScreenLocationY;
        int i6;
        super.onDraw(canvas);
        this.f3400u = "";
        RecyclerView recyclerView = this.J;
        int iFindFirstVisibleItemPosition = recyclerView.findFirstVisibleItemPosition();
        if (iFindFirstVisibleItemPosition == -1) {
            Log.e("SeslRecyclerView", "First visible item was null.");
        } else {
            int sectionForPosition = this.C.getSectionForPosition(iFindFirstVisibleItemPosition);
            if (sectionForPosition >= 0) {
                Object[] objArr = this.B;
                if (sectionForPosition < objArr.length && (obj = objArr[sectionForPosition]) != null) {
                    this.f3400u = obj.toString();
                }
            }
        }
        if (this.f3401v.equals("")) {
            String str = this.f3400u;
            this.f3401v = str;
            this.w = str;
        }
        if (!this.f3400u.equals("")) {
            this.A = false;
        } else {
            if (this.f3402x.equals("")) {
                return;
            }
            if (!this.A && this.f3404z) {
                c();
                this.f3404z = false;
                this.A = true;
            }
            this.f3400u = this.f3402x;
        }
        float fMeasureText = (this.f3387h.measureText(this.f3400u) / 2.0f) + this.f3392m;
        float f10 = this.f3395p;
        if (fMeasureText < f10) {
            fMeasureText = f10;
        } else if (fMeasureText > this.f3394o) {
            String str2 = this.f3400u;
            int length = str2.length();
            while (true) {
                length--;
                if (length <= 0) {
                    break;
                }
                str2 = str2.substring(0, length) + "...";
                if ((this.f3387h.measureText(str2) / 2.0f) + this.f3392m < this.f3394o) {
                    this.f3400u = str2;
                    break;
                }
            }
            fMeasureText = this.f3394o;
        }
        float f11 = this.f3389j;
        if (f11 < fMeasureText) {
            fMeasureText = f11;
        }
        float f12 = this.f3397r;
        if (f12 > 0.0f && f12 != fMeasureText) {
            ValueAnimator valueAnimator = this.D;
            if (valueAnimator != null) {
                valueAnimator.cancel();
            }
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(this.f3396q, fMeasureText);
            this.D = valueAnimatorOfFloat;
            valueAnimatorOfFloat.setDuration(200L);
            this.D.setInterpolator(this.G);
            this.D.addUpdateListener(new b0(2, this));
            this.D.start();
        }
        if (this.f3396q == 0.0f) {
            this.f3396q = fMeasureText;
        }
        int i10 = (!this.f3388i || (recyclerViewScreenLocationY = recyclerView.getRecyclerViewScreenLocationY()) >= (i6 = this.f3399t)) ? 0 : i6 - recyclerViewScreenLocationY;
        float f13 = this.f3389j;
        float f14 = this.f3396q;
        int i11 = this.f3391l;
        float f15 = i11 + this.f3393n + i10;
        float f16 = this.f3398s;
        canvas.drawRoundRect(f13 - f14, i11 + i10, f13 + f14, f15, f16, f16, this.f3386e);
        Paint paint = this.f3387h;
        String str3 = this.f3401v;
        paint.getTextBounds(str3, 0, str3.length() - 1, this.f3403y);
        canvas.drawText(this.f3401v, this.f3389j, (this.f3390k - ((this.f3387h.ascent() + this.f3387h.descent()) / 2.0f)) + i10, this.f3387h);
        if (!this.f3400u.equals(this.w)) {
            if (this.f3400u.length() > this.w.length()) {
                this.w = this.f3400u;
                p1 p1Var = this.H;
                removeCallbacks(p1Var);
                postDelayed(p1Var, 90L);
            } else {
                String str4 = this.f3400u;
                this.w = str4;
                this.f3401v = str4;
            }
        }
        if (this.f3400u.equals(this.f3402x)) {
            return;
        }
        this.f3402x = this.f3400u;
        this.f3397r = fMeasureText;
    }
}
