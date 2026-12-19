package androidx.recyclerview.widget;

import android.R;
import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.view.MotionEvent;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class c0 extends u1 implements b2 {
    public static final int[] C = {R.attr.state_pressed};
    public static final int[] D = new int[0];
    public int A;
    public final y B;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f3132a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f3133b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final StateListDrawable f3134c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Drawable f3135d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f3136e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f3137f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final StateListDrawable f3138g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Drawable f3139h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f3140i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f3141j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f3142k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f3143l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f3144m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f3145n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f3146o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f3147p;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public RecyclerView f3150s;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final ValueAnimator f3156z;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f3148q = 0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f3149r = 0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f3151t = false;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f3152u = false;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f3153v = 0;
    public int w = 0;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int[] f3154x = new int[2];

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int[] f3155y = new int[2];

    public c0(RecyclerView recyclerView, StateListDrawable stateListDrawable, Drawable drawable, StateListDrawable stateListDrawable2, Drawable drawable2, int i6, int i10, int i11) {
        int i12 = 0;
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.f3156z = valueAnimatorOfFloat;
        this.A = 0;
        y yVar = new y(i12, this);
        this.B = yVar;
        z zVar = new z(i12, this);
        this.f3134c = stateListDrawable;
        this.f3135d = drawable;
        this.f3138g = stateListDrawable2;
        this.f3139h = drawable2;
        this.f3136e = Math.max(i6, stateListDrawable.getIntrinsicWidth());
        this.f3137f = Math.max(i6, drawable.getIntrinsicWidth());
        this.f3140i = Math.max(i6, stateListDrawable2.getIntrinsicWidth());
        this.f3141j = Math.max(i6, drawable2.getIntrinsicWidth());
        this.f3132a = i10;
        this.f3133b = i11;
        stateListDrawable.setAlpha(ScoverState.TYPE_NFC_SMART_COVER);
        drawable.setAlpha(ScoverState.TYPE_NFC_SMART_COVER);
        valueAnimatorOfFloat.addListener(new a0(this));
        valueAnimatorOfFloat.addUpdateListener(new b0(i12, this));
        RecyclerView recyclerView2 = this.f3150s;
        if (recyclerView2 == recyclerView) {
            return;
        }
        if (recyclerView2 != null) {
            recyclerView2.removeItemDecoration(this);
            this.f3150s.removeOnItemTouchListener(this);
            this.f3150s.removeOnScrollListener(zVar);
            this.f3150s.removeCallbacks(yVar);
        }
        this.f3150s = recyclerView;
        if (recyclerView != null) {
            recyclerView.addItemDecoration(this);
            this.f3150s.addOnItemTouchListener(this);
            this.f3150s.addOnScrollListener(zVar);
        }
    }

    /* JADX WARN: Code duplicated, block: B:31:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:45:0x0105  */
    @Override // androidx.recyclerview.widget.b2
    public final void a(MotionEvent motionEvent) {
        int i6;
        int i10;
        if (this.f3153v == 0) {
            return;
        }
        if (motionEvent.getAction() == 0) {
            boolean zK = k(motionEvent.getX(), motionEvent.getY());
            boolean zJ = j(motionEvent.getX(), motionEvent.getY());
            if (zK || zJ) {
                if (zJ) {
                    this.w = 1;
                    this.f3147p = (int) motionEvent.getX();
                } else if (zK) {
                    this.w = 2;
                    this.f3144m = (int) motionEvent.getY();
                }
                l(2);
                return;
            }
            return;
        }
        if (motionEvent.getAction() == 1 && this.f3153v == 2) {
            this.f3144m = 0.0f;
            this.f3147p = 0.0f;
            l(1);
            this.w = 0;
            return;
        }
        if (motionEvent.getAction() == 2 && this.f3153v == 2) {
            m();
            int i11 = this.w;
            int i12 = this.f3133b;
            if (i11 == 1) {
                float x2 = motionEvent.getX();
                int[] iArr = this.f3155y;
                iArr[0] = i12;
                int i13 = this.f3148q - i12;
                iArr[1] = i13;
                float fMax = Math.max(i12, Math.min(i13, x2));
                if (Math.abs(this.f3146o - fMax) >= 2.0f) {
                    float f10 = this.f3147p;
                    int iComputeHorizontalScrollRange = this.f3150s.computeHorizontalScrollRange();
                    int iComputeHorizontalScrollOffset = this.f3150s.computeHorizontalScrollOffset();
                    int i14 = this.f3148q;
                    int i15 = iArr[1] - iArr[0];
                    if (i15 == 0) {
                        i10 = 0;
                    } else {
                        int i16 = iComputeHorizontalScrollRange - i14;
                        i10 = (int) (((fMax - f10) / i15) * i16);
                        int i17 = iComputeHorizontalScrollOffset + i10;
                        if (i17 >= i16 || i17 < 0) {
                            i10 = 0;
                        }
                    }
                    if (i10 != 0) {
                        this.f3150s.scrollBy(i10, 0);
                    }
                    this.f3147p = fMax;
                }
            }
            if (this.w == 2) {
                float y2 = motionEvent.getY();
                int[] iArr2 = this.f3154x;
                iArr2[0] = i12;
                int i18 = this.f3149r - i12;
                iArr2[1] = i18;
                float fMax2 = Math.max(i12, Math.min(i18, y2));
                if (Math.abs(this.f3143l - fMax2) < 2.0f) {
                    return;
                }
                float f11 = this.f3144m;
                int iComputeVerticalScrollRange = this.f3150s.computeVerticalScrollRange();
                int iComputeVerticalScrollOffset = this.f3150s.computeVerticalScrollOffset();
                int i19 = this.f3149r;
                int i20 = iArr2[1] - iArr2[0];
                if (i20 == 0) {
                    i6 = 0;
                } else {
                    int i21 = iComputeVerticalScrollRange - i19;
                    i6 = (int) (((fMax2 - f11) / i20) * i21);
                    int i22 = iComputeVerticalScrollOffset + i6;
                    if (i22 >= i21 || i22 < 0) {
                        i6 = 0;
                    }
                }
                if (i6 != 0) {
                    this.f3150s.scrollBy(0, i6);
                }
                this.f3144m = fMax2;
            }
        }
    }

    @Override // androidx.recyclerview.widget.b2
    public final boolean d(MotionEvent motionEvent) {
        int i6 = this.f3153v;
        if (i6 == 1) {
            boolean zK = k(motionEvent.getX(), motionEvent.getY());
            boolean zJ = j(motionEvent.getX(), motionEvent.getY());
            if (motionEvent.getAction() == 0 && (zK || zJ)) {
                if (zJ) {
                    this.w = 1;
                    this.f3147p = (int) motionEvent.getX();
                } else if (zK) {
                    this.w = 2;
                    this.f3144m = (int) motionEvent.getY();
                }
                l(2);
                return true;
            }
        } else if (i6 == 2) {
            return true;
        }
        return false;
    }

    @Override // androidx.recyclerview.widget.b2
    public final void e(boolean z2) {
    }

    @Override // androidx.recyclerview.widget.u1
    public final void h(Canvas canvas, RecyclerView recyclerView) {
        if (this.f3148q != this.f3150s.getWidth() || this.f3149r != this.f3150s.getHeight()) {
            this.f3148q = this.f3150s.getWidth();
            this.f3149r = this.f3150s.getHeight();
            l(0);
            return;
        }
        if (this.A != 0) {
            if (this.f3151t) {
                int i6 = this.f3148q;
                int i10 = this.f3136e;
                int i11 = i6 - i10;
                int i12 = this.f3143l;
                int i13 = this.f3142k;
                int i14 = i12 - (i13 / 2);
                StateListDrawable stateListDrawable = this.f3134c;
                stateListDrawable.setBounds(0, 0, i10, i13);
                int i15 = this.f3149r;
                int i16 = this.f3137f;
                Drawable drawable = this.f3135d;
                drawable.setBounds(0, 0, i16, i15);
                RecyclerView recyclerView2 = this.f3150s;
                WeakHashMap weakHashMap = y0.y0.f25901a;
                if (y0.l0.d(recyclerView2) == 1) {
                    drawable.draw(canvas);
                    canvas.translate(i10, i14);
                    canvas.scale(-1.0f, 1.0f);
                    stateListDrawable.draw(canvas);
                    canvas.scale(-1.0f, 1.0f);
                    canvas.translate(-i10, -i14);
                } else {
                    canvas.translate(i11, 0.0f);
                    drawable.draw(canvas);
                    canvas.translate(0.0f, i14);
                    stateListDrawable.draw(canvas);
                    canvas.translate(-i11, -i14);
                }
            }
            if (this.f3152u) {
                int i17 = this.f3149r;
                int i18 = this.f3140i;
                int i19 = i17 - i18;
                int i20 = this.f3146o;
                int i21 = this.f3145n;
                int i22 = i20 - (i21 / 2);
                StateListDrawable stateListDrawable2 = this.f3138g;
                stateListDrawable2.setBounds(0, 0, i21, i18);
                int i23 = this.f3148q;
                int i24 = this.f3141j;
                Drawable drawable2 = this.f3139h;
                drawable2.setBounds(0, 0, i23, i24);
                canvas.translate(0.0f, i19);
                drawable2.draw(canvas);
                canvas.translate(i22, 0.0f);
                stateListDrawable2.draw(canvas);
                canvas.translate(-i22, -i19);
            }
        }
    }

    public final boolean j(float f10, float f11) {
        if (f11 >= this.f3149r - this.f3140i) {
            int i6 = this.f3146o;
            int i10 = this.f3145n;
            if (f10 >= i6 - (i10 / 2) && f10 <= (i10 / 2) + i6) {
                return true;
            }
        }
        return false;
    }

    public final boolean k(float f10, float f11) {
        RecyclerView recyclerView = this.f3150s;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        boolean z2 = y0.l0.d(recyclerView) == 1;
        int i6 = this.f3136e;
        if (z2) {
            if (f10 > i6) {
                return false;
            }
        } else if (f10 < this.f3148q - i6) {
            return false;
        }
        int i10 = this.f3143l;
        int i11 = this.f3142k / 2;
        return f11 >= ((float) (i10 - i11)) && f11 <= ((float) (i11 + i10));
    }

    public final void l(int i6) {
        y yVar = this.B;
        StateListDrawable stateListDrawable = this.f3134c;
        if (i6 == 2 && this.f3153v != 2) {
            stateListDrawable.setState(C);
            this.f3150s.removeCallbacks(yVar);
        }
        if (i6 == 0) {
            this.f3150s.invalidate();
        } else {
            m();
        }
        if (this.f3153v == 2 && i6 != 2) {
            stateListDrawable.setState(D);
            this.f3150s.removeCallbacks(yVar);
            this.f3150s.postDelayed(yVar, 1200);
        } else if (i6 == 1) {
            this.f3150s.removeCallbacks(yVar);
            this.f3150s.postDelayed(yVar, 1500);
        }
        this.f3153v = i6;
    }

    public final void m() {
        int i6 = this.A;
        ValueAnimator valueAnimator = this.f3156z;
        if (i6 != 0) {
            if (i6 != 3) {
                return;
            } else {
                valueAnimator.cancel();
            }
        }
        this.A = 1;
        valueAnimator.setFloatValues(((Float) valueAnimator.getAnimatedValue()).floatValue(), 1.0f);
        valueAnimator.setDuration(500L);
        valueAnimator.setStartDelay(0L);
        valueAnimator.start();
    }
}
