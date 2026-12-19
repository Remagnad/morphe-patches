package com.google.android.material.appbar;

import a4.v;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.animation.AnimationUtils;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.Toolbar;
import androidx.appcompat.widget.ViewStubCompat;
import c1.s;
import com.android.systemui.unfold.compat.ScreenSizeFoldProviderKt;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import f6.n;
import java.util.ArrayList;
import java.util.WeakHashMap;
import n0.g;
import q0.k;
import q0.p;
import y0.k0;
import y0.l0;
import y0.n0;
import y0.o0;
import y0.q0;
import y0.y0;
import y0.y1;

/* JADX INFO: loaded from: classes.dex */
public class CollapsingToolbarLayout extends FrameLayout {
    public static final /* synthetic */ int T = 0;
    public int A;
    public f6.e B;
    public int C;
    public int D;
    public y1 E;
    public int F;
    public boolean G;
    public int H;
    public boolean I;
    public final LinearLayout J;
    public final ViewStubCompat K;
    public final TextView L;
    public TextView M;
    public boolean N;
    public boolean O;
    public final int P;
    public float Q;
    public float R;
    public final boolean S;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f4973e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f4974h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ViewGroup f4975i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public View f4976j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public View f4977k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f4978l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f4979m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f4980n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f4981o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final Rect f4982p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final r6.d f4983q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final o6.a f4984r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f4985s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f4986t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public Drawable f4987u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public Drawable f4988v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f4989x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public ValueAnimator f4990y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public long f4991z;

