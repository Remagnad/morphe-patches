package androidx.recyclerview.widget;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.Log;
import android.util.Property;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
import android.widget.ImageView;
import android.widget.SectionIndexer;
import android.widget.TextView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class x2 {

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public static final LinearInterpolator f3518c0 = new LinearInterpolator();

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public static final w2 f3519d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public static final w2 f3520e0;
    public static final w2 f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public static final w2 f3521g0;
    public boolean C;
    public Object[] D;
    public boolean E;
    public int F;
    public boolean G;
    public k1 H;
    public SectionIndexer I;
    public boolean J;
    public boolean K;
    public final int L;
    public final int M;
    public final boolean N;
    public final int P;
    public int Q;
    public int R;
    public int S;
    public int T;
    public final float Y;
    public final int Z;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final RecyclerView f3527d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextView f3528e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final TextView f3529f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ImageView f3530g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ImageView f3531h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f3532i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int[] f3533j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f3534k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f3535l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f3536m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f3537n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f3538o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f3539p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f3540q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final Drawable f3541r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f3542s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public float f3543t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public float f3544u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f3545v;
    public AnimatorSet w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public AnimatorSet f3546x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f3547y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f3548z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Rect f3522a = new Rect();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Rect f3524b = new Rect();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Rect f3526c = new Rect();
    public int A = -1;
    public int B = -1;
    public long O = -1;
    public float U = 0.0f;
    public float V = -1.0f;
    public float W = 0.0f;
    public float X = 0.0f;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final y f3523a0 = new y(2, this);

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final androidx.appcompat.widget.e f3525b0 = new androidx.appcompat.widget.e(1, this);

    static {
        ViewConfiguration.getTapTimeout();
        f3519d0 = new w2("left", 0);
        f3520e0 = new w2("top", 1);
        f0 = new w2("right", 2);
        f3521g0 = new w2("bottom", 3);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v10, types: [android.view.View, android.widget.TextView] */
    /* JADX WARN: Type inference failed for: r1v16 */
    /* JADX WARN: Type inference failed for: r1v9 */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4, types: [android.view.View, android.widget.TextView] */
    /* JADX WARN: Type inference failed for: r2v7 */
    /* JADX WARN: Type inference failed for: r3v18, types: [android.view.ViewGroupOverlay] */
    /* JADX WARN: Type inference failed for: r8v10 */
    /* JADX WARN: Type inference failed for: r8v8 */
    /* JADX WARN: Type inference failed for: r8v9, types: [boolean, int] */
    public x2(RecyclerView recyclerView) {
        ?? r10;
        ?? r11;
        ?? r12;
        int[] iArr = new int[2];
        this.f3533j = iArr;
        this.S = -1;
        this.T = -1;
        this.Y = 0.0f;
        this.f3527d = recyclerView;
        this.Q = e(recyclerView);
        this.R = recyclerView.getChildCount();
        Context context = recyclerView.getContext();
        this.P = ViewConfiguration.get(context).getScaledTouchSlop();
        this.M = recyclerView.getScrollBarStyle();
        this.f3548z = true;
        this.F = 1;
        this.N = context.getApplicationInfo().targetSdkVersion >= 11;
        ImageView imageView = new ImageView(context);
        this.f3531h = imageView;
        imageView.setScaleType(ImageView.ScaleType.FIT_XY);
        ImageView imageView2 = new ImageView(context);
        this.f3530g = imageView2;
        imageView2.setScaleType(ImageView.ScaleType.FIT_XY);
        View view = new View(context);
        this.f3532i = view;
        view.setAlpha(0.0f);
        TextView textViewD = d(context);
        this.f3528e = textViewD;
        TextView textViewD2 = d(context);
        this.f3529f = textViewD2;
        TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(null, u2.a.f23489a, 0, 2132018706);
        try {
            this.L = typedArrayObtainStyledAttributes.getInt(8, 0);
            iArr[0] = typedArrayObtainStyledAttributes.getResourceId(6, 0);
            iArr[1] = typedArrayObtainStyledAttributes.getResourceId(7, 0);
            Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(9);
            this.f3541r = drawable;
            Drawable drawable2 = typedArrayObtainStyledAttributes.getDrawable(13);
            int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0);
            ColorStateList colorStateList = typedArrayObtainStyledAttributes.getColorStateList(2);
            float dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(1, 0);
            int dimensionPixelSize2 = typedArrayObtainStyledAttributes.getDimensionPixelSize(4, 0);
            int dimensionPixelSize3 = typedArrayObtainStyledAttributes.getDimensionPixelSize(5, 0);
            int dimensionPixelSize4 = typedArrayObtainStyledAttributes.getDimensionPixelSize(11, 0);
            int dimensionPixelSize5 = typedArrayObtainStyledAttributes.getDimensionPixelSize(10, 0);
            int dimensionPixelSize6 = typedArrayObtainStyledAttributes.getDimensionPixelSize(3, 0);
            this.f3542s = typedArrayObtainStyledAttributes.getInt(12, 0);
            typedArrayObtainStyledAttributes.recycle();
            TypedValue typedValue = new TypedValue();
            context.getTheme().resolveAttribute(R.attr.colorPrimary, typedValue, true);
            int color = context.getResources().getColor(typedValue.resourceId);
            this.S = Color.argb(Math.round(Color.alpha(color) * 0.9f), Color.red(color), Color.green(color), Color.blue(color));
            this.T = context.getResources().getColor(R.color.sesl_fast_scrollbar_bg_color);
            imageView.setImageDrawable(drawable2);
            int iMax = drawable2 != null ? Math.max(0, drawable2.getIntrinsicWidth()) : 0;
            if (drawable != null) {
                s0.b.g(drawable, this.T);
            }
            imageView2.setImageDrawable(drawable);
            imageView2.setMinimumWidth(dimensionPixelSize4);
            imageView2.setMinimumHeight(dimensionPixelSize5);
            this.f3545v = Math.max(drawable != null ? Math.max(iMax, drawable.getIntrinsicWidth()) : iMax, dimensionPixelSize4);
            view.setMinimumWidth(dimensionPixelSize2);
            view.setMinimumHeight(dimensionPixelSize3);
            if (resourceId != 0) {
                TextView textView = textViewD;
                textView.setTextAppearance(context, resourceId);
                TextView textView2 = textViewD2;
                textView2.setTextAppearance(context, resourceId);
                r11 = textView;
                r10 = textView2;
            } else {
                r10 = textViewD2;
                r11 = textViewD;
            }
            if (colorStateList != null) {
                r11.setTextColor(colorStateList);
                r10.setTextColor(colorStateList);
            }
            if (dimensionPixelSize > 0.0f) {
                r12 = 0;
                r11.setTextSize(0, dimensionPixelSize);
                r10.setTextSize(0, dimensionPixelSize);
            } else {
                r12 = 0;
            }
            int iMax2 = Math.max((int) r12, dimensionPixelSize3);
            r11.setMinimumWidth(dimensionPixelSize2);
            r11.setMinimumHeight(iMax2);
            r11.setIncludeFontPadding(r12);
            r10.setMinimumWidth(dimensionPixelSize2);
            r10.setMinimumHeight(iMax2);
            r10.setIncludeFontPadding(r12);
            boolean z2 = this.F == 2;
            imageView2.setPressed(z2);
            imageView.setPressed(z2);
            ?? overlay = recyclerView.getOverlay();
            overlay.add(imageView);
            overlay.add(imageView2);
            overlay.add(view);
            overlay.add(r11);
            overlay.add(r10);
            Resources resources = context.getResources();
            this.f3534k = resources.getDimensionPixelOffset(R.dimen.sesl_fast_scroll_preview_margin_end);
            this.f3535l = resources.getDimensionPixelOffset(R.dimen.sesl_fast_scroll_thumb_margin_end);
            this.Y = resources.getDimension(R.dimen.sesl_fast_scroll_additional_touch_area);
            this.f3536m = resources.getDimensionPixelOffset(R.dimen.sesl_fast_scroller_track_top_padding);
            this.f3537n = resources.getDimensionPixelOffset(R.dimen.sesl_fast_scroller_track_bottom_padding);
            this.f3538o = 0;
            this.f3539p = 0;
            this.f3540q = 0;
            r11.setPadding(dimensionPixelSize6, 0, dimensionPixelSize6, 0);
            r10.setPadding(dimensionPixelSize6, 0, dimensionPixelSize6, 0);
            h();
            y(this.R);
            s(recyclerView.getVerticalScrollbarPosition());
            q();
            this.Z = tm.a.n0(26);
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }

    public static int e(RecyclerView recyclerView) {
        if (recyclerView.getAdapter() == null) {
            return 0;
        }
        return recyclerView.getAdapter().getItemCount();
    }

    public static AnimatorSet i(Property property, float f10, View... viewArr) {
        AnimatorSet animatorSet = new AnimatorSet();
        AnimatorSet.Builder builderPlay = null;
        for (int length = viewArr.length - 1; length >= 0; length--) {
            ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(viewArr[length], (Property<View, Float>) property, f10);
            if (builderPlay == null) {
                builderPlay = animatorSet.play(objectAnimatorOfFloat);
            } else {
                builderPlay.with(objectAnimatorOfFloat);
            }
        }
        return animatorSet;
    }

    public final void a(Rect rect, View view) {
        view.layout(rect.left, rect.top, rect.right, rect.bottom);
        view.setPivotX(this.J ? rect.right - rect.left : 0.0f);
    }

    public final void b() {
        this.O = -1L;
        if (this.H == null) {
            h();
        }
        RecyclerView recyclerView = this.f3527d;
        recyclerView.requestDisallowInterceptTouchEvent(true);
        MotionEvent motionEventObtain = MotionEvent.obtain(0L, 0L, 3, 0.0f, 0.0f, 0);
        recyclerView.onTouchEvent(motionEventObtain);
        motionEventObtain.recycle();
        t(2);
    }

    public final boolean c(int i6) {
        RecyclerView recyclerView = this.f3527d;
        int childCount = recyclerView.getChildCount();
        if (childCount == 0) {
            return false;
        }
        int iFindFirstVisibleItemPosition = recyclerView.findFirstVisibleItemPosition();
        Rect rect = recyclerView.mListPadding;
        if (i6 > 0) {
            return iFindFirstVisibleItemPosition + childCount < e(recyclerView) || recyclerView.getChildAt(childCount + (-1)).getBottom() > recyclerView.getHeight() - rect.bottom;
        }
        return iFindFirstVisibleItemPosition > 0 || recyclerView.getChildAt(0).getTop() < rect.top;
    }

    public final TextView d(Context context) {
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-2, -2);
        TextView textView = new TextView(context);
        textView.setLayoutParams(layoutParams);
        textView.setSingleLine(true);
        textView.setEllipsize(TextUtils.TruncateAt.MIDDLE);
        textView.setGravity(17);
        textView.setAlpha(0.0f);
        textView.setLayoutDirection(this.f3527d.getLayoutDirection());
        return textView;
    }

    public final float f(int i6, int i10, int i11) {
        float top;
        int iC;
        float f10;
        int positionForSection;
        Object[] objArr;
        if (this.I == null || this.H == null) {
            h();
        }
        if (i10 == 0 || i11 == 0) {
            return 0.0f;
        }
        SectionIndexer sectionIndexer = this.I;
        RecyclerView recyclerView = this.f3527d;
        int paddingTop = recyclerView.getPaddingTop();
        x1 layoutManager = recyclerView.getLayoutManager();
        if (paddingTop > 0 && (layoutManager instanceof LinearLayoutManager)) {
            LinearLayoutManager linearLayoutManager = (LinearLayoutManager) layoutManager;
            while (i6 > 0) {
                int i12 = i6 - 1;
                if (linearLayoutManager.u(i12) == null) {
                    break;
                }
                i6 = i12;
            }
        }
        int childAdapterPosition = i6 - recyclerView.getChildAdapterPosition(recyclerView.getChildAt(0));
        if (childAdapterPosition < 0) {
            childAdapterPosition = 0;
        }
        View childAt = recyclerView.getChildAt(childAdapterPosition);
        if (childAt == null || childAt.getHeight() == 0) {
            top = 0.0f;
        } else {
            top = i6 == 0 ? (paddingTop - childAt.getTop()) / (childAt.getHeight() + paddingTop) : (-childAt.getTop()) / childAt.getHeight();
        }
        if (((sectionIndexer == null || (objArr = this.D) == null || objArr.length <= 0) ? false : true) && this.N) {
            if (i6 < 0) {
                return 0.0f;
            }
            int sectionForPosition = sectionIndexer.getSectionForPosition(i6);
            int positionForSection2 = sectionIndexer.getPositionForSection(sectionForPosition);
            int length = this.D.length;
            if (sectionForPosition < length - 1) {
                int i13 = sectionForPosition + 1;
                positionForSection = (i13 < length ? sectionIndexer.getPositionForSection(i13) : i11 - 1) - positionForSection2;
            } else {
                positionForSection = i11 - positionForSection2;
            }
            f10 = (sectionForPosition + (positionForSection != 0 ? ((i6 + top) - positionForSection2) / positionForSection : 0.0f)) / length;
        } else {
            if (i10 == i11 && (i6 == 0 || (layoutManager instanceof StaggeredGridLayoutManager))) {
                if ((layoutManager instanceof StaggeredGridLayoutManager) && i6 != 0 && childAt != null) {
                    ((b3) childAt.getLayoutParams()).getClass();
                }
                return 0.0f;
            }
            if (layoutManager instanceof GridLayoutManager) {
                GridLayoutManager gridLayoutManager = (GridLayoutManager) layoutManager;
                iC = gridLayoutManager.M / gridLayoutManager.R.c(i6);
            } else {
                iC = layoutManager instanceof StaggeredGridLayoutManager ? ((StaggeredGridLayoutManager) layoutManager).f3094v : 1;
            }
            f10 = ((top * iC) + i6) / i11;
        }
        if (i6 + i10 != i11) {
            return f10;
        }
        View childAt2 = recyclerView.getChildAt(i10 - 1);
        View childAt3 = recyclerView.getChildAt(0);
        int paddingBottom = recyclerView.getPaddingBottom() + (childAt2.getBottom() - recyclerView.getHeight());
        int top2 = paddingBottom - (childAt3.getTop() - recyclerView.getPaddingTop());
        if (top2 > childAt2.getHeight() || i6 > 0) {
            top2 = childAt2.getHeight();
        }
        int i14 = top2 - paddingBottom;
        return (i14 <= 0 || top2 <= 0) ? f10 : f10 + ((i14 / top2) * (1.0f - f10));
    }

    public final float g(float f10) {
        float f11 = this.f3544u;
        if (f11 <= 0.0f) {
            return 0.0f;
        }
        return k9.c.j((f10 - this.f3543t) / f11, 0.0f, 1.0f);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void h() {
        this.I = null;
        k1 adapter = this.f3527d.getAdapter();
        if (!(adapter instanceof SectionIndexer)) {
            this.H = adapter;
            this.D = null;
        } else {
            this.H = adapter;
            SectionIndexer sectionIndexer = (SectionIndexer) adapter;
            this.I = sectionIndexer;
            this.D = sectionIndexer.getSections();
        }
    }

    public final boolean j() {
        if (this.K && !this.C) {
            this.C = c(1) || c(-1);
        }
        return this.K && this.C;
    }

    public final boolean k(float f10, float f11) {
        boolean z2 = this.J;
        ImageView imageView = this.f3530g;
        float f12 = this.Y;
        if (!(!z2 ? f10 > ((float) imageView.getRight()) + f12 : f10 < ((float) imageView.getLeft()) - f12)) {
            return false;
        }
        float translationY = imageView.getTranslationY();
        return ((f11 > (((float) imageView.getTop()) + translationY) ? 1 : (f11 == (((float) imageView.getTop()) + translationY) ? 0 : -1)) >= 0 && (f11 > (((float) imageView.getBottom()) + translationY) ? 1 : (f11 == (((float) imageView.getBottom()) + translationY) ? 0 : -1)) <= 0) && this.F != 0;
    }

    public final void l(Rect rect, TextView textView) {
        View view = this.f3532i;
        int paddingLeft = view.getPaddingLeft();
        Rect rect2 = this.f3524b;
        rect2.left = paddingLeft;
        rect2.top = view.getPaddingTop();
        rect2.right = view.getPaddingRight();
        rect2.bottom = view.getPaddingBottom();
        if (this.L != 0) {
            m(textView, this.f3530g, rect);
            return;
        }
        int i6 = rect2.left;
        int i10 = rect2.top;
        int i11 = rect2.right;
        Rect rect3 = this.f3526c;
        int iWidth = rect3.width();
        textView.measure(View.MeasureSpec.makeMeasureSpec(Math.max(0, (iWidth - i6) - i11), Integer.MIN_VALUE), View.MeasureSpec.makeMeasureSpec(View.MeasureSpec.getSize(Math.max(0, rect3.height())), 0));
        int iHeight = rect3.height();
        int measuredWidth = textView.getMeasuredWidth();
        int i12 = (iHeight / 10) + i10 + rect3.top;
        int measuredHeight = textView.getMeasuredHeight() + i12;
        int i13 = ((iWidth - measuredWidth) / 2) + rect3.left;
        rect.set(i13, i12, measuredWidth + i13, measuredHeight);
    }

    public final void m(View view, ImageView imageView, Rect rect) {
        int i6;
        int right;
        int left;
        boolean z2 = this.J;
        int i10 = this.f3535l;
        int i11 = this.f3534k;
        if (z2) {
            if (imageView != null) {
                i10 = i11;
            }
            i6 = i10;
            i10 = 0;
        } else {
            if (imageView != null) {
                i10 = i11;
            }
            i6 = 0;
        }
        Rect rect2 = this.f3526c;
        int iWidth = rect2.width();
        if (imageView != null) {
            iWidth = this.J ? imageView.getLeft() : iWidth - imageView.getRight();
        }
        int iMax = Math.max(0, rect2.height());
        int iMax2 = Math.max(0, (iWidth - i10) - i6);
        view.measure(View.MeasureSpec.makeMeasureSpec(iMax2, Integer.MIN_VALUE), View.MeasureSpec.makeMeasureSpec(View.MeasureSpec.getSize(iMax), 0));
        int iMin = Math.min(iMax2, view.getMeasuredWidth());
        if (this.J) {
            left = (imageView == null ? rect2.right : imageView.getLeft()) - i6;
            right = left - iMin;
        } else {
            right = (imageView == null ? rect2.left : imageView.getRight()) + i10;
            left = right + iMin;
        }
        rect.set(right, 0, left, view.getMeasuredHeight() + 0);
    }

    public final void n(int i6, int i10, int i11) {
        if (!j()) {
            t(0);
            return;
        }
        if ((c(1) || c(-1)) && this.F != 2) {
            float f10 = this.V;
            if (f10 != -1.0f) {
                u(f10);
                this.V = -1.0f;
            } else {
                u(f(i6, i10, i11));
            }
        }
        this.f3548z = true;
        if (this.F != 2) {
            t(1);
            q();
        }
    }

    public final void o() {
        if (!j()) {
            t(0);
        } else if (this.F == 1) {
            q();
        } else {
            t(1);
            q();
        }
    }

    public final boolean p(MotionEvent motionEvent) {
        Rect rect = this.f3526c;
        int i6 = rect.top;
        int i10 = rect.bottom;
        ImageView imageView = this.f3531h;
        float top = imageView.getTop();
        float bottom = imageView.getBottom();
        this.U = motionEvent.getY();
        if (!j()) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0) {
            if (actionMasked == 1) {
                if (this.O >= 0) {
                    b();
                    float fG = g(motionEvent.getY());
                    this.V = fG;
                    u(fG);
                    r(fG);
                }
                if (this.F == 2) {
                    this.f3527d.requestDisallowInterceptTouchEvent(false);
                    t(1);
                    q();
                    this.U = 0.0f;
                    return true;
                }
            } else if (actionMasked == 2) {
                if (this.O >= 0 && Math.abs(motionEvent.getY() - 0.0f) > this.P) {
                    b();
                    float f10 = this.U;
                    float f11 = i6;
                    if (f10 > f11 && f10 < i10) {
                        float f12 = f11 + top;
                        if (f10 < f12) {
                            this.U = f12;
                        } else if (f10 > bottom) {
                            this.U = bottom;
                        }
                    }
                }
                if (this.F == 2) {
                    float fG2 = g(motionEvent.getY());
                    this.V = fG2;
                    u(fG2);
                    if (this.W != 0.0f && Math.abs(this.X - this.U) <= this.W) {
                        return true;
                    }
                    this.X = this.U;
                    if (this.f3548z) {
                        r(fG2);
                    }
                    float f13 = this.U;
                    float f14 = i6;
                    if (f13 > f14 && f13 < i10) {
                        float f15 = f14 + top;
                        if (f13 < f15) {
                            this.U = f15;
                        } else if (f13 > bottom) {
                            this.U = bottom;
                        }
                    }
                    return true;
                }
            } else if (actionMasked == 3) {
                this.O = -1L;
                if (this.F == 2) {
                    t(0);
                }
                this.U = 0.0f;
            }
        } else if (k(motionEvent.getX(), motionEvent.getY())) {
            b();
            return true;
        }
        return false;
    }

    public final void q() {
        RecyclerView recyclerView = this.f3527d;
        y yVar = this.f3523a0;
        recyclerView.removeCallbacks(yVar);
        recyclerView.postDelayed(yVar, 1500L);
    }

    public final void r(float f10) {
        int iK;
        int i6;
        int positionForSection;
        this.f3548z = false;
        RecyclerView recyclerView = this.f3527d;
        int iE = e(recyclerView);
        Object[] objArr = this.D;
        int length = objArr == null ? 0 : objArr.length;
        if (objArr == null || length <= 0) {
            iK = k9.c.k((int) (iE * f10), 0, iE - 1);
            i6 = -1;
        } else {
            float f11 = length;
            int i10 = length - 1;
            int iK2 = k9.c.k((int) (f10 * f11), 0, i10);
            int positionForSection2 = this.I.getPositionForSection(iK2);
            int i11 = iK2 + 1;
            int positionForSection3 = iK2 < i10 ? this.I.getPositionForSection(i11) : iE;
            int i12 = iK2;
            if (positionForSection3 == positionForSection2) {
                positionForSection = positionForSection2;
                while (true) {
                    if (i12 <= 0) {
                        i12 = iK2;
                    } else {
                        i12--;
                        positionForSection = this.I.getPositionForSection(i12);
                        if (positionForSection == positionForSection2) {
                            if (i12 == 0) {
                                i6 = 0;
                                i12 = iK2;
                            }
                        }
                    }
                    positionForSection2 = positionForSection;
                    positionForSection = positionForSection2;
                    i6 = i12;
                }
            } else {
                positionForSection = positionForSection2;
                i6 = i12;
            }
            int i13 = i11 + 1;
            while (i13 < length && this.I.getPositionForSection(i13) == positionForSection3) {
                i13++;
                i11++;
            }
            float f12 = i12 / f11;
            float f13 = i11 / f11;
            float f14 = iE == 0 ? Float.MAX_VALUE : 0.125f / iE;
            if (i12 != iK2 || f10 - f12 >= f14) {
                positionForSection += (int) (((f10 - f12) * (positionForSection3 - positionForSection)) / (f13 - f12));
            }
            iK = k9.c.k(positionForSection, 0, iE - 1);
        }
        x1 layoutManager = recyclerView.getLayoutManager();
        if (layoutManager instanceof LinearLayoutManager) {
            ((LinearLayoutManager) layoutManager).k1(iK, 0);
        } else if (layoutManager instanceof StaggeredGridLayoutManager) {
            ((StaggeredGridLayoutManager) layoutManager).k1(iK, true);
        }
        n(recyclerView.findFirstVisibleItemPosition(), recyclerView.getChildCount(), e(recyclerView));
        this.A = i6;
        boolean zV = v(i6);
        Log.d("SeslFastScroller", "scrollTo() called transitionPreviewLayout() sectionIndex =" + i6 + ", position = " + f10);
        boolean z2 = this.G;
        if (z2 || !zV) {
            if (!z2 || zV) {
                return;
            }
            w();
            return;
        }
        AnimatorSet animatorSet = this.w;
        if (animatorSet != null) {
            animatorSet.cancel();
        }
        Animator duration = i(View.ALPHA, 1.0f, this.f3530g, this.f3531h, this.f3532i).setDuration(167L);
        AnimatorSet animatorSet2 = new AnimatorSet();
        this.w = animatorSet2;
        animatorSet2.playTogether(duration);
        this.w.setInterpolator(e.a.f9124a);
        this.w.start();
        this.G = true;
    }

    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v1, types: [boolean] */
    /* JADX WARN: Type inference failed for: r1v3 */
    public final void s(int i6) {
        x1 layoutManager = this.f3527d.getLayoutManager();
        if (i6 == 0 && layoutManager != null) {
            i6 = layoutManager.E() == 1 ? 1 : 2;
        }
        if (this.B != i6) {
            this.B = i6;
            ?? r10 = i6 == 1 ? 0 : 1;
            this.J = r10;
            int i10 = this.f3533j[r10];
            View view = this.f3532i;
            view.setBackgroundResource(i10);
            view.getBackground().setTintMode(PorterDuff.Mode.MULTIPLY);
            view.getBackground().setTint(this.S);
            x();
        }
    }

    public final void t(int i6) {
        int i10;
        this.f3527d.removeCallbacks(this.f3523a0);
        if (i6 == this.F) {
            return;
        }
        ImageView imageView = this.f3531h;
        ImageView imageView2 = this.f3530g;
        if (i6 != 0) {
            Drawable drawable = this.f3541r;
            if (i6 == 1) {
                if (drawable != null) {
                    s0.b.g(drawable, this.T);
                }
                w();
            } else if (i6 == 2) {
                if (drawable != null) {
                    s0.b.g(drawable, this.S);
                }
                v(this.A);
            }
        } else {
            this.G = false;
            this.A = -1;
            AnimatorSet animatorSet = this.w;
            if (animatorSet != null) {
                animatorSet.cancel();
                i10 = 150;
            } else {
                i10 = 0;
            }
            Animator duration = i(View.ALPHA, 0.0f, imageView2, imageView, this.f3532i, this.f3528e, this.f3529f).setDuration(i10);
            AnimatorSet animatorSet2 = new AnimatorSet();
            this.w = animatorSet2;
            animatorSet2.playTogether(duration);
            this.w.setInterpolator(f3518c0);
            this.w.start();
        }
        this.F = i6;
        boolean z2 = i6 == 2;
        imageView2.setPressed(z2);
        imageView.setPressed(z2);
    }

    /* JADX WARN: Code duplicated, block: B:4:0x000c A[PHI: r2
      0x000c: PHI (r2v6 float) = (r2v0 float), (r2v1 float) binds: [B:3:0x000a, B:6:0x0011] A[DONT_GENERATE, DONT_INLINE]] */
    public final void u(float f10) {
        Rect rect = this.f3526c;
        int i6 = rect.top;
        int i10 = rect.bottom;
        float f11 = 1.0f;
        if (f10 > 1.0f) {
            f10 = f11;
        } else {
            f11 = 0.0f;
            if (f10 < 0.0f) {
                f10 = f11;
            }
        }
        float f12 = (f10 * this.f3544u) + this.f3543t;
        ImageView imageView = this.f3530g;
        imageView.setTranslationY(f12 - (imageView.getHeight() / 2.0f));
        View view = this.f3532i;
        float height = view.getHeight() / 2.0f;
        float fJ = k9.c.j(f12, i6 + height, i10 - height) - height;
        view.setTranslationY(fJ);
        this.f3528e.setTranslationY(fJ);
        this.f3529f.setTranslationY(fJ);
    }

    public final boolean v(int i6) {
        boolean zIsEmpty;
        Object obj;
        Object[] objArr = this.D;
        String string = (objArr == null || i6 < 0 || i6 >= objArr.length || (obj = objArr[i6]) == null) ? null : obj.toString();
        boolean z2 = this.f3547y;
        TextView textView = this.f3528e;
        TextView textView2 = this.f3529f;
        if (z2) {
            textView2 = textView;
            textView = textView2;
        }
        textView.setText(string);
        Rect rect = this.f3522a;
        l(rect, textView);
        a(rect, textView);
        int i10 = this.F;
        if (i10 != 1) {
            if (i10 == 2 && textView2.getText().equals(string) && textView2.getAlpha() != 0.0f) {
                zIsEmpty = TextUtils.isEmpty(string);
            }
            return !zIsEmpty;
        }
        textView2.setText("");
        AnimatorSet animatorSet = this.f3546x;
        if (animatorSet != null) {
            animatorSet.cancel();
        }
        if (!textView2.getText().equals("")) {
            this.f3527d.performHapticFeedback(this.Z);
        }
        Animator duration = ObjectAnimator.ofFloat(textView, (Property<TextView, Float>) View.ALPHA, 1.0f).setDuration(0L);
        Animator duration2 = ObjectAnimator.ofFloat(textView2, (Property<TextView, Float>) View.ALPHA, 0.0f).setDuration(0L);
        duration2.addListener(this.f3525b0);
        int i11 = rect.left;
        View view = this.f3532i;
        rect.left = i11 - view.getPaddingLeft();
        rect.top -= view.getPaddingTop();
        rect.right = view.getPaddingRight() + rect.right;
        rect.bottom = view.getPaddingBottom() + rect.bottom;
        ObjectAnimator objectAnimatorOfPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(view, PropertyValuesHolder.ofInt(f3519d0, rect.left), PropertyValuesHolder.ofInt(f3520e0, rect.top), PropertyValuesHolder.ofInt(f0, rect.right), PropertyValuesHolder.ofInt(f3521g0, rect.bottom));
        objectAnimatorOfPropertyValuesHolder.setDuration(100L);
        AnimatorSet animatorSet2 = new AnimatorSet();
        this.f3546x = animatorSet2;
        AnimatorSet.Builder builderWith = animatorSet2.play(duration2).with(duration);
        builderWith.with(objectAnimatorOfPropertyValuesHolder);
        int width = (view.getWidth() - view.getPaddingLeft()) - view.getPaddingRight();
        int width2 = textView.getWidth();
        if (width2 > width) {
            textView.setScaleX(width / width2);
            builderWith.with(ObjectAnimator.ofFloat(textView, (Property<TextView, Float>) View.SCALE_X, 1.0f).setDuration(100L));
        } else {
            textView.setScaleX(1.0f);
        }
        int width3 = textView2.getWidth();
        if (width3 > width2) {
            builderWith.with(ObjectAnimator.ofFloat(textView2, (Property<TextView, Float>) View.SCALE_X, width2 / width3).setDuration(100L));
        }
        this.f3546x.setInterpolator(e.a.f9124a);
        this.f3546x.start();
        zIsEmpty = TextUtils.isEmpty(string);
        return !zIsEmpty;
    }

    public final void w() {
        AnimatorSet animatorSet = this.w;
        if (animatorSet != null) {
            animatorSet.cancel();
        }
        Animator duration = i(View.ALPHA, 1.0f, this.f3530g, this.f3531h).setDuration(167L);
        Animator duration2 = i(View.ALPHA, 0.0f, this.f3532i, this.f3528e, this.f3529f).setDuration(150L);
        AnimatorSet animatorSet2 = new AnimatorSet();
        this.w = animatorSet2;
        animatorSet2.playTogether(duration, duration2);
        this.w.setInterpolator(e.a.f9124a);
        this.G = false;
        this.w.start();
    }

    public final void x() {
        int i6;
        int i10;
        if (this.E) {
            return;
        }
        this.E = true;
        Rect rect = this.f3526c;
        rect.left = 0;
        rect.top = 0;
        RecyclerView recyclerView = this.f3527d;
        rect.right = recyclerView.getWidth();
        rect.bottom = recyclerView.getHeight();
        int i11 = this.M;
        if (i11 == 16777216 || i11 == 0) {
            rect.left = recyclerView.getPaddingLeft() + rect.left;
            rect.top = recyclerView.getPaddingTop() + rect.top;
            rect.right -= recyclerView.getPaddingRight();
            rect.bottom -= recyclerView.getPaddingBottom();
            if (i11 == 16777216) {
                int i12 = this.f3545v;
                if (this.B == 2) {
                    rect.right += i12;
                } else {
                    rect.left -= i12;
                }
            }
        }
        ImageView imageView = this.f3530g;
        Rect rect2 = this.f3522a;
        m(imageView, null, rect2);
        a(rect2, imageView);
        int iMax = Math.max(0, rect.width());
        int iMax2 = Math.max(0, rect.height());
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(iMax, Integer.MIN_VALUE);
        int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(View.MeasureSpec.getSize(iMax2), 0);
        ImageView imageView2 = this.f3531h;
        imageView2.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
        int i13 = this.f3542s;
        int i14 = this.f3537n;
        int i15 = this.f3536m;
        if (i13 == 1) {
            i10 = rect.top + i15 + this.f3539p;
            i6 = (rect.bottom - i14) - this.f3538o;
        } else {
            int height = imageView.getHeight() / 2;
            int i16 = rect.top + height + i15 + this.f3539p;
            i6 = ((rect.bottom - height) - i14) - this.f3538o;
            i10 = i16;
        }
        if (i6 < i10) {
            Log.e("SeslFastScroller", android.support.v4.media.e.n("Error occured during layoutTrack() because bottom[", i6, "] is less than top[", i6, "]."));
            i6 = i10;
        }
        int measuredWidth = imageView2.getMeasuredWidth();
        int width = ((imageView.getWidth() - measuredWidth) / 2) + imageView.getLeft();
        imageView2.layout(width, i10, measuredWidth + width, i6);
        z();
        this.E = false;
        TextView textView = this.f3528e;
        l(rect2, textView);
        a(rect2, textView);
        TextView textView2 = this.f3529f;
        l(rect2, textView2);
        a(rect2, textView2);
        int i17 = rect2.left;
        View view = this.f3532i;
        rect2.left = i17 - view.getPaddingLeft();
        rect2.top -= view.getPaddingTop();
        rect2.right = view.getPaddingRight() + rect2.right;
        rect2.bottom = view.getPaddingBottom() + rect2.bottom;
        a(rect2, view);
    }

    /* JADX WARN: Code duplicated, block: B:8:0x0011  */
    public final void y(int i6) {
        boolean z2;
        if (i6 > 0) {
            z2 = true;
            if (!c(1) && !c(-1)) {
                z2 = false;
            }
        } else {
            z2 = false;
        }
        if (this.C != z2) {
            this.C = z2;
            o();
        }
    }

    public final void z() {
        float top;
        float bottom;
        int i6 = this.f3542s;
        ImageView imageView = this.f3531h;
        if (i6 == 1) {
            float height = this.f3530g.getHeight() / 2.0f;
            top = imageView.getTop() + height;
            bottom = imageView.getBottom() - height;
        } else {
            top = imageView.getTop();
            bottom = imageView.getBottom();
        }
        this.f3543t = top;
        float f10 = (bottom - top) - this.f3540q;
        this.f3544u = f10;
        if (f10 < 0.0f) {
            this.f3544u = 0.0f;
        }
    }
}