    public CollapsingToolbarLayout(Context context, AttributeSet attributeSet) {
        int i6;
        ColorStateList colorStateListE;
        super(k9.a.x0(context, attributeSet, R.attr.collapsingToolbarLayoutStyle, 2132018416), attributeSet, R.attr.collapsingToolbarLayoutStyle);
        this.f4973e = true;
        this.f4982p = new Rect();
        this.A = -1;
        this.F = 0;
        this.H = 0;
        this.S = true;
        Context context2 = getContext();
        TypedArray typedArrayC0 = tm.a.c0(context2, attributeSet, d6.a.f8343i, R.attr.collapsingToolbarLayoutStyle, 2132018416, new int[0]);
        this.f4985s = typedArrayC0.getBoolean(24, false);
        boolean z2 = typedArrayC0.getBoolean(13, true);
        this.N = z2;
        boolean z3 = this.f4985s;
        if (z3 == z2 && z3) {
            this.f4985s = false;
        }
        r6.d dVar = new r6.d(this);
        this.f4983q = dVar;
        if (this.f4985s) {
            dVar.U = e6.a.f9223e;
            dVar.i(false);
            dVar.H = false;
            int i10 = typedArrayC0.getInt(4, 8388691);
            if (dVar.f21258h != i10) {
                dVar.f21258h = i10;
                dVar.i(false);
            }
            dVar.l(typedArrayC0.getInt(0, 8388627));
            int dimensionPixelSize = typedArrayC0.getDimensionPixelSize(5, 0);
            this.f4981o = dimensionPixelSize;
            this.f4980n = dimensionPixelSize;
            this.f4979m = dimensionPixelSize;
            this.f4978l = dimensionPixelSize;
        }
        this.f4984r = new o6.a(context2);
        this.P = typedArrayC0.getResourceId(14, 0);
        int resourceId = typedArrayC0.getResourceId(12, 0);
        if (typedArrayC0.hasValue(10)) {
            this.P = typedArrayC0.getResourceId(10, 0);
        }
        CharSequence text = typedArrayC0.getText(21);
        this.O = this.N && !TextUtils.isEmpty(text);
        LinearLayout linearLayout = new LinearLayout(context2);
        linearLayout.setId(R.id.collapsing_appbar_title_layout_parent);
        linearLayout.setBackgroundColor(0);
        addView(linearLayout, new FrameLayout.LayoutParams(-1, -1, 17));
        LinearLayout linearLayout2 = new LinearLayout(context2);
        this.J = linearLayout2;
        linearLayout2.setId(R.id.collapsing_appbar_title_layout);
        linearLayout2.setBackgroundColor(0);
        linearLayout2.setOrientation(1);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2, 16.0f);
        layoutParams.gravity = 16;
        int statusbarHeight = getStatusbarHeight();
        if (statusbarHeight > 0) {
            layoutParams.bottomMargin = statusbarHeight / 2;
        }
        linearLayout.addView(linearLayout2, layoutParams);
        if (this.N) {
            TextView textView = new TextView(context2);
            this.L = textView;
            textView.setId(R.id.collapsing_appbar_extended_title);
            textView.setHyphenationFrequency(1);
            linearLayout2.addView(textView);
            textView.setEllipsize(TextUtils.TruncateAt.END);
            textView.setGravity(17);
            textView.setTextAppearance(getContext(), this.P);
            int dimension = (int) getResources().getDimension(R.dimen.sesl_appbar_extended_title_padding);
            textView.setPadding(dimension, 0, dimension, 0);
            textView.setLineSpacing(getResources().getDimension(R.dimen.sesl_appbar_extended_title_extra_line_space), 1.0f);
        }
        if (this.O) {
            if (!this.N || TextUtils.isEmpty(text)) {
                this.O = false;
                TextView textView2 = this.M;
                if (textView2 != null) {
                    ((ViewGroup) textView2.getParent()).removeView(this.M);
                    this.M = null;
                }
            } else {
                this.O = true;
                TextView textView3 = this.M;
                if (textView3 == null) {
                    TextView textView4 = new TextView(getContext());
                    this.M = textView4;
                    textView4.setId(R.id.collapsing_appbar_extended_subtitle);
                    LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
                    this.M.setText(text);
                    layoutParams2.gravity = 1;
                    linearLayout2.addView(this.M, layoutParams2);
                    this.M.setSingleLine(false);
                    this.M.setMaxLines(1);
                    this.M.setEllipsize(TextUtils.TruncateAt.END);
                    this.M.setGravity(1);
                    this.M.setTextAppearance(getContext(), resourceId);
                    int dimension2 = (int) getResources().getDimension(R.dimen.sesl_appbar_extended_title_padding);
                    this.M.setPadding(dimension2, 0, dimension2, 0);
                } else {
                    textView3.setText(text);
                }
                TextView textView5 = this.L;
                if (textView5 != null) {
                    textView5.setTextSize(0, getContext().getResources().getDimensionPixelSize(R.dimen.sesl_appbar_extended_title_text_size_with_subtitle));
                }
            }
            h();
            requestLayout();
        }
        c();
        h();
        if (typedArrayC0.hasValue(8)) {
            this.f4978l = typedArrayC0.getDimensionPixelSize(8, 0);
        }
        if (typedArrayC0.hasValue(7)) {
            this.f4980n = typedArrayC0.getDimensionPixelSize(7, 0);
        }
        if (typedArrayC0.hasValue(9)) {
            this.f4979m = typedArrayC0.getDimensionPixelSize(9, 0);
        }
        if (typedArrayC0.hasValue(6)) {
            this.f4981o = typedArrayC0.getDimensionPixelSize(6, 0);
        }
        setTitle(typedArrayC0.getText(22));
        if (this.f4985s) {
            dVar.n(2132017960);
            dVar.j(2132017931);
            if (typedArrayC0.hasValue(10)) {
                dVar.n(typedArrayC0.getResourceId(10, 0));
            }
            if (typedArrayC0.hasValue(1)) {
                dVar.j(typedArrayC0.getResourceId(1, 0));
            }
            if (typedArrayC0.hasValue(26)) {
                int i11 = typedArrayC0.getInt(26, -1);
                setTitleEllipsize(i11 != 0 ? i11 != 1 ? i11 != 3 ? TextUtils.TruncateAt.END : TextUtils.TruncateAt.MARQUEE : TextUtils.TruncateAt.MIDDLE : TextUtils.TruncateAt.START);
            }
            if (typedArrayC0.hasValue(11) && dVar.f21266l != (colorStateListE = k9.a.E(context2, typedArrayC0, 11))) {
                dVar.f21266l = colorStateListE;
                dVar.i(false);
            }
            if (typedArrayC0.hasValue(2)) {
                dVar.k(k9.a.E(context2, typedArrayC0, 2));
            }
        }
        this.A = typedArrayC0.getDimensionPixelSize(19, -1);
        if (typedArrayC0.hasValue(17) && (i6 = typedArrayC0.getInt(17, 1)) != dVar.f21267l0) {
            dVar.f21267l0 = i6;
            Bitmap bitmap = dVar.I;
            if (bitmap != null) {
                bitmap.recycle();
                dVar.I = null;
            }
            dVar.i(false);
        }
        if (typedArrayC0.hasValue(25)) {
            dVar.T = AnimationUtils.loadInterpolator(context2, typedArrayC0.getResourceId(25, 0));
            dVar.i(false);
        }
        this.f4991z = typedArrayC0.getInt(18, ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP);
        setContentScrim(typedArrayC0.getDrawable(3));
        setStatusBarScrim(typedArrayC0.getDrawable(20));
        this.f4974h = typedArrayC0.getResourceId(27, -1);
        this.G = typedArrayC0.getBoolean(16, false);
        this.I = typedArrayC0.getBoolean(15, false);
        typedArrayC0.recycle();
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(d.a.f8214j);
        if (!typedArrayObtainStyledAttributes.getBoolean(147, false)) {
            LayoutInflater.from(context2).inflate(R.layout.sesl_material_action_mode_view_stub, (ViewGroup) this, true);
            this.K = (ViewStubCompat) findViewById(R.id.action_mode_bar_stub);
        }
        typedArrayObtainStyledAttributes.recycle();
        setWillNotDraw(false);
        j4.c cVar = new j4.c(25, this);
        WeakHashMap weakHashMap = y0.f25901a;
        q0.u(this, cVar);
    }

    public static n b(View view) {
        n nVar = (n) view.getTag(R.id.view_offset_helper);
        if (nVar != null) {
            return nVar;
        }
        n nVar2 = new n(view);
        view.setTag(R.id.view_offset_helper, nVar2);
        return nVar2;
    }

    private int getStatusbarHeight() {
        int identifier = getResources().getIdentifier("status_bar_height", "dimen", "android");
        if (identifier > 0) {
            return getResources().getDimensionPixelOffset(identifier);
        }
        return 0;
    }

    public final void a() {
        if (this.f4973e) {
            ViewGroup viewGroup = null;
            this.f4975i = null;
            this.f4976j = null;
            int i6 = this.f4974h;
            if (i6 != -1) {
                ViewGroup viewGroup2 = (ViewGroup) findViewById(i6);
                this.f4975i = viewGroup2;
                if (viewGroup2 != null) {
                    ViewParent parent = viewGroup2.getParent();
                    View view = viewGroup2;
                    while (parent != this && parent != null) {
                        if (parent instanceof View) {
                            view = (View) parent;
                        }
                        parent = parent.getParent();
                        view = view;
                    }
                    this.f4976j = view;
                }
            }
            if (this.f4975i == null) {
                int childCount = getChildCount();
                for (int i10 = 0; i10 < childCount; i10++) {
                    View childAt = getChildAt(i10);
                    if ((childAt instanceof Toolbar) || (childAt instanceof android.widget.Toolbar)) {
                        viewGroup = (ViewGroup) childAt;
                        break;
                    }
                }
                this.f4975i = viewGroup;
                ViewStubCompat viewStubCompat = this.K;
                if (viewStubCompat != null) {
                    viewStubCompat.bringToFront();
                    viewStubCompat.invalidate();
                }
            }
            d();
            this.f4973e = false;
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public final void addView(View view, ViewGroup.LayoutParams layoutParams) {
        f6.d dVar;
        super.addView(view, layoutParams);
        if (this.N && (dVar = (f6.d) view.getLayoutParams()) != null && dVar.f10343c) {
            TextView textView = this.L;
            LinearLayout linearLayout = this.J;
            if (textView != null && textView.getParent() == linearLayout) {
                linearLayout.removeView(textView);
            }
            TextView textView2 = this.M;
            if (textView2 != null && textView2.getParent() == linearLayout) {
                linearLayout.removeView(this.M);
            }
            if (view.getParent() != null) {
                ((ViewGroup) view.getParent()).removeView(view);
            }
            linearLayout.addView(view, layoutParams);
        }
    }

    public final void c() {
        if (!(getParent() instanceof AppBarLayout)) {
            this.Q = getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_height_with_padding);
            return;
        }
        AppBarLayout appBarLayout = (AppBarLayout) getParent();
        if (appBarLayout.J) {
            this.Q = appBarLayout.g();
        } else {
            this.Q = getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_height_with_padding);
        }
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof f6.d;
    }

    public final void d() {
        View view;
        if (!this.f4985s && (view = this.f4977k) != null) {
            ViewParent parent = view.getParent();
            if (parent instanceof ViewGroup) {
                ((ViewGroup) parent).removeView(this.f4977k);
            }
        }
        if (!this.f4985s || this.f4975i == null) {
            return;
        }
        if (this.f4977k == null) {
            this.f4977k = new View(getContext());
        }
        if (this.f4977k.getParent() == null) {
            this.f4975i.addView(this.f4977k, -1, -1);
        }
    }

    /* JADX WARN: Code duplicated, block: B:27:0x005e  */
    @Override // android.view.View
    public final void draw(Canvas canvas) {
        Drawable drawable;
        super.draw(canvas);
        a();
        if (this.f4975i == null && (drawable = this.f4987u) != null && this.w > 0) {
            drawable.mutate().setAlpha(this.w);
            this.f4987u.draw(canvas);
        }
        if (this.f4985s && this.f4986t) {
            ViewGroup viewGroup = this.f4975i;
            r6.d dVar = this.f4983q;
            if (viewGroup == null || this.f4987u == null || this.w <= 0) {
                dVar.d(canvas);
            } else {
                if (!(this.D == 1) || dVar.f21247b >= dVar.f21251d) {
                    dVar.d(canvas);
                } else {
                    int iSave = canvas.save();
                    canvas.clipRect(this.f4987u.getBounds(), Region.Op.DIFFERENCE);
                    dVar.d(canvas);
                    canvas.restoreToCount(iSave);
                }
            }
        }
        if (this.f4988v == null || this.w <= 0) {
            return;
        }
        y1 y1Var = this.E;
        int iD = y1Var != null ? y1Var.d() : 0;
        if (iD > 0) {
            this.f4988v.setBounds(0, -this.C, getWidth(), iD - this.C);
            this.f4988v.mutate().setAlpha(this.w);
            this.f4988v.draw(canvas);
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x001d  */
    /* JADX WARN: Code duplicated, block: B:19:0x0029  */
    /* JADX WARN: Code duplicated, block: B:20:0x002b  */
    /* JADX WARN: Code duplicated, block: B:27:0x004d  */
    /* JADX WARN: Code restructure failed: missing block: B:14:0x0018, code lost:
    
        r3 = true;
     */
    @Override // android.view.ViewGroup
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final boolean drawChild(Canvas canvas, View view, long j10) {
        boolean z2;
        boolean z3;
        int height;
        boolean z9;
        Drawable drawable = this.f4987u;
        if (drawable == null || this.w <= 0) {
            z2 = false;
        } else if ((r3 = this.f4976j) != null) {
            z3 = false;
            if (z3) {
                int width = getWidth();
                height = getHeight();
                if (this.D == 1) {
                    z9 = true;
                } else {
                    z9 = false;
                }
                if (z9 && view != null && this.f4985s) {
                    height = view.getBottom();
                }
                drawable.setBounds(0, 0, width, height);
                this.f4987u.mutate().setAlpha(this.w);
                this.f4987u.draw(canvas);
                z2 = true;
            } else {
                z2 = false;
            }
        } else {
            z3 = false;
            if (z3) {
                int width2 = getWidth();
                height = getHeight();
                if (this.D == 1) {
                    z9 = true;
                } else {
                    z9 = false;
                }
                if (z9) {
                    height = view.getBottom();
                }
                drawable.setBounds(0, 0, width2, height);
                this.f4987u.mutate().setAlpha(this.w);
                this.f4987u.draw(canvas);
                z2 = true;
            } else {
                z2 = false;
            }
        }
        return super.drawChild(canvas, view, j10) || z2;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        int[] drawableState = getDrawableState();
        Drawable drawable = this.f4988v;
        boolean zR = false;
        if (drawable != null && drawable.isStateful()) {
            zR = false | drawable.setState(drawableState);
        }
        Drawable drawable2 = this.f4987u;
        if (drawable2 != null && drawable2.isStateful()) {
            zR |= drawable2.setState(drawableState);
        }
        r6.d dVar = this.f4983q;
        if (dVar != null) {
            zR |= dVar.r(drawableState);
        }
        if (zR) {
            invalidate();
        }
    }

    public final void e() {
        if (this.f4987u == null && this.f4988v == null) {
            return;
        }
        setScrimsShown(getHeight() + this.C < getScrimVisibleHeightTrigger());
    }

    public final void f(int i6, int i10, int i11, int i12, boolean z2) {
        View view;
        int titleMarginBottom;
        int titleMarginStart;
        int titleMarginEnd;
        int titleMarginTop;
        if (!this.f4985s || (view = this.f4977k) == null) {
            return;
        }
        WeakHashMap weakHashMap = y0.f25901a;
        boolean z3 = false;
        boolean z9 = n0.b(view) && this.f4977k.getVisibility() == 0;
        this.f4986t = z9;
        if (z9 || z2) {
            boolean z10 = l0.d(this) == 1;
            View view2 = this.f4976j;
            if (view2 == null) {
                view2 = this.f4975i;
            }
            int height = ((getHeight() - b(view2).f10370b) - view2.getHeight()) - ((FrameLayout.LayoutParams) ((f6.d) view2.getLayoutParams())).bottomMargin;
            View view3 = this.f4977k;
            Rect rect = this.f4982p;
            r6.e.a(this, view3, rect);
            ViewGroup viewGroup = this.f4975i;
            if (viewGroup instanceof Toolbar) {
                Toolbar toolbar = (Toolbar) viewGroup;
                titleMarginStart = toolbar.getTitleMarginStart();
                titleMarginEnd = toolbar.getTitleMarginEnd();
                titleMarginTop = toolbar.getTitleMarginTop();
                titleMarginBottom = toolbar.getTitleMarginBottom();
            } else if (viewGroup instanceof android.widget.Toolbar) {
                android.widget.Toolbar toolbar2 = (android.widget.Toolbar) viewGroup;
                titleMarginStart = toolbar2.getTitleMarginStart();
                titleMarginEnd = toolbar2.getTitleMarginEnd();
                titleMarginTop = toolbar2.getTitleMarginTop();
                titleMarginBottom = toolbar2.getTitleMarginBottom();
            } else {
                titleMarginBottom = 0;
                titleMarginStart = 0;
                titleMarginEnd = 0;
                titleMarginTop = 0;
            }
            int i13 = rect.left + (z10 ? titleMarginEnd : titleMarginStart);
            int i14 = rect.top + height + titleMarginTop;
            int i15 = rect.right;
            if (!z10) {
                titleMarginStart = titleMarginEnd;
            }
            int i16 = i15 - titleMarginStart;
            int i17 = (rect.bottom + height) - titleMarginBottom;
            r6.d dVar = this.f4983q;
            Rect rect2 = dVar.f21255f;
            if (!(rect2.left == i13 && rect2.top == i14 && rect2.right == i16 && rect2.bottom == i17)) {
                rect2.set(i13, i14, i16, i17);
                dVar.Q = true;
            }
            int i18 = z10 ? this.f4980n : this.f4978l;
            int i19 = rect.top + this.f4979m;
            int i20 = (i11 - i6) - (z10 ? this.f4978l : this.f4980n);
            int i21 = (i12 - i10) - this.f4981o;
            Rect rect3 = dVar.f21253e;
            if (rect3.left == i18 && rect3.top == i19 && rect3.right == i20 && rect3.bottom == i21) {
                z3 = true;
            }
            if (!z3) {
                rect3.set(i18, i19, i20, i21);
                dVar.Q = true;
            }
            dVar.i(z2);
        }
    }

    public final void g() {
        CharSequence title;
        if (this.f4975i != null && this.f4985s && TextUtils.isEmpty(this.f4983q.E)) {
            ViewGroup viewGroup = this.f4975i;
            if (viewGroup instanceof Toolbar) {
                title = ((Toolbar) viewGroup).getTitle();
            } else {
                title = viewGroup instanceof android.widget.Toolbar ? ((android.widget.Toolbar) viewGroup).getTitle() : null;
            }
            setTitle(title);
        }
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new f6.d();
    }

    public int getCollapsedTitleGravity() {
        if (this.f4985s) {
            return this.f4983q.f21260i;
        }
        return 0;
    }

    public Typeface getCollapsedTitleTypeface() {
        Typeface typeface;
        return (!this.f4985s || (typeface = this.f4983q.f21279u) == null) ? Typeface.DEFAULT : typeface;
    }

    public Drawable getContentScrim() {
        return this.f4987u;
    }

    public int getExpandedTitleGravity() {
        if (this.N) {
            return this.L.getGravity();
        }
        if (this.f4985s) {
            return this.f4983q.f21258h;
        }
        return 0;
    }

    public int getExpandedTitleMarginBottom() {
        return this.f4981o;
    }

    public int getExpandedTitleMarginEnd() {
        return this.f4980n;
    }

    public int getExpandedTitleMarginStart() {
        return this.f4978l;
    }

    public int getExpandedTitleMarginTop() {
        return this.f4979m;
    }

    public Typeface getExpandedTitleTypeface() {
        Typeface typeface;
        if (this.N) {
            return this.L.getTypeface();
        }
        return (!this.f4985s || (typeface = this.f4983q.f21281x) == null) ? Typeface.DEFAULT : typeface;
    }

    public int getHyphenationFrequency() {
        return this.f4983q.f21273o0;
    }

    public int getLineCount() {
        StaticLayout staticLayout = this.f4983q.f21257g0;
        if (staticLayout != null) {
            return staticLayout.getLineCount();
        }
        return 0;
    }

    public float getLineSpacingAdd() {
        return this.f4983q.f21257g0.getSpacingAdd();
    }

    public float getLineSpacingMultiplier() {
        return this.f4983q.f21257g0.getSpacingMultiplier();
    }

    public int getMaxLines() {
        return this.f4983q.f21267l0;
    }

    public int getScrimAlpha() {
        return this.w;
    }

    public long getScrimAnimationDuration() {
        return this.f4991z;
    }

    public int getScrimVisibleHeightTrigger() {
        int i6 = this.A;
        if (i6 >= 0) {
            return i6 + this.F + this.H;
        }
        y1 y1Var = this.E;
        int iD = y1Var != null ? y1Var.d() : 0;
        WeakHashMap weakHashMap = y0.f25901a;
        int iD2 = k0.d(this);
        return iD2 > 0 ? Math.min((iD2 * 2) + iD, getHeight()) : getHeight() / 3;
    }

    public Drawable getStatusBarScrim() {
        return this.f4988v;
    }

    public CharSequence getSubTitle() {
        TextView textView = this.M;
        if (textView != null) {
            return textView.getText();
        }
        return null;
    }

    public CharSequence getTitle() {
        return this.f4985s ? this.f4983q.E : this.L.getText();
    }

    public int getTitleCollapseMode() {
        return this.D;
    }

    public TimeInterpolator getTitlePositionInterpolator() {
        return this.f4983q.T;
    }

    public TextUtils.TruncateAt getTitleTextEllipsize() {
        return this.f4983q.D;
    }

    public final void h() {
        LinearLayout linearLayout = this.J;
        Resources resources = getResources();
        ThreadLocal threadLocal = p.f20480a;
        this.R = k.a(resources, R.dimen.sesl_appbar_height_proportion);
        if (this.N) {
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(this.P, d.a.f8229z);
            TypedValue typedValuePeekValue = typedArrayObtainStyledAttributes.peekValue(0);
            if (typedValuePeekValue == null) {
                Log.i("Sesl_CTL", "ExtendTitleAppearance value is null");
                typedArrayObtainStyledAttributes.recycle();
                return;
            }
            float fComplexToFloat = TypedValue.complexToFloat(typedValuePeekValue.data);
            float fMin = Math.min(resources.getConfiguration().fontScale, 1.0f);
            typedArrayObtainStyledAttributes.recycle();
            Log.i("Sesl_CTL", "updateTitleLayout : context : " + getContext() + ", textSize : " + fComplexToFloat + ", fontScale : " + fMin + ", mSubTitleEnabled : " + this.O);
            boolean z2 = this.O;
            TextView textView = this.L;
            if (z2) {
                textView.setTextSize(0, resources.getDimensionPixelSize(R.dimen.sesl_appbar_extended_title_text_size_with_subtitle));
                TextView textView2 = this.M;
                if (textView2 != null) {
                    textView2.setTextSize(0, resources.getDimensionPixelSize(R.dimen.sesl_appbar_extended_subtitle_text_size));
                }
            } else {
                textView.setTextSize(1, fComplexToFloat * fMin);
            }
            if (Math.abs(this.R - 0.3f) >= 1.0E-5f || !this.O) {
                textView.setSingleLine(false);
                textView.setMaxLines(2);
            } else {
                textView.setSingleLine(true);
                textView.setMaxLines(1);
            }
            int maxLines = textView.getMaxLines();
            if (zl.b.I() >= 120000) {
                if (maxLines <= 1) {
                    textView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
                    s.h(textView, 0);
                    textView.setTextSize(0, resources.getDimensionPixelSize(R.dimen.sesl_appbar_extended_title_text_size_with_subtitle));
                    return;
                }
                try {
                    int statusbarHeight = getStatusbarHeight();
                    LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) linearLayout.getLayoutParams();
                    if (this.O && statusbarHeight > 0) {
                        layoutParams.bottomMargin = ((statusbarHeight / statusbarHeight) / 2) + getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_top_padding);
                    } else if (statusbarHeight > 0) {
                        layoutParams.bottomMargin = statusbarHeight / 2;
                    }
                    linearLayout.setLayoutParams(layoutParams);
                } catch (Exception e3) {
                    Log.e("Sesl_CTL", Log.getStackTraceString(e3));
                }
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        ViewParent parent = getParent();
        if (parent instanceof AppBarLayout) {
            AppBarLayout appBarLayout = (AppBarLayout) parent;
            if (this.D == 1) {
                appBarLayout.setLiftOnScroll(false);
            }
            WeakHashMap weakHashMap = y0.f25901a;
            setFitsSystemWindows(k0.b(appBarLayout));
            if (this.B == null) {
                this.B = new f6.e(this);
            }
            appBarLayout.b(this.B);
            o0.c(this);
        }
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        if (this.f4985s) {
            this.f4983q.h(configuration);
        }
        Resources resources = getResources();
        ThreadLocal threadLocal = p.f20480a;
        this.R = k.a(resources, R.dimen.sesl_appbar_height_proportion);
        c();
        h();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        ArrayList arrayList;
        ViewParent parent = getParent();
        f6.e eVar = this.B;
        if (eVar != null && (parent instanceof AppBarLayout) && (arrayList = ((AppBarLayout) parent).f4948n) != null) {
            arrayList.remove(eVar);
        }
        super.onDetachedFromWindow();
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        y1 y1Var = this.E;
        if (y1Var != null) {
            int iD = y1Var.d();
            int childCount = getChildCount();
            for (int i13 = 0; i13 < childCount; i13++) {
                View childAt = getChildAt(i13);
                WeakHashMap weakHashMap = y0.f25901a;
                if (!k0.b(childAt) && childAt.getTop() < iD) {
                    childAt.offsetTopAndBottom(iD);
                }
            }
        }
        int childCount2 = getChildCount();
        for (int i14 = 0; i14 < childCount2; i14++) {
            n nVarB = b(getChildAt(i14));
            View view = nVarB.f10369a;
            nVarB.f10370b = view.getTop();
            nVarB.f10371c = view.getLeft();
        }
        f(i6, i10, i11, i12, false);
        g();
        e();
        int childCount3 = getChildCount();
        for (int i15 = 0; i15 < childCount3; i15++) {
            b(getChildAt(i15)).a();
        }
    }

    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        int measuredHeight;
        int measuredHeight2;
        a();
        super.onMeasure(i6, i10);
        int mode = View.MeasureSpec.getMode(i10);
        y1 y1Var = this.E;
        int iD = y1Var != null ? y1Var.d() : 0;
        if ((mode == 0 || this.G) && iD > 0) {
            this.F = iD;
            super.onMeasure(i6, View.MeasureSpec.makeMeasureSpec(getMeasuredHeight() + iD, 1073741824));
        }
        if (this.I && this.f4985s) {
            r6.d dVar = this.f4983q;
            if (dVar.f21267l0 > 1) {
                g();
                f(0, 0, getMeasuredWidth(), getMeasuredHeight(), true);
                int i11 = dVar.f21270n;
                if (i11 > 1) {
                    TextPaint textPaint = dVar.S;
                    textPaint.setTextSize(dVar.f21262j);
                    textPaint.setTypeface(dVar.f21281x);
                    textPaint.setLetterSpacing(dVar.f21254e0);
                    this.H = (i11 - 1) * Math.round(textPaint.descent() + (-textPaint.ascent()));
                    super.onMeasure(i6, View.MeasureSpec.makeMeasureSpec(getMeasuredHeight() + this.H, 1073741824));
                }
            }
        }
        ViewGroup viewGroup = this.f4975i;
        if (viewGroup != null) {
            View view = this.f4976j;
            if (view == null || view == this) {
                ViewGroup.LayoutParams layoutParams = viewGroup.getLayoutParams();
                if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                    measuredHeight = viewGroup.getMeasuredHeight() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin;
                } else {
                    measuredHeight = viewGroup.getMeasuredHeight();
                }
                setMinimumHeight(measuredHeight);
                return;
            }
            ViewGroup.LayoutParams layoutParams2 = view.getLayoutParams();
            if (layoutParams2 instanceof ViewGroup.MarginLayoutParams) {
                ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams) layoutParams2;
                measuredHeight2 = view.getMeasuredHeight() + marginLayoutParams2.topMargin + marginLayoutParams2.bottomMargin;
            } else {
                measuredHeight2 = view.getMeasuredHeight();
            }
            setMinimumHeight(measuredHeight2);
        }
    }

    @Override // android.view.View
    public final void onSizeChanged(int i6, int i10, int i11, int i12) {
        super.onSizeChanged(i6, i10, i11, i12);
        Drawable drawable = this.f4987u;
        if (drawable != null) {
            ViewGroup viewGroup = this.f4975i;
            if ((this.D == 1) && viewGroup != null && this.f4985s) {
                i10 = viewGroup.getBottom();
            }
            drawable.setBounds(0, 0, i6, i10);
        }
    }

    public void setCollapsedTitleGravity(int i6) {
        if (this.f4985s) {
            this.f4983q.l(i6);
        }
    }

    public void setCollapsedTitleTextAppearance(int i6) {
        if (this.f4985s) {
            this.f4983q.j(i6);
        }
    }

    public void setCollapsedTitleTextColor(int i6) {
        setCollapsedTitleTextColor(ColorStateList.valueOf(i6));
    }

    public void setCollapsedTitleTypeface(Typeface typeface) {
        if (this.f4985s) {
            r6.d dVar = this.f4983q;
            if (dVar.m(typeface)) {
                dVar.i(false);
            }
        }
    }

    public void setContentScrim(Drawable drawable) {
        Drawable drawable2 = this.f4987u;
        if (drawable2 != drawable) {
            if (drawable2 != null) {
                drawable2.setCallback(null);
            }
            Drawable drawableMutate = drawable != null ? drawable.mutate() : null;
            this.f4987u = drawableMutate;
            if (drawableMutate != null) {
                drawableMutate.setBounds(0, 0, getWidth(), getHeight());
                this.f4987u.setCallback(this);
                this.f4987u.setAlpha(this.w);
            }
            WeakHashMap weakHashMap = y0.f25901a;
            k0.k(this);
        }
    }

    public void setContentScrimColor(int i6) {
        setContentScrim(new ColorDrawable(i6));
    }

    public void setContentScrimResource(int i6) {
        Context context = getContext();
        Object obj = g.f17990a;
        setContentScrim(o0.b.b(context, i6));
    }

    public void setExpandedTitleColor(int i6) {
        setExpandedTitleTextColor(ColorStateList.valueOf(i6));
    }

    public void setExpandedTitleGravity(int i6) {
        if (this.N) {
            this.L.setGravity(i6);
            return;
        }
        if (this.f4985s) {
            r6.d dVar = this.f4983q;
            if (dVar.f21258h != i6) {
                dVar.f21258h = i6;
                dVar.i(false);
            }
        }
    }

    public void setExpandedTitleMarginBottom(int i6) {
        this.f4981o = i6;
        requestLayout();
    }

    public void setExpandedTitleMarginEnd(int i6) {
        this.f4980n = i6;
        requestLayout();
    }

    public void setExpandedTitleMarginStart(int i6) {
        this.f4978l = i6;
        requestLayout();
    }

    public void setExpandedTitleMarginTop(int i6) {
        this.f4979m = i6;
        requestLayout();
    }

    public void setExpandedTitleTextAppearance(int i6) {
        if (this.N) {
            this.L.setTextAppearance(getContext(), i6);
        } else if (this.f4985s) {
            this.f4983q.n(i6);
        }
    }

    public void setExpandedTitleTextColor(ColorStateList colorStateList) {
        if (this.N) {
            this.L.setTextColor(colorStateList);
            return;
        }
        if (this.f4985s) {
            r6.d dVar = this.f4983q;
            if (dVar.f21266l != colorStateList) {
                dVar.f21266l = colorStateList;
                dVar.i(false);
            }
        }
    }

    public void setExpandedTitleTypeface(Typeface typeface) {
        if (this.N) {
            this.L.setTypeface(typeface);
        } else if (this.f4985s) {
            r6.d dVar = this.f4983q;
            if (dVar.o(typeface)) {
                dVar.i(false);
            }
        }
    }

    public void setExtraMultilineHeightEnabled(boolean z2) {
        this.I = z2;
    }

    public void setForceApplySystemWindowInsetTop(boolean z2) {
        this.G = z2;
    }

    public void setHyphenationFrequency(int i6) {
        this.f4983q.f21273o0 = i6;
    }

    public void setLineSpacingAdd(float f10) {
        this.f4983q.f21269m0 = f10;
    }

    public void setLineSpacingMultiplier(float f10) {
        this.f4983q.f21271n0 = f10;
    }

    public void setMaxLines(int i6) {
        r6.d dVar = this.f4983q;
        if (i6 != dVar.f21267l0) {
            dVar.f21267l0 = i6;
            Bitmap bitmap = dVar.I;
            if (bitmap != null) {
                bitmap.recycle();
                dVar.I = null;
            }
            dVar.i(false);
        }
    }

    public void setRtlTextDirectionHeuristicsEnabled(boolean z2) {
        this.f4983q.H = z2;
    }

    public void setScrimAlpha(int i6) {
        ViewGroup viewGroup;
        if (i6 != this.w) {
            if (this.f4987u != null && (viewGroup = this.f4975i) != null) {
                WeakHashMap weakHashMap = y0.f25901a;
                k0.k(viewGroup);
            }
            this.w = i6;
            WeakHashMap weakHashMap2 = y0.f25901a;
            k0.k(this);
        }
    }

    public void setScrimAnimationDuration(long j10) {
        this.f4991z = j10;
    }

    public void setScrimVisibleHeightTrigger(int i6) {
        if (this.A != i6) {
            this.A = i6;
            e();
        }
    }

    public void setScrimsShown(boolean z2) {
        WeakHashMap weakHashMap = y0.f25901a;
        boolean z3 = n0.c(this) && !isInEditMode();
        if (this.f4989x != z2) {
            int i6 = ScoverState.TYPE_NFC_SMART_COVER;
            if (z3) {
                if (!z2) {
                    i6 = 0;
                }
                a();
                ValueAnimator valueAnimator = this.f4990y;
                if (valueAnimator == null) {
                    ValueAnimator valueAnimator2 = new ValueAnimator();
                    this.f4990y = valueAnimator2;
                    valueAnimator2.setInterpolator(i6 > this.w ? e6.a.f9221c : e6.a.f9222d);
                    this.f4990y.addUpdateListener(new v(2, this));
                } else if (valueAnimator.isRunning()) {
                    this.f4990y.cancel();
                }
                this.f4990y.setDuration(this.f4991z);
                this.f4990y.setIntValues(this.w, i6);
                this.f4990y.start();
            } else {
                setScrimAlpha(z2 ? 255 : 0);
            }
            this.f4989x = z2;
        }
    }

    public void setStaticLayoutBuilderConfigurer(f6.f fVar) {
        r6.d dVar = this.f4983q;
        if (fVar != null) {
            dVar.i(true);
        } else {
            dVar.getClass();
        }
    }

    public void setStatusBarScrim(Drawable drawable) {
        Drawable drawable2 = this.f4988v;
        if (drawable2 != drawable) {
            if (drawable2 != null) {
                drawable2.setCallback(null);
            }
            Drawable drawableMutate = drawable != null ? drawable.mutate() : null;
            this.f4988v = drawableMutate;
            if (drawableMutate != null) {
                if (drawableMutate.isStateful()) {
                    this.f4988v.setState(getDrawableState());
                }
                Drawable drawable3 = this.f4988v;
                WeakHashMap weakHashMap = y0.f25901a;
                s0.c.b(drawable3, l0.d(this));
                this.f4988v.setVisible(getVisibility() == 0, false);
                this.f4988v.setCallback(this);
                this.f4988v.setAlpha(this.w);
            }
            WeakHashMap weakHashMap2 = y0.f25901a;
            k0.k(this);
        }
    }

    public void setStatusBarScrimColor(int i6) {
        setStatusBarScrim(new ColorDrawable(i6));
    }

    public void setStatusBarScrimResource(int i6) {
        Context context = getContext();
        Object obj = g.f17990a;
        setStatusBarScrim(o0.b.b(context, i6));
    }

    public void setTitle(CharSequence charSequence) {
        if (this.f4985s) {
            r6.d dVar = this.f4983q;
            if (charSequence == null || !TextUtils.equals(dVar.E, charSequence)) {
                dVar.E = charSequence;
                dVar.F = null;
                Bitmap bitmap = dVar.I;
                if (bitmap != null) {
                    bitmap.recycle();
                    dVar.I = null;
                }
                dVar.i(false);
            }
            setContentDescription(getTitle());
        } else {
            TextView textView = this.L;
            if (textView != null) {
                textView.setText(charSequence);
            }
        }
        h();
    }

    public void setTitleCollapseMode(int i6) {
        this.D = i6;
        boolean z2 = i6 == 1;
        this.f4983q.f21249c = z2;
        ViewParent parent = getParent();
        if (parent instanceof AppBarLayout) {
            AppBarLayout appBarLayout = (AppBarLayout) parent;
            if (this.D == 1) {
                appBarLayout.setLiftOnScroll(false);
            }
        }
        if (z2 && this.f4987u == null) {
            float dimension = getResources().getDimension(R.dimen.sesl_appbar_elevation);
            o6.a aVar = this.f4984r;
            setContentScrimColor(aVar.a(dimension, aVar.f18599d));
        }
    }

    public void setTitleEllipsize(TextUtils.TruncateAt truncateAt) {
        r6.d dVar = this.f4983q;
        dVar.D = truncateAt;
        dVar.i(false);
    }

    public void setTitleEnabled(boolean z2) {
        TextView textView = this.L;
        if (!z2) {
            this.N = false;
            this.f4985s = false;
        } else if (textView != null) {
            this.N = true;
        } else {
            this.N = false;
        }
        if (!z2 && !this.N && textView != null) {
            textView.setVisibility(4);
        }
        if (z2 && this.f4985s) {
            d();
            requestLayout();
        }
    }

    public void setTitlePositionInterpolator(TimeInterpolator timeInterpolator) {
        r6.d dVar = this.f4983q;
        dVar.T = timeInterpolator;
        dVar.i(false);
    }

    @Override // android.view.View
    public void setVisibility(int i6) {
        super.setVisibility(i6);
        boolean z2 = i6 == 0;
        Drawable drawable = this.f4988v;
        if (drawable != null && drawable.isVisible() != z2) {
            this.f4988v.setVisible(z2, false);
        }
        Drawable drawable2 = this.f4987u;
        if (drawable2 == null || drawable2.isVisible() == z2) {
            return;
        }
        this.f4987u.setVisible(z2, false);
    }

    @Override // android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f4987u || drawable == this.f4988v;
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public final FrameLayout.LayoutParams generateDefaultLayoutParams() {
        return new f6.d();
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public final FrameLayout.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new f6.d(getContext(), attributeSet);
    }

    public void setCollapsedTitleTextColor(ColorStateList colorStateList) {
        if (this.f4985s) {
            this.f4983q.k(colorStateList);
        }
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new f6.d(layoutParams);
    }
}
