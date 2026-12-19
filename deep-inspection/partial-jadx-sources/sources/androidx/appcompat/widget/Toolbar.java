package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.Gravity;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.TextView;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class Toolbar extends ViewGroup implements y0.k {

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public static final /* synthetic */ int f914h0 = 0;
    public int A;
    public int B;
    public final int C;
    public CharSequence D;
    public CharSequence E;
    public ColorStateList F;
    public ColorStateList G;
    public boolean H;
    public boolean I;
    public final ArrayList J;
    public final ArrayList K;
    public final int[] L;
    public final y0.o M;
    public ArrayList N;
    public q4 O;
    public final j4.c P;
    public s4 Q;
    public n R;
    public o4 S;
    public k.y T;
    public k.j U;
    public boolean V;
    public OnBackInvokedCallback W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public OnBackInvokedDispatcher f915a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public boolean f916b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final androidx.activity.e f917c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final CharSequence f918d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ActionMenuView f919e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public Drawable f920e0;
    public final int f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public l4 f921g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AppCompatTextView f922h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public AppCompatTextView f923i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public AppCompatImageButton f924j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public AppCompatImageView f925k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Drawable f926l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public CharSequence f927m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public AppCompatImageButton f928n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public View f929o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Context f930p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f931q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f932r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f933s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f934t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f935u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f936v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f937x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f938y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public j2 f939z;

    public Toolbar(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.toolbarStyle);
        this.C = 8388627;
        this.J = new ArrayList();
        this.K = new ArrayList();
        this.L = new int[2];
        this.M = new y0.o(new m4(this, 0));
        this.N = new ArrayList();
        this.P = new j4.c(5, this);
        this.f917c0 = new androidx.activity.e(6, this);
        this.f0 = -1;
        Context context2 = getContext();
        int[] iArr = d.a.A;
        x2 x2VarM = x2.m(context2, attributeSet, iArr, R.attr.toolbarStyle);
        TypedArray typedArray = x2VarM.f1357b;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.v0.c(this, context, iArr, attributeSet, typedArray, R.attr.toolbarStyle, 0);
        this.f932r = x2VarM.i(29, 0);
        this.f933s = x2VarM.i(20, 0);
        TypedArray typedArray2 = x2VarM.f1357b;
        this.C = typedArray2.getInteger(0, 8388627);
        this.f934t = typedArray2.getInteger(3, 48);
        Drawable drawableE = x2VarM.e(2);
        this.f918d0 = x2VarM.k(31);
        setBackground(drawableE);
        int iC = x2VarM.c(23, 0);
        this.f938y = iC;
        this.f937x = iC;
        this.w = iC;
        this.f936v = iC;
        int iC2 = x2VarM.c(26, -1);
        if (iC2 >= 0) {
            this.f936v = iC2;
        }
        int iC3 = x2VarM.c(25, -1);
        if (iC3 >= 0) {
            this.w = iC3;
        }
        int iC4 = x2VarM.c(27, -1);
        if (iC4 >= 0) {
            this.f937x = iC4;
        }
        int iC5 = x2VarM.c(24, -1);
        if (iC5 >= 0) {
            this.f938y = iC5;
        }
        this.f935u = x2VarM.d(14, -1);
        int iC6 = x2VarM.c(10, Integer.MIN_VALUE);
        int iC7 = x2VarM.c(6, Integer.MIN_VALUE);
        int iD = x2VarM.d(8, 0);
        int iD2 = x2VarM.d(9, 0);
        if (this.f939z == null) {
            this.f939z = new j2();
        }
        j2 j2Var = this.f939z;
        j2Var.f1093h = false;
        if (iD != Integer.MIN_VALUE) {
            j2Var.f1090e = iD;
            j2Var.f1086a = iD;
        }
        if (iD2 != Integer.MIN_VALUE) {
            j2Var.f1091f = iD2;
            j2Var.f1087b = iD2;
        }
        if (iC6 != Integer.MIN_VALUE || iC7 != Integer.MIN_VALUE) {
            j2Var.a(iC6, iC7);
        }
        this.A = x2VarM.c(11, Integer.MIN_VALUE);
        this.B = x2VarM.c(7, Integer.MIN_VALUE);
        this.f926l = x2VarM.e(5);
        this.f927m = x2VarM.k(4);
        CharSequence charSequenceK = x2VarM.k(22);
        if (!TextUtils.isEmpty(charSequenceK)) {
            setTitle(charSequenceK);
        }
        CharSequence charSequenceK2 = x2VarM.k(19);
        if (!TextUtils.isEmpty(charSequenceK2)) {
            setSubtitle(charSequenceK2);
        }
        this.f930p = getContext();
        setPopupTheme(x2VarM.i(18, 0));
        Drawable drawableE2 = x2VarM.e(17);
        if (drawableE2 != null) {
            setNavigationIcon(drawableE2);
        }
        CharSequence charSequenceK3 = x2VarM.k(16);
        if (!TextUtils.isEmpty(charSequenceK3)) {
            setNavigationContentDescription(charSequenceK3);
        }
        Drawable drawableE3 = x2VarM.e(12);
        if (drawableE3 != null) {
            setLogo(drawableE3);
        }
        CharSequence charSequenceK4 = x2VarM.k(13);
        if (!TextUtils.isEmpty(charSequenceK4)) {
            setLogoDescription(charSequenceK4);
        }
        if (x2VarM.l(30)) {
            setTitleTextColor(x2VarM.b(30));
        }
        if (x2VarM.l(21)) {
            setSubtitleTextColor(x2VarM.b(21));
        }
        if (x2VarM.l(15)) {
            getMenuInflater().inflate(x2VarM.i(15, 0), getMenu());
        }
        x2VarM.n();
    }

    public static p4 g(ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof p4) {
            return new p4((p4) layoutParams);
        }
        if (layoutParams instanceof f.a) {
            return new p4((f.a) layoutParams);
        }
        return layoutParams instanceof ViewGroup.MarginLayoutParams ? new p4((ViewGroup.MarginLayoutParams) layoutParams) : new p4(layoutParams);
    }

    private ArrayList<MenuItem> getCurrentMenuItems() {
        ArrayList<MenuItem> arrayList = new ArrayList<>();
        Menu menu = getMenu();
        for (int i6 = 0; i6 < menu.size(); i6++) {
            arrayList.add(menu.getItem(i6));
        }
        return arrayList;
    }

    private MenuInflater getMenuInflater() {
        return new j.k(getContext());
    }

    public static int i(View view) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        return y0.j.b(marginLayoutParams) + y0.j.c(marginLayoutParams);
    }

    public static int j(View view) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        return marginLayoutParams.topMargin + marginLayoutParams.bottomMargin;
    }

    public final void a(int i6, ArrayList arrayList) {
        WeakHashMap weakHashMap = y0.y0.f25901a;
        boolean z2 = y0.l0.d(this) == 1;
        int childCount = getChildCount();
        int absoluteGravity = Gravity.getAbsoluteGravity(i6, y0.l0.d(this));
        arrayList.clear();
        if (!z2) {
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = getChildAt(i10);
                p4 p4Var = (p4) childAt.getLayoutParams();
                if (p4Var.f1228b == 0 && q(childAt)) {
                    int i11 = p4Var.f9918a;
                    WeakHashMap weakHashMap2 = y0.y0.f25901a;
                    int iD = y0.l0.d(this);
                    int absoluteGravity2 = Gravity.getAbsoluteGravity(i11, iD) & 7;
                    if (absoluteGravity2 != 1 && absoluteGravity2 != 3 && absoluteGravity2 != 5) {
                        absoluteGravity2 = iD == 1 ? 5 : 3;
                    }
                    if (absoluteGravity2 == absoluteGravity) {
                        arrayList.add(childAt);
                    }
                }
            }
            return;
        }
        for (int i12 = childCount - 1; i12 >= 0; i12--) {
            View childAt2 = getChildAt(i12);
            p4 p4Var2 = (p4) childAt2.getLayoutParams();
            if (p4Var2.f1228b == 0 && q(childAt2)) {
                int i13 = p4Var2.f9918a;
                WeakHashMap weakHashMap3 = y0.y0.f25901a;
                int iD2 = y0.l0.d(this);
                int absoluteGravity3 = Gravity.getAbsoluteGravity(i13, iD2) & 7;
                if (absoluteGravity3 != 1 && absoluteGravity3 != 3 && absoluteGravity3 != 5) {
                    absoluteGravity3 = iD2 == 1 ? 5 : 3;
                }
                if (absoluteGravity3 == absoluteGravity) {
                    arrayList.add(childAt2);
                }
            }
        }
    }

    @Override // y0.k
    public final void addMenuProvider(y0.q qVar) {
        y0.o oVar = this.M;
        oVar.f25881b.add(qVar);
        oVar.f25880a.run();
    }

    public final void b(View view, boolean z2) {
        p4 p4VarG;
        if (view != null) {
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            if (layoutParams == null) {
                p4VarG = new p4();
            } else {
                p4VarG = !checkLayoutParams(layoutParams) ? g(layoutParams) : (p4) layoutParams;
            }
            p4VarG.f1228b = 1;
            if (z2 && this.f929o != null) {
                view.setLayoutParams(p4VarG);
                this.K.add(view);
            } else if (view.getParent() == null) {
                addView(view, p4VarG);
            }
        }
    }

    public final void c() {
        if (this.f928n == null) {
            AppCompatImageButton appCompatImageButton = new AppCompatImageButton(getContext(), null, R.attr.toolbarNavigationButtonStyle);
            this.f928n = appCompatImageButton;
            appCompatImageButton.setImageDrawable(this.f926l);
            this.f928n.setContentDescription(this.f927m);
            p4 p4Var = new p4();
            p4Var.f9918a = (this.f934t & 112) | 8388611;
            p4Var.f1228b = 2;
            this.f928n.setLayoutParams(p4Var);
            this.f928n.setOnClickListener(new f.f(2, this));
            zn.a.X(k9.a.K(), this.f928n);
            if (TextUtils.isEmpty(this.f927m)) {
                return;
            }
            t4.a(this.f928n, this.f927m);
        }
    }

    @Override // android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return super.checkLayoutParams(layoutParams) && (layoutParams instanceof p4);
    }

    public final void d() {
        e();
        ActionMenuView actionMenuView = this.f919e;
        if (actionMenuView.f774v == null) {
            k.l lVar = (k.l) actionMenuView.getMenu();
            if (this.S == null) {
                this.S = new o4(this);
            }
            this.f919e.setExpandedActionViewsExclusive(true);
            lVar.b(this.S, this.f930p);
            r();
        }
    }

    @Override // android.view.View
    public final boolean dispatchGenericMotionEvent(MotionEvent motionEvent) {
        motionEvent.getAction();
        return super.dispatchGenericMotionEvent(motionEvent);
    }

    public final void e() {
        if (this.f919e == null) {
            ActionMenuView actionMenuView = new ActionMenuView(getContext(), null);
            this.f919e = actionMenuView;
            actionMenuView.setPopupTheme(this.f931q);
            this.f919e.setOnMenuItemClickListener(this.P);
            ActionMenuView actionMenuView2 = this.f919e;
            k.y yVar = this.T;
            f.u0 u0Var = new f.u0(7, this);
            actionMenuView2.A = yVar;
            actionMenuView2.B = u0Var;
            p4 p4Var = new p4();
            p4Var.f9918a = (this.f934t & 112) | 8388613;
            this.f919e.setLayoutParams(p4Var);
            b(this.f919e, false);
        }
    }

    public final void f() {
        if (this.f924j == null) {
            this.f924j = new AppCompatImageButton(getContext(), null, R.attr.toolbarNavigationButtonStyle);
            p4 p4Var = new p4();
            p4Var.f9918a = (this.f934t & 112) | 8388611;
            this.f924j.setLayoutParams(p4Var);
            zn.a.X(k9.a.K(), this.f924j);
            CharSequence charSequence = this.f918d0;
            if (TextUtils.isEmpty(charSequence)) {
                return;
            }
            t4.a(this.f924j, charSequence);
        }
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new p4();
    }

    @Override // android.view.ViewGroup
    public final /* bridge */ /* synthetic */ ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return g(layoutParams);
    }

    public CharSequence getCollapseContentDescription() {
        AppCompatImageButton appCompatImageButton = this.f928n;
        if (appCompatImageButton != null) {
            return appCompatImageButton.getContentDescription();
        }
        return null;
    }

    public Drawable getCollapseIcon() {
        AppCompatImageButton appCompatImageButton = this.f928n;
        if (appCompatImageButton != null) {
            return appCompatImageButton.getDrawable();
        }
        return null;
    }

    public int getContentInsetEnd() {
        j2 j2Var = this.f939z;
        if (j2Var != null) {
            return j2Var.f1092g ? j2Var.f1086a : j2Var.f1087b;
        }
        return 0;
    }

    public int getContentInsetEndWithActions() {
        int i6 = this.B;
        return i6 != Integer.MIN_VALUE ? i6 : getContentInsetEnd();
    }

    public int getContentInsetLeft() {
        j2 j2Var = this.f939z;
        if (j2Var != null) {
            return j2Var.f1086a;
        }
        return 0;
    }

    public int getContentInsetRight() {
        j2 j2Var = this.f939z;
        if (j2Var != null) {
            return j2Var.f1087b;
        }
        return 0;
    }

    public int getContentInsetStart() {
        j2 j2Var = this.f939z;
        if (j2Var != null) {
            return j2Var.f1092g ? j2Var.f1087b : j2Var.f1086a;
        }
        return 0;
    }

    public int getContentInsetStartWithNavigation() {
        int i6 = this.A;
        return i6 != Integer.MIN_VALUE ? i6 : getContentInsetStart();
    }

    public int getCurrentContentInsetEnd() {
        k.l lVar;
        ActionMenuView actionMenuView = this.f919e;
        return actionMenuView != null && (lVar = actionMenuView.f774v) != null && lVar.hasVisibleItems() ? Math.max(getContentInsetEnd(), Math.max(this.B, 0)) : getContentInsetEnd();
    }

    public int getCurrentContentInsetLeft() {
        WeakHashMap weakHashMap = y0.y0.f25901a;
        return y0.l0.d(this) == 1 ? getCurrentContentInsetEnd() : getCurrentContentInsetStart();
    }

    public int getCurrentContentInsetRight() {
        WeakHashMap weakHashMap = y0.y0.f25901a;
        return y0.l0.d(this) == 1 ? getCurrentContentInsetStart() : getCurrentContentInsetEnd();
    }

    public int getCurrentContentInsetStart() {
        return getNavigationIcon() != null ? Math.max(getContentInsetStart(), Math.max(this.A, 0)) : getContentInsetStart();
    }

    public Drawable getLogo() {
        AppCompatImageView appCompatImageView = this.f925k;
        if (appCompatImageView != null) {
            return appCompatImageView.getDrawable();
        }
        return null;
    }

    public CharSequence getLogoDescription() {
        AppCompatImageView appCompatImageView = this.f925k;
        if (appCompatImageView != null) {
            return appCompatImageView.getContentDescription();
        }
        return null;
    }

    public Menu getMenu() {
        d();
        return this.f919e.getMenu();
    }

    public View getNavButtonView() {
        return this.f924j;
    }

    public CharSequence getNavigationContentDescription() {
        AppCompatImageButton appCompatImageButton = this.f924j;
        if (appCompatImageButton != null) {
            return appCompatImageButton.getContentDescription();
        }
        return null;
    }

    public Drawable getNavigationIcon() {
        AppCompatImageButton appCompatImageButton = this.f924j;
        if (appCompatImageButton != null) {
            return appCompatImageButton.getDrawable();
        }
        return null;
    }

    public n getOuterActionMenuPresenter() {
        return this.R;
    }

    public Drawable getOverflowIcon() {
        d();
        return this.f919e.getOverflowIcon();
    }

    Context getPopupContext() {
        return this.f930p;
    }

    public int getPopupTheme() {
        return this.f931q;
    }

    public CharSequence getSubtitle() {
        return this.E;
    }

    public final TextView getSubtitleTextView() {
        return this.f923i;
    }

    public CharSequence getTitle() {
        return this.D;
    }

    public int getTitleMarginBottom() {
        return this.f938y;
    }

    public int getTitleMarginEnd() {
        return this.w;
    }

    public int getTitleMarginStart() {
        return this.f936v;
    }

    public int getTitleMarginTop() {
        return this.f937x;
    }

    public final TextView getTitleTextView() {
        return this.f922h;
    }

    public f1 getWrapper() {
        if (this.Q == null) {
            this.Q = new s4(this, true);
        }
        return this.Q;
    }

    public final int h(int i6, View view) {
        p4 p4Var = (p4) view.getLayoutParams();
        int measuredHeight = view.getMeasuredHeight();
        int i10 = i6 > 0 ? (measuredHeight - i6) / 2 : 0;
        int i11 = p4Var.f9918a & 112;
        if (i11 != 16 && i11 != 48 && i11 != 80) {
            i11 = this.C & 112;
        }
        if (i11 == 48) {
            return getPaddingTop();
        }
        if (i11 == 80) {
            return (((getHeight() - getPaddingBottom()) - measuredHeight) - ((ViewGroup.MarginLayoutParams) p4Var).bottomMargin) - i10;
        }
        int paddingTop = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        int height = getHeight();
        int iMax = (((height - paddingTop) - paddingBottom) - measuredHeight) / 2;
        int i12 = ((ViewGroup.MarginLayoutParams) p4Var).topMargin;
        if (iMax < i12) {
            iMax = i12;
        } else {
            int i13 = (((height - paddingBottom) - measuredHeight) - iMax) - paddingTop;
            int i14 = ((ViewGroup.MarginLayoutParams) p4Var).bottomMargin;
            if (i13 < i14) {
                iMax = Math.max(0, iMax - (i14 - i13));
            }
        }
        return paddingTop + iMax;
    }

    public final void k() {
        Iterator it = this.N.iterator();
        while (it.hasNext()) {
            getMenu().removeItem(((MenuItem) it.next()).getItemId());
        }
        Menu menu = getMenu();
        ArrayList<MenuItem> currentMenuItems = getCurrentMenuItems();
        MenuInflater menuInflater = getMenuInflater();
        y0.o oVar = this.M;
        Iterator it2 = oVar.f25881b.iterator();
        while (it2.hasNext()) {
            ((androidx.fragment.app.p0) ((y0.q) it2.next())).f2181a.k(menu, menuInflater);
        }
        ArrayList<MenuItem> currentMenuItems2 = getCurrentMenuItems();
        currentMenuItems2.removeAll(currentMenuItems);
        this.N = currentMenuItems2;
        oVar.b(menu);
    }

    public final boolean l(View view) {
        return view.getParent() == this || this.K.contains(view);
    }

    public final int m(View view, int i6, int i10, int[] iArr) {
        p4 p4Var = (p4) view.getLayoutParams();
        int i11 = ((ViewGroup.MarginLayoutParams) p4Var).leftMargin - iArr[0];
        int iMax = Math.max(0, i11) + i6;
        iArr[0] = Math.max(0, -i11);
        int iH = h(i10, view);
        int measuredWidth = view.getMeasuredWidth();
        view.layout(iMax, iH, iMax + measuredWidth, view.getMeasuredHeight() + iH);
        return measuredWidth + ((ViewGroup.MarginLayoutParams) p4Var).rightMargin + iMax;
    }

    public final int n(View view, int i6, int i10, int[] iArr) {
        p4 p4Var = (p4) view.getLayoutParams();
        int i11 = ((ViewGroup.MarginLayoutParams) p4Var).rightMargin - iArr[1];
        int iMax = i6 - Math.max(0, i11);
        iArr[1] = Math.max(0, -i11);
        int iH = h(i10, view);
        int measuredWidth = view.getMeasuredWidth();
        view.layout(iMax - measuredWidth, iH, iMax, view.getMeasuredHeight() + iH);
        return iMax - (measuredWidth + ((ViewGroup.MarginLayoutParams) p4Var).leftMargin);
    }

    public final int o(View view, int i6, int i10, int i11, int i12, int[] iArr) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        int i13 = marginLayoutParams.leftMargin - iArr[0];
        int i14 = marginLayoutParams.rightMargin - iArr[1];
        int iMax = Math.max(0, i14) + Math.max(0, i13);
        iArr[0] = Math.max(0, -i13);
        iArr[1] = Math.max(0, -i14);
        view.measure(ViewGroup.getChildMeasureSpec(i6, getPaddingRight() + getPaddingLeft() + iMax + i10, marginLayoutParams.width), ViewGroup.getChildMeasureSpec(i11, getPaddingBottom() + getPaddingTop() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin + i12, marginLayoutParams.height));
        return view.getMeasuredWidth() + iMax;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        r();
        int dimensionPixelSize = this.f0;
        if (dimensionPixelSize == -1) {
            dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_top_padding);
        }
        setPadding(0, dimensionPixelSize, 0, 0);
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(d.a.f8214j);
        int dimensionPixelSize2 = typedArrayObtainStyledAttributes.getDimensionPixelSize(16, 0);
        typedArrayObtainStyledAttributes.recycle();
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        layoutParams.height = dimensionPixelSize2 + dimensionPixelSize;
        setLayoutParams(layoutParams);
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        n nVar;
        super.onConfigurationChanged(configuration);
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(d.a.f8214j);
        boolean z2 = false;
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(16, 0);
        if (this.f924j != null) {
            typedArrayObtainStyledAttributes.recycle();
            typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(null, d.a.B, R.attr.actionOverflowButtonStyle, 0);
            this.f924j.setMinimumHeight(typedArrayObtainStyledAttributes.getDimensionPixelSize(4, 0));
        }
        typedArrayObtainStyledAttributes.recycle();
        int dimensionPixelSize2 = this.f0;
        if (dimensionPixelSize2 == -1) {
            dimensionPixelSize2 = getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_top_padding);
        }
        setPadding(0, dimensionPixelSize2, 0, 0);
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        layoutParams.height = dimensionPixelSize + dimensionPixelSize2;
        setLayoutParams(layoutParams);
        TypedArray typedArrayObtainStyledAttributes2 = getContext().obtainStyledAttributes(null, d.a.A, android.R.attr.toolbarStyle, 0);
        int dimensionPixelSize3 = typedArrayObtainStyledAttributes2.getDimensionPixelSize(14, -1);
        if (dimensionPixelSize3 >= -1) {
            this.f935u = dimensionPixelSize3;
        }
        int dimensionPixelSize4 = typedArrayObtainStyledAttributes2.getDimensionPixelSize(1, -1);
        if (dimensionPixelSize4 >= -1) {
            setMinimumHeight(dimensionPixelSize4);
        }
        typedArrayObtainStyledAttributes2.recycle();
        ActionMenuView actionMenuView = this.f919e;
        if (actionMenuView != null) {
            n nVar2 = actionMenuView.f777z;
            if (nVar2 != null && nVar2.j()) {
                z2 = true;
            }
            if (!z2 || (nVar = this.f919e.f777z) == null) {
                return;
            }
            nVar.h();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        removeCallbacks(this.f917c0);
        r();
        if (this.f921g0 != null) {
            getViewTreeObserver().removeOnGlobalLayoutListener(this.f921g0);
            this.f921g0 = null;
        }
    }

    @Override // android.view.View
    public final boolean onHoverEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 9) {
            this.I = false;
        }
        if (!this.I) {
            boolean zOnHoverEvent = super.onHoverEvent(motionEvent);
            if (actionMasked == 9 && !zOnHoverEvent) {
                this.I = true;
            }
        }
        if (actionMasked == 10 || actionMasked == 3) {
            this.I = false;
        }
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0274  */
    /* JADX WARN: Code duplicated, block: B:101:0x0296  */
    /* JADX WARN: Code duplicated, block: B:103:0x0299  */
    /* JADX WARN: Code duplicated, block: B:106:0x02ab A[LOOP:0: B:105:0x02a9->B:106:0x02ab, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:109:0x02c7 A[LOOP:1: B:108:0x02c5->B:109:0x02c7, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:112:0x02e6 A[LOOP:2: B:111:0x02e4->B:112:0x02e6, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:116:0x0327 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:117:0x0329  */
    /* JADX WARN: Code duplicated, block: B:118:0x032d  */
    /* JADX WARN: Code duplicated, block: B:121:0x0334 A[LOOP:3: B:120:0x0332->B:121:0x0334, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:22:0x007a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:23:0x007c  */
    /* JADX WARN: Code duplicated, block: B:24:0x0083  */
    /* JADX WARN: Code duplicated, block: B:27:0x0091 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:28:0x0093  */
    /* JADX WARN: Code duplicated, block: B:29:0x009a  */
    /* JADX WARN: Code duplicated, block: B:32:0x00ce A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:33:0x00d0  */
    /* JADX WARN: Code duplicated, block: B:34:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:37:0x00e5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:38:0x00e7  */
    /* JADX WARN: Code duplicated, block: B:39:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:42:0x0102  */
    /* JADX WARN: Code duplicated, block: B:43:0x011b  */
    /* JADX WARN: Code duplicated, block: B:45:0x0120  */
    /* JADX WARN: Code duplicated, block: B:46:0x0138  */
    /* JADX WARN: Code duplicated, block: B:51:0x0145 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:52:0x0147  */
    /* JADX WARN: Code duplicated, block: B:53:0x014a  */
    /* JADX WARN: Code duplicated, block: B:55:0x014e  */
    /* JADX WARN: Code duplicated, block: B:56:0x0151  */
    /* JADX WARN: Code duplicated, block: B:59:0x0161  */
    /* JADX WARN: Code duplicated, block: B:61:0x0169 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:68:0x0182  */
    /* JADX WARN: Code duplicated, block: B:70:0x0186  */
    /* JADX WARN: Code duplicated, block: B:72:0x0195  */
    /* JADX WARN: Code duplicated, block: B:73:0x0197  */
    /* JADX WARN: Code duplicated, block: B:75:0x01a2  */
    /* JADX WARN: Code duplicated, block: B:77:0x01ae  */
    /* JADX WARN: Code duplicated, block: B:78:0x01ba  */
    /* JADX WARN: Code duplicated, block: B:80:0x01c9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:81:0x01cb  */
    /* JADX WARN: Code duplicated, block: B:82:0x01ce  */
    /* JADX WARN: Code duplicated, block: B:85:0x01e2  */
    /* JADX WARN: Code duplicated, block: B:86:0x0206  */
    /* JADX WARN: Code duplicated, block: B:88:0x0209  */
    /* JADX WARN: Code duplicated, block: B:89:0x022d  */
    /* JADX WARN: Code duplicated, block: B:91:0x0230  */
    /* JADX WARN: Code duplicated, block: B:92:0x0236 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:93:0x0238  */
    /* JADX WARN: Code duplicated, block: B:94:0x023b  */
    /* JADX WARN: Code duplicated, block: B:97:0x024e  */
    /* JADX WARN: Code duplicated, block: B:98:0x0271  */
    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        int iM;
        int iN;
        int iMax;
        int iMin;
        boolean zQ;
        boolean zQ2;
        int measuredHeight;
        AppCompatTextView appCompatTextView;
        AppCompatTextView appCompatTextView2;
        p4 p4Var;
        p4 p4Var2;
        boolean z3;
        int i13;
        int i14;
        int paddingTop;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int iMax2;
        int i21;
        int i22;
        int i23;
        int i24;
        ArrayList arrayList;
        int size;
        int iM2;
        int i25;
        int i26;
        int size2;
        int i27;
        int i28;
        int size3;
        int i29;
        int i30;
        int measuredWidth;
        int i31;
        int i32;
        int i33;
        int size4;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        boolean z9 = y0.l0.d(this) == 1;
        int width = getWidth();
        int height = getHeight();
        int paddingLeft = getPaddingLeft();
        int paddingRight = getPaddingRight();
        int paddingTop2 = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        int i34 = width - paddingRight;
        int[] iArr = this.L;
        iArr[1] = 0;
        iArr[0] = 0;
        int iD = y0.k0.d(this);
        int iMax3 = iD >= 0 ? Math.max(iD, i12 - i10) : 0;
        if (q(this.f924j)) {
            if (this.f924j.getLayoutDirection() != this.f920e0.getLayoutDirection()) {
                this.f920e0.setLayoutDirection(this.f924j.getLayoutDirection());
            }
            if (z9) {
                iN = n(this.f924j, i34, iMax3, iArr);
                iM = paddingLeft;
            } else {
                iM = m(this.f924j, paddingLeft, iMax3, iArr);
            }
            if (q(this.f928n)) {
                if (z9) {
                    iN = n(this.f928n, iN, iMax3, iArr);
                } else {
                    iM = m(this.f928n, iM, iMax3, iArr);
                }
            }
            if (q(this.f919e)) {
                if (z9) {
                    iM = m(this.f919e, iM, iMax3, iArr);
                } else {
                    iN = n(this.f919e, iN, iMax3, iArr);
                }
            }
            int currentContentInsetLeft = getCurrentContentInsetLeft();
            int currentContentInsetRight = getCurrentContentInsetRight();
            iArr[0] = Math.max(0, currentContentInsetLeft - iM);
            iArr[1] = Math.max(0, currentContentInsetRight - (i34 - iN));
            iMax = Math.max(iM, currentContentInsetLeft);
            iMin = Math.min(iN, i34 - currentContentInsetRight);
            if (q(this.f929o)) {
                if (z9) {
                    iMin = n(this.f929o, iMin, iMax3, iArr);
                } else {
                    iMax = m(this.f929o, iMax, iMax3, iArr);
                }
            }
            if (q(this.f925k)) {
                if (z9) {
                    iMin = n(this.f925k, iMin, iMax3, iArr);
                } else {
                    iMax = m(this.f925k, iMax, iMax3, iArr);
                }
            }
            zQ = q(this.f922h);
            zQ2 = q(this.f923i);
            if (zQ) {
                p4 p4Var3 = (p4) this.f922h.getLayoutParams();
                measuredHeight = this.f922h.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) p4Var3).topMargin + ((ViewGroup.MarginLayoutParams) p4Var3).bottomMargin + 0;
            } else {
                measuredHeight = 0;
            }
            if (zQ2) {
                p4 p4Var4 = (p4) this.f923i.getLayoutParams();
                measuredHeight += this.f923i.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) p4Var4).topMargin + ((ViewGroup.MarginLayoutParams) p4Var4).bottomMargin;
            }
            if (!zQ || zQ2) {
                if (zQ) {
                    appCompatTextView = this.f922h;
                } else {
                    appCompatTextView = this.f923i;
                }
                if (zQ2) {
                    appCompatTextView2 = this.f923i;
                } else {
                    appCompatTextView2 = this.f922h;
                }
                p4Var = (p4) appCompatTextView.getLayoutParams();
                p4Var2 = (p4) appCompatTextView2.getLayoutParams();
                z3 = (!zQ && this.f922h.getMeasuredWidth() > 0) || (zQ2 && this.f923i.getMeasuredWidth() > 0);
                i13 = this.C & 112;
                i14 = paddingLeft;
                if (i13 == 48) {
                    paddingTop = getPaddingTop() + ((ViewGroup.MarginLayoutParams) p4Var).topMargin + this.f937x;
                } else if (i13 != 80) {
                    iMax2 = (((height - paddingTop2) - paddingBottom) - measuredHeight) / 2;
                    i21 = ((ViewGroup.MarginLayoutParams) p4Var).topMargin + this.f937x;
                    if (iMax2 < i21) {
                        iMax2 = i21;
                    } else {
                        i22 = (((height - paddingBottom) - measuredHeight) - iMax2) - paddingTop2;
                        i23 = ((ViewGroup.MarginLayoutParams) p4Var).bottomMargin;
                        i24 = this.f938y;
                        if (i22 < i23 + i24) {
                            iMax2 = Math.max(0, iMax2 - ((((ViewGroup.MarginLayoutParams) p4Var2).bottomMargin + i24) - i22));
                        }
                    }
                    paddingTop = paddingTop2 + iMax2;
                } else {
                    paddingTop = (((height - paddingBottom) - ((ViewGroup.MarginLayoutParams) p4Var2).bottomMargin) - this.f938y) - measuredHeight;
                }
                if (z9) {
                    if (z3) {
                        i18 = this.f936v;
                    } else {
                        i18 = 0;
                    }
                    int i35 = i18 - iArr[1];
                    iMin -= Math.max(0, i35);
                    iArr[1] = Math.max(0, -i35);
                    if (zQ) {
                        p4 p4Var5 = (p4) this.f922h.getLayoutParams();
                        int measuredWidth2 = iMin - this.f922h.getMeasuredWidth();
                        int measuredHeight2 = this.f922h.getMeasuredHeight() + paddingTop;
                        this.f922h.layout(measuredWidth2, paddingTop, iMin, measuredHeight2);
                        i19 = measuredWidth2 - this.w;
                        paddingTop = measuredHeight2 + ((ViewGroup.MarginLayoutParams) p4Var5).bottomMargin;
                    } else {
                        i19 = iMin;
                    }
                    if (zQ2) {
                        int i36 = paddingTop + ((ViewGroup.MarginLayoutParams) ((p4) this.f923i.getLayoutParams())).topMargin;
                        this.f923i.layout(iMin - this.f923i.getMeasuredWidth(), i36, iMin, this.f923i.getMeasuredHeight() + i36);
                        i20 = iMin - this.w;
                    } else {
                        i20 = iMin;
                    }
                    if (z3) {
                        iMin = Math.min(i19, i20);
                    }
                } else {
                    if (z3) {
                        i15 = this.f936v;
                    } else {
                        i15 = 0;
                    }
                    int i37 = i15 - iArr[0];
                    iMax += Math.max(0, i37);
                    iArr[0] = Math.max(0, -i37);
                    if (zQ) {
                        p4 p4Var6 = (p4) this.f922h.getLayoutParams();
                        int measuredWidth3 = this.f922h.getMeasuredWidth() + iMax;
                        int measuredHeight3 = this.f922h.getMeasuredHeight() + paddingTop;
                        this.f922h.layout(iMax, paddingTop, measuredWidth3, measuredHeight3);
                        i16 = measuredWidth3 + this.w;
                        paddingTop = measuredHeight3 + ((ViewGroup.MarginLayoutParams) p4Var6).bottomMargin;
                    } else {
                        i16 = iMax;
                    }
                    if (zQ2) {
                        int i38 = paddingTop + ((ViewGroup.MarginLayoutParams) ((p4) this.f923i.getLayoutParams())).topMargin;
                        int measuredWidth4 = this.f923i.getMeasuredWidth() + iMax;
                        this.f923i.layout(iMax, i38, measuredWidth4, this.f923i.getMeasuredHeight() + i38);
                        i17 = measuredWidth4 + this.w;
                    } else {
                        i17 = iMax;
                    }
                    if (z3) {
                        iMax = Math.max(i16, i17);
                    }
                }
            } else {
                i14 = paddingLeft;
                iMax3 = iMax3;
            }
            arrayList = this.J;
            a(3, arrayList);
            size = arrayList.size();
            iM2 = iMax;
            for (i25 = 0; i25 < size; i25++) {
                iM2 = m((View) arrayList.get(i25), iM2, iMax3, iArr);
            }
            i26 = iMax3;
            a(5, arrayList);
            size2 = arrayList.size();
            for (i27 = 0; i27 < size2; i27++) {
                iMin = n((View) arrayList.get(i27), iMin, i26, iArr);
            }
            a(1, arrayList);
            int i39 = iArr[0];
            i28 = iArr[1];
            size3 = arrayList.size();
            i29 = i39;
            i30 = 0;
            measuredWidth = 0;
            while (i30 < size3) {
                View view = (View) arrayList.get(i30);
                p4 p4Var7 = (p4) view.getLayoutParams();
                int i40 = ((ViewGroup.MarginLayoutParams) p4Var7).leftMargin - i29;
                int i41 = ((ViewGroup.MarginLayoutParams) p4Var7).rightMargin - i28;
                int iMax4 = Math.max(0, i40);
                int iMax5 = Math.max(0, i41);
                int iMax6 = Math.max(0, -i40);
                int iMax7 = Math.max(0, -i41);
                measuredWidth += view.getMeasuredWidth() + iMax4 + iMax5;
                i30++;
                i28 = iMax7;
                i29 = iMax6;
            }
            i32 = ((((width - i14) - paddingRight) / 2) + i14) - (measuredWidth / 2);
            i33 = measuredWidth + i32;
            if (i32 >= iM2) {
                if (i33 > iMin) {
                    iM2 = i32 - (i33 - iMin);
                } else {
                    iM2 = i32;
                }
            }
            size4 = arrayList.size();
            for (i31 = 0; i31 < size4; i31++) {
                iM2 = m((View) arrayList.get(i31), iM2, i26, iArr);
            }
            arrayList.clear();
        }
        iM = paddingLeft;
        iN = i34;
        if (q(this.f928n)) {
            if (z9) {
                iN = n(this.f928n, iN, iMax3, iArr);
            } else {
                iM = m(this.f928n, iM, iMax3, iArr);
            }
        }
        if (q(this.f919e)) {
            if (z9) {
                iM = m(this.f919e, iM, iMax3, iArr);
            } else {
                iN = n(this.f919e, iN, iMax3, iArr);
            }
        }
        int currentContentInsetLeft2 = getCurrentContentInsetLeft();
        int currentContentInsetRight2 = getCurrentContentInsetRight();
        iArr[0] = Math.max(0, currentContentInsetLeft2 - iM);
        iArr[1] = Math.max(0, currentContentInsetRight2 - (i34 - iN));
        iMax = Math.max(iM, currentContentInsetLeft2);
        iMin = Math.min(iN, i34 - currentContentInsetRight2);
        if (q(this.f929o)) {
            if (z9) {
                iMin = n(this.f929o, iMin, iMax3, iArr);
            } else {
                iMax = m(this.f929o, iMax, iMax3, iArr);
            }
        }
        if (q(this.f925k)) {
            if (z9) {
                iMin = n(this.f925k, iMin, iMax3, iArr);
            } else {
                iMax = m(this.f925k, iMax, iMax3, iArr);
            }
        }
        zQ = q(this.f922h);
        zQ2 = q(this.f923i);
        if (zQ) {
            p4 p4Var8 = (p4) this.f922h.getLayoutParams();
            measuredHeight = this.f922h.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) p4Var8).topMargin + ((ViewGroup.MarginLayoutParams) p4Var8).bottomMargin + 0;
        } else {
            measuredHeight = 0;
        }
        if (zQ2) {
            p4 p4Var9 = (p4) this.f923i.getLayoutParams();
            measuredHeight += this.f923i.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) p4Var9).topMargin + ((ViewGroup.MarginLayoutParams) p4Var9).bottomMargin;
        }
        if (zQ) {
            if (zQ) {
                appCompatTextView = this.f922h;
            } else {
                appCompatTextView = this.f923i;
            }
            if (zQ2) {
                appCompatTextView2 = this.f923i;
            } else {
                appCompatTextView2 = this.f922h;
            }
            p4Var = (p4) appCompatTextView.getLayoutParams();
            p4Var2 = (p4) appCompatTextView2.getLayoutParams();
            if (zQ) {
            }
            i13 = this.C & 112;
            i14 = paddingLeft;
            if (i13 == 48) {
                paddingTop = getPaddingTop() + ((ViewGroup.MarginLayoutParams) p4Var).topMargin + this.f937x;
            } else if (i13 != 80) {
                iMax2 = (((height - paddingTop2) - paddingBottom) - measuredHeight) / 2;
                i21 = ((ViewGroup.MarginLayoutParams) p4Var).topMargin + this.f937x;
                if (iMax2 < i21) {
                    iMax2 = i21;
                } else {
                    i22 = (((height - paddingBottom) - measuredHeight) - iMax2) - paddingTop2;
                    i23 = ((ViewGroup.MarginLayoutParams) p4Var).bottomMargin;
                    i24 = this.f938y;
                    if (i22 < i23 + i24) {
                        iMax2 = Math.max(0, iMax2 - ((((ViewGroup.MarginLayoutParams) p4Var2).bottomMargin + i24) - i22));
                    }
                }
                paddingTop = paddingTop2 + iMax2;
            } else {
                paddingTop = (((height - paddingBottom) - ((ViewGroup.MarginLayoutParams) p4Var2).bottomMargin) - this.f938y) - measuredHeight;
            }
            if (z9) {
                if (z3) {
                    i18 = this.f936v;
                } else {
                    i18 = 0;
                }
                int i310 = i18 - iArr[1];
                iMin -= Math.max(0, i310);
                iArr[1] = Math.max(0, -i310);
                if (zQ) {
                    p4 p4Var10 = (p4) this.f922h.getLayoutParams();
                    int measuredWidth5 = iMin - this.f922h.getMeasuredWidth();
                    int measuredHeight4 = this.f922h.getMeasuredHeight() + paddingTop;
                    this.f922h.layout(measuredWidth5, paddingTop, iMin, measuredHeight4);
                    i19 = measuredWidth5 - this.w;
                    paddingTop = measuredHeight4 + ((ViewGroup.MarginLayoutParams) p4Var10).bottomMargin;
                } else {
                    i19 = iMin;
                }
                if (zQ2) {
                    int i311 = paddingTop + ((ViewGroup.MarginLayoutParams) ((p4) this.f923i.getLayoutParams())).topMargin;
                    this.f923i.layout(iMin - this.f923i.getMeasuredWidth(), i311, iMin, this.f923i.getMeasuredHeight() + i311);
                    i20 = iMin - this.w;
                } else {
                    i20 = iMin;
                }
                if (z3) {
                    iMin = Math.min(i19, i20);
                }
            } else {
                if (z3) {
                    i15 = this.f936v;
                } else {
                    i15 = 0;
                }
                int i312 = i15 - iArr[0];
                iMax += Math.max(0, i312);
                iArr[0] = Math.max(0, -i312);
                if (zQ) {
                    p4 p4Var11 = (p4) this.f922h.getLayoutParams();
                    int measuredWidth6 = this.f922h.getMeasuredWidth() + iMax;
                    int measuredHeight5 = this.f922h.getMeasuredHeight() + paddingTop;
                    this.f922h.layout(iMax, paddingTop, measuredWidth6, measuredHeight5);
                    i16 = measuredWidth6 + this.w;
                    paddingTop = measuredHeight5 + ((ViewGroup.MarginLayoutParams) p4Var11).bottomMargin;
                } else {
                    i16 = iMax;
                }
                if (zQ2) {
                    int i313 = paddingTop + ((ViewGroup.MarginLayoutParams) ((p4) this.f923i.getLayoutParams())).topMargin;
                    int measuredWidth7 = this.f923i.getMeasuredWidth() + iMax;
                    this.f923i.layout(iMax, i313, measuredWidth7, this.f923i.getMeasuredHeight() + i313);
                    i17 = measuredWidth7 + this.w;
                } else {
                    i17 = iMax;
                }
                if (z3) {
                    iMax = Math.max(i16, i17);
                }
            }
        } else {
            if (zQ) {
                appCompatTextView = this.f922h;
            } else {
                appCompatTextView = this.f923i;
            }
            if (zQ2) {
                appCompatTextView2 = this.f923i;
            } else {
                appCompatTextView2 = this.f922h;
            }
            p4Var = (p4) appCompatTextView.getLayoutParams();
            p4Var2 = (p4) appCompatTextView2.getLayoutParams();
            if (zQ) {
            }
            i13 = this.C & 112;
            i14 = paddingLeft;
            if (i13 == 48) {
                paddingTop = getPaddingTop() + ((ViewGroup.MarginLayoutParams) p4Var).topMargin + this.f937x;
            } else if (i13 != 80) {
                iMax2 = (((height - paddingTop2) - paddingBottom) - measuredHeight) / 2;
                i21 = ((ViewGroup.MarginLayoutParams) p4Var).topMargin + this.f937x;
                if (iMax2 < i21) {
                    iMax2 = i21;
                } else {
                    i22 = (((height - paddingBottom) - measuredHeight) - iMax2) - paddingTop2;
                    i23 = ((ViewGroup.MarginLayoutParams) p4Var).bottomMargin;
                    i24 = this.f938y;
                    if (i22 < i23 + i24) {
                        iMax2 = Math.max(0, iMax2 - ((((ViewGroup.MarginLayoutParams) p4Var2).bottomMargin + i24) - i22));
                    }
                }
                paddingTop = paddingTop2 + iMax2;
            } else {
                paddingTop = (((height - paddingBottom) - ((ViewGroup.MarginLayoutParams) p4Var2).bottomMargin) - this.f938y) - measuredHeight;
            }
            if (z9) {
                if (z3) {
                    i18 = this.f936v;
                } else {
                    i18 = 0;
                }
                int i314 = i18 - iArr[1];
                iMin -= Math.max(0, i314);
                iArr[1] = Math.max(0, -i314);
                if (zQ) {
                    p4 p4Var12 = (p4) this.f922h.getLayoutParams();
                    int measuredWidth8 = iMin - this.f922h.getMeasuredWidth();
                    int measuredHeight6 = this.f922h.getMeasuredHeight() + paddingTop;
                    this.f922h.layout(measuredWidth8, paddingTop, iMin, measuredHeight6);
                    i19 = measuredWidth8 - this.w;
                    paddingTop = measuredHeight6 + ((ViewGroup.MarginLayoutParams) p4Var12).bottomMargin;
                } else {
                    i19 = iMin;
                }
                if (zQ2) {
                    int i315 = paddingTop + ((ViewGroup.MarginLayoutParams) ((p4) this.f923i.getLayoutParams())).topMargin;
                    this.f923i.layout(iMin - this.f923i.getMeasuredWidth(), i315, iMin, this.f923i.getMeasuredHeight() + i315);
                    i20 = iMin - this.w;
                } else {
                    i20 = iMin;
                }
                if (z3) {
                    iMin = Math.min(i19, i20);
                }
            } else {
                if (z3) {
                    i15 = this.f936v;
                } else {
                    i15 = 0;
                }
                int i316 = i15 - iArr[0];
                iMax += Math.max(0, i316);
                iArr[0] = Math.max(0, -i316);
                if (zQ) {
                    p4 p4Var13 = (p4) this.f922h.getLayoutParams();
                    int measuredWidth9 = this.f922h.getMeasuredWidth() + iMax;
                    int measuredHeight7 = this.f922h.getMeasuredHeight() + paddingTop;
                    this.f922h.layout(iMax, paddingTop, measuredWidth9, measuredHeight7);
                    i16 = measuredWidth9 + this.w;
                    paddingTop = measuredHeight7 + ((ViewGroup.MarginLayoutParams) p4Var13).bottomMargin;
                } else {
                    i16 = iMax;
                }
                if (zQ2) {
                    int i317 = paddingTop + ((ViewGroup.MarginLayoutParams) ((p4) this.f923i.getLayoutParams())).topMargin;
                    int measuredWidth10 = this.f923i.getMeasuredWidth() + iMax;
                    this.f923i.layout(iMax, i317, measuredWidth10, this.f923i.getMeasuredHeight() + i317);
                    i17 = measuredWidth10 + this.w;
                } else {
                    i17 = iMax;
                }
                if (z3) {
                    iMax = Math.max(i16, i17);
                }
            }
        }
        arrayList = this.J;
        a(3, arrayList);
        size = arrayList.size();
        iM2 = iMax;
        while (i25 < size) {
            iM2 = m((View) arrayList.get(i25), iM2, iMax3, iArr);
        }
        i26 = iMax3;
        a(5, arrayList);
        size2 = arrayList.size();
        while (i27 < size2) {
            iMin = n((View) arrayList.get(i27), iMin, i26, iArr);
        }
        a(1, arrayList);
        int i318 = iArr[0];
        i28 = iArr[1];
        size3 = arrayList.size();
        i29 = i318;
        i30 = 0;
        measuredWidth = 0;
        while (i30 < size3) {
            View view2 = (View) arrayList.get(i30);
            p4 p4Var14 = (p4) view2.getLayoutParams();
            int i42 = ((ViewGroup.MarginLayoutParams) p4Var14).leftMargin - i29;
            int i43 = ((ViewGroup.MarginLayoutParams) p4Var14).rightMargin - i28;
            int iMax8 = Math.max(0, i42);
            int iMax9 = Math.max(0, i43);
            int iMax10 = Math.max(0, -i42);
            int iMax11 = Math.max(0, -i43);
            measuredWidth += view2.getMeasuredWidth() + iMax8 + iMax9;
            i30++;
            i28 = iMax11;
            i29 = iMax10;
        }
        i32 = ((((width - i14) - paddingRight) / 2) + i14) - (measuredWidth / 2);
        i33 = measuredWidth + i32;
        if (i32 >= iM2) {
            if (i33 > iMin) {
                iM2 = i32 - (i33 - iMin);
            } else {
                iM2 = i32;
            }
        }
        size4 = arrayList.size();
        while (i31 < size4) {
            iM2 = m((View) arrayList.get(i31), iM2, i26, iArr);
        }
        arrayList.clear();
    }

    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        int i11;
        int iMax;
        int iCombineMeasuredStates;
        int i12;
        int iJ;
        int iCombineMeasuredStates2;
        int iMax2;
        boolean zA = y4.a(this);
        int i13 = !zA ? 1 : 0;
        if (q(this.f924j)) {
            p(this.f924j, i6, 0, i10, this.f935u);
            i11 = i(this.f924j) + this.f924j.getMeasuredWidth();
            int iMax3 = Math.max(0, j(this.f924j) + this.f924j.getMeasuredHeight());
            int iCombineMeasuredStates3 = View.combineMeasuredStates(0, this.f924j.getMeasuredState());
            Drawable drawable = this.f924j.getDrawable();
            Drawable background = this.f924j.getBackground();
            if (drawable != null && background != null) {
                int paddingLeft = (this.f924j.getPaddingLeft() - this.f924j.getPaddingRight()) / 2;
                s0.b.f(background, paddingLeft, 0, paddingLeft + i11, iMax3);
            }
            iMax = iMax3;
            iCombineMeasuredStates = iCombineMeasuredStates3;
        } else {
            i11 = 0;
            iMax = 0;
            iCombineMeasuredStates = 0;
        }
        if (q(this.f928n)) {
            p(this.f928n, i6, 0, i10, this.f935u);
            i11 = i(this.f928n) + this.f928n.getMeasuredWidth();
            iMax = Math.max(iMax, j(this.f928n) + this.f928n.getMeasuredHeight());
            iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, this.f928n.getMeasuredState());
        }
        int currentContentInsetStart = getCurrentContentInsetStart();
        int iMax4 = Math.max(currentContentInsetStart, i11) + 0;
        int iMax5 = Math.max(0, currentContentInsetStart - i11);
        int[] iArr = this.L;
        iArr[zA ? 1 : 0] = iMax5;
        if (q(this.f919e)) {
            p(this.f919e, i6, iMax4, i10, this.f935u);
            i12 = i(this.f919e) + this.f919e.getMeasuredWidth();
            iMax = Math.max(iMax, j(this.f919e) + this.f919e.getMeasuredHeight());
            iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, this.f919e.getMeasuredState());
        } else {
            i12 = 0;
        }
        int currentContentInsetEnd = getCurrentContentInsetEnd();
        int iMax6 = iMax4 + Math.max(currentContentInsetEnd, i12);
        iArr[i13] = Math.max(0, currentContentInsetEnd - i12);
        if (q(this.f929o)) {
            iMax6 += o(this.f929o, i6, iMax6, i10, 0, iArr);
            iMax = Math.max(iMax, j(this.f929o) + this.f929o.getMeasuredHeight());
            iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, this.f929o.getMeasuredState());
        }
        if (q(this.f925k)) {
            iMax6 += o(this.f925k, i6, iMax6, i10, 0, iArr);
            iMax = Math.max(iMax, j(this.f925k) + this.f925k.getMeasuredHeight());
            iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, this.f925k.getMeasuredState());
        }
        int childCount = getChildCount();
        for (int i14 = 0; i14 < childCount; i14++) {
            View childAt = getChildAt(i14);
            if (((p4) childAt.getLayoutParams()).f1228b == 0 && q(childAt)) {
                iMax6 += o(childAt, i6, iMax6, i10, 0, iArr);
                iMax = Math.max(iMax, j(childAt) + childAt.getMeasuredHeight());
                iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, childAt.getMeasuredState());
            }
        }
        int i15 = this.f937x + this.f938y;
        int i16 = this.f936v + this.w;
        boolean z2 = true;
        if (q(this.f922h)) {
            Context context = getContext();
            int i17 = this.f932r;
            int[] iArr2 = d.a.f8229z;
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i17, iArr2);
            TypedValue typedValuePeekValue = typedArrayObtainStyledAttributes.peekValue(0);
            float dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.sesl_toolbar_title_text_size);
            if (!TextUtils.isEmpty(this.E)) {
                dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.sesl_toolbar_title_text_size_with_subtitle);
            }
            if (typedValuePeekValue != null && TextUtils.isEmpty(this.E)) {
                dimensionPixelSize = TypedValue.complexToFloat(typedValuePeekValue.data);
            }
            typedArrayObtainStyledAttributes.recycle();
            TypedArray typedArrayObtainStyledAttributes2 = getContext().obtainStyledAttributes(this.f933s, iArr2);
            TypedValue typedValuePeekValue2 = typedArrayObtainStyledAttributes2.peekValue(0);
            typedArrayObtainStyledAttributes2.recycle();
            float dimensionPixelSize2 = getResources().getDimensionPixelSize(R.dimen.sesl_toolbar_subtitle_text_size);
            if (typedValuePeekValue2 != null) {
                dimensionPixelSize2 = TypedValue.complexToFloat(typedValuePeekValue2.data);
            }
            float f10 = getContext().getResources().getConfiguration().fontScale;
            if (f10 > 1.2f) {
                f10 = 1.2f;
            }
            if (dimensionPixelSize == -1.0f || !TextUtils.isEmpty(this.E)) {
                this.f922h.setTextSize(0, dimensionPixelSize * f10);
                this.f923i.setTextSize(1, dimensionPixelSize2 * f10);
            } else {
                this.f922h.setTextSize(1, dimensionPixelSize * f10);
            }
            o(this.f922h, i6, iMax6 + i16, i10, i15, iArr);
            int i18 = i(this.f922h) + this.f922h.getMeasuredWidth();
            iJ = j(this.f922h) + this.f922h.getMeasuredHeight();
            iCombineMeasuredStates2 = View.combineMeasuredStates(iCombineMeasuredStates, this.f922h.getMeasuredState());
            iMax2 = i18;
        } else {
            iJ = 0;
            iCombineMeasuredStates2 = iCombineMeasuredStates;
            iMax2 = 0;
        }
        if (q(this.f923i)) {
            iMax2 = Math.max(iMax2, o(this.f923i, i6, iMax6 + i16, i10, iJ + i15, iArr));
            iJ = j(this.f923i) + this.f923i.getMeasuredHeight() + iJ;
            iCombineMeasuredStates2 = View.combineMeasuredStates(iCombineMeasuredStates2, this.f923i.getMeasuredState());
        }
        int iMax7 = Math.max(iMax, iJ);
        int paddingRight = getPaddingRight() + getPaddingLeft();
        int paddingBottom = getPaddingBottom() + getPaddingTop() + iMax7;
        int iResolveSizeAndState = View.resolveSizeAndState(Math.max(paddingRight + iMax6 + iMax2, getSuggestedMinimumWidth()), i6, (-16777216) & iCombineMeasuredStates2);
        int iResolveSizeAndState2 = View.resolveSizeAndState(Math.max(paddingBottom, getSuggestedMinimumHeight()), i10, iCombineMeasuredStates2 << 16);
        if (!this.V) {
            z2 = false;
            break;
        }
        int childCount2 = getChildCount();
        for (int i19 = 0; i19 < childCount2; i19++) {
            View childAt2 = getChildAt(i19);
            if (q(childAt2) && childAt2.getMeasuredWidth() > 0 && childAt2.getMeasuredHeight() > 0) {
                z2 = false;
                break;
            }
        }
        setMeasuredDimension(iResolveSizeAndState, z2 ? 0 : iResolveSizeAndState2);
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        MenuItem menuItemFindItem;
        if (!(parcelable instanceof r4)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        r4 r4Var = (r4) parcelable;
        super.onRestoreInstanceState(r4Var.f10140e);
        ActionMenuView actionMenuView = this.f919e;
        k.l lVar = actionMenuView != null ? actionMenuView.f774v : null;
        int i6 = r4Var.f1274i;
        if (i6 != 0 && this.S != null && lVar != null && (menuItemFindItem = lVar.findItem(i6)) != null) {
            menuItemFindItem.expandActionView();
        }
        if (r4Var.f1275j) {
            androidx.activity.e eVar = this.f917c0;
            removeCallbacks(eVar);
            post(eVar);
        }
    }

    @Override // android.view.View
    public final void onRtlPropertiesChanged(int i6) {
        super.onRtlPropertiesChanged(i6);
        if (this.f939z == null) {
            this.f939z = new j2();
        }
        j2 j2Var = this.f939z;
        boolean z2 = i6 == 1;
        if (z2 == j2Var.f1092g) {
            return;
        }
        j2Var.f1092g = z2;
        if (!j2Var.f1093h) {
            j2Var.f1086a = j2Var.f1090e;
            j2Var.f1087b = j2Var.f1091f;
            return;
        }
        if (z2) {
            int i10 = j2Var.f1089d;
            if (i10 == Integer.MIN_VALUE) {
                i10 = j2Var.f1090e;
            }
            j2Var.f1086a = i10;
            int i11 = j2Var.f1088c;
            if (i11 == Integer.MIN_VALUE) {
                i11 = j2Var.f1091f;
            }
            j2Var.f1087b = i11;
            return;
        }
        int i12 = j2Var.f1088c;
        if (i12 == Integer.MIN_VALUE) {
            i12 = j2Var.f1090e;
        }
        j2Var.f1086a = i12;
        int i13 = j2Var.f1089d;
        if (i13 == Integer.MIN_VALUE) {
            i13 = j2Var.f1091f;
        }
        j2Var.f1087b = i13;
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        k.n nVar;
        r4 r4Var = new r4(super.onSaveInstanceState());
        o4 o4Var = this.S;
        if (o4Var != null && (nVar = o4Var.f1205h) != null) {
            r4Var.f1274i = nVar.f15946a;
        }
        ActionMenuView actionMenuView = this.f919e;
        boolean z2 = false;
        if (actionMenuView != null) {
            n nVar2 = actionMenuView.f777z;
            if (nVar2 != null && nVar2.j()) {
                z2 = true;
            }
        }
        r4Var.f1275j = z2;
        return r4Var;
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.H = false;
        }
        if (!this.H) {
            boolean zOnTouchEvent = super.onTouchEvent(motionEvent);
            if (actionMasked == 0 && !zOnTouchEvent) {
                this.H = true;
            }
        }
        if (actionMasked == 1 || actionMasked == 3) {
            this.H = false;
        }
        return true;
    }

    @Override // android.view.View
    public final void onWindowVisibilityChanged(int i6) {
        super.onWindowVisibilityChanged(i6);
        if (i6 != 0) {
            if (this.f921g0 != null) {
                getViewTreeObserver().removeOnGlobalLayoutListener(this.f921g0);
                this.f921g0 = null;
                return;
            }
            return;
        }
        ViewTreeObserver viewTreeObserver = getViewTreeObserver();
        if (viewTreeObserver == null || this.f921g0 != null) {
            return;
        }
        l4 l4Var = new l4(0, this);
        this.f921g0 = l4Var;
        viewTreeObserver.addOnGlobalLayoutListener(l4Var);
    }

    public final void p(View view, int i6, int i10, int i11, int i12) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        int childMeasureSpec = ViewGroup.getChildMeasureSpec(i6, getPaddingRight() + getPaddingLeft() + marginLayoutParams.leftMargin + marginLayoutParams.rightMargin + i10, marginLayoutParams.width);
        int childMeasureSpec2 = ViewGroup.getChildMeasureSpec(i11, getPaddingBottom() + getPaddingTop() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin + 0, marginLayoutParams.height);
        int mode = View.MeasureSpec.getMode(childMeasureSpec2);
        if (mode != 1073741824 && i12 >= 0) {
            if (mode != 0) {
                i12 = Math.min(View.MeasureSpec.getSize(childMeasureSpec2), i12);
            }
            childMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(i12, 1073741824);
        }
        view.measure(childMeasureSpec, childMeasureSpec2);
    }

    public final boolean q(View view) {
        return (view == null || view.getParent() != this || view.getVisibility() == 8) ? false : true;
    }

    final void r() {
        OnBackInvokedDispatcher onBackInvokedDispatcher;
        OnBackInvokedDispatcher onBackInvokedDispatcherA = n4.a(this);
        o4 o4Var = this.S;
        int i6 = 1;
        boolean z2 = false;
        if (((o4Var == null || o4Var.f1205h == null) ? false : true) && onBackInvokedDispatcherA != null) {
            WeakHashMap weakHashMap = y0.y0.f25901a;
            if (y0.n0.b(this) && this.f916b0) {
                z2 = true;
            }
        }
        if (z2 && this.f915a0 == null) {
            if (this.W == null) {
                this.W = n4.b(new m4(this, i6));
            }
            n4.c(onBackInvokedDispatcherA, this.W);
            this.f915a0 = onBackInvokedDispatcherA;
            return;
        }
        if (z2 || (onBackInvokedDispatcher = this.f915a0) == null) {
            return;
        }
        n4.d(onBackInvokedDispatcher, this.W);
        this.f915a0 = null;
    }

    @Override // y0.k
    public final void removeMenuProvider(y0.q qVar) {
        this.M.c(qVar);
    }

    public void setBackInvokedCallbackEnabled(boolean z2) {
        if (this.f916b0 != z2) {
            this.f916b0 = z2;
            r();
        }
    }

    public void setCollapseContentDescription(int i6) {
        setCollapseContentDescription(i6 != 0 ? getContext().getText(i6) : null);
    }

    public void setCollapseIcon(int i6) {
        setCollapseIcon(k9.c.E(getContext(), i6));
    }

    public void setCollapsible(boolean z2) {
        this.V = z2;
        requestLayout();
    }

    public void setContentInsetEndWithActions(int i6) {
        if (i6 < 0) {
            i6 = Integer.MIN_VALUE;
        }
        if (i6 != this.B) {
            this.B = i6;
            if (getNavigationIcon() != null) {
                requestLayout();
            }
        }
    }

    public void setContentInsetStartWithNavigation(int i6) {
        if (i6 < 0) {
            i6 = Integer.MIN_VALUE;
        }
        if (i6 != this.A) {
            this.A = i6;
            if (getNavigationIcon() != null) {
                requestLayout();
            }
        }
    }

    public void setLogo(int i6) {
        setLogo(k9.c.E(getContext(), i6));
    }

    public void setLogoDescription(int i6) {
        setLogoDescription(getContext().getText(i6));
    }

    public void setNavigationContentDescription(int i6) {
        setNavigationContentDescription(i6 != 0 ? getContext().getText(i6) : null);
    }

    public void setNavigationIcon(int i6) {
        setNavigationIcon(k9.c.E(getContext(), i6));
    }

    public void setNavigationOnClickListener(View.OnClickListener onClickListener) {
        f();
        this.f924j.setOnClickListener(onClickListener);
    }

    public void setOnMenuItemClickListener(q4 q4Var) {
        this.O = q4Var;
    }

    public void setOverflowIcon(Drawable drawable) {
        d();
        this.f919e.setOverflowIcon(drawable);
    }

    public void setPopupTheme(int i6) {
        if (this.f931q != i6) {
            this.f931q = i6;
            if (i6 == 0) {
                this.f930p = getContext();
            } else {
                this.f930p = new ContextThemeWrapper(getContext(), i6);
            }
        }
    }

    public void setSubtitle(int i6) {
        setSubtitle(getContext().getText(i6));
    }

    public void setSubtitleTextColor(int i6) {
        setSubtitleTextColor(ColorStateList.valueOf(i6));
    }

    public void setTitle(int i6) {
        setTitle(getContext().getText(i6));
    }

    public void setTitleAccessibilityEnabled(boolean z2) {
        if (z2) {
            AppCompatTextView appCompatTextView = this.f922h;
            if (appCompatTextView != null) {
                appCompatTextView.setImportantForAccessibility(1);
            }
            AppCompatTextView appCompatTextView2 = this.f923i;
            if (appCompatTextView2 != null) {
                appCompatTextView2.setImportantForAccessibility(1);
                return;
            }
            return;
        }
        AppCompatTextView appCompatTextView3 = this.f922h;
        if (appCompatTextView3 != null) {
            appCompatTextView3.setImportantForAccessibility(2);
        }
        AppCompatTextView appCompatTextView4 = this.f923i;
        if (appCompatTextView4 != null) {
            appCompatTextView4.setImportantForAccessibility(2);
        }
    }

    public void setTitleMarginBottom(int i6) {
        this.f938y = i6;
        requestLayout();
    }

    public void setTitleMarginEnd(int i6) {
        this.w = i6;
        requestLayout();
    }

    public void setTitleMarginStart(int i6) {
        this.f936v = i6;
        requestLayout();
    }

    public void setTitleMarginTop(int i6) {
        this.f937x = i6;
        requestLayout();
    }

    public void setTitleTextColor(int i6) {
        setTitleTextColor(ColorStateList.valueOf(i6));
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new p4(getContext(), attributeSet);
    }

    public void setCollapseContentDescription(CharSequence charSequence) {
        if (!TextUtils.isEmpty(charSequence)) {
            c();
        }
        AppCompatImageButton appCompatImageButton = this.f928n;
        if (appCompatImageButton != null) {
            appCompatImageButton.setContentDescription(charSequence);
            t4.a(this.f928n, charSequence);
            this.f927m = charSequence;
        }
    }

    public void setCollapseIcon(Drawable drawable) {
        if (drawable != null) {
            c();
            this.f928n.setImageDrawable(drawable);
        } else {
            AppCompatImageButton appCompatImageButton = this.f928n;
            if (appCompatImageButton != null) {
                appCompatImageButton.setImageDrawable(this.f926l);
            }
        }
    }

    public void setLogo(Drawable drawable) {
        if (drawable != null) {
            if (this.f925k == null) {
                this.f925k = new AppCompatImageView(getContext(), null);
            }
            if (!l(this.f925k)) {
                b(this.f925k, true);
            }
        } else {
            AppCompatImageView appCompatImageView = this.f925k;
            if (appCompatImageView != null && l(appCompatImageView)) {
                removeView(this.f925k);
                this.K.remove(this.f925k);
            }
        }
        AppCompatImageView appCompatImageView2 = this.f925k;
        if (appCompatImageView2 != null) {
            appCompatImageView2.setImageDrawable(drawable);
        }
    }

    public void setLogoDescription(CharSequence charSequence) {
        if (!TextUtils.isEmpty(charSequence) && this.f925k == null) {
            this.f925k = new AppCompatImageView(getContext(), null);
        }
        AppCompatImageView appCompatImageView = this.f925k;
        if (appCompatImageView != null) {
            appCompatImageView.setContentDescription(charSequence);
        }
    }

    public void setNavigationContentDescription(CharSequence charSequence) {
        if (!TextUtils.isEmpty(charSequence)) {
            f();
        }
        AppCompatImageButton appCompatImageButton = this.f924j;
        if (appCompatImageButton != null) {
            appCompatImageButton.setContentDescription(charSequence);
            t4.a(this.f924j, charSequence);
        }
    }

    public void setNavigationIcon(Drawable drawable) {
        if (drawable != null) {
            f();
            if (!l(this.f924j)) {
                b(this.f924j, true);
            }
        } else {
            AppCompatImageButton appCompatImageButton = this.f924j;
            if (appCompatImageButton != null && l(appCompatImageButton)) {
                removeView(this.f924j);
                this.K.remove(this.f924j);
            }
        }
        AppCompatImageButton appCompatImageButton2 = this.f924j;
        if (appCompatImageButton2 != null) {
            appCompatImageButton2.setImageDrawable(drawable);
            this.f920e0 = drawable;
        }
    }

    public void setSubtitle(CharSequence charSequence) {
        if (TextUtils.isEmpty(charSequence)) {
            AppCompatTextView appCompatTextView = this.f923i;
            if (appCompatTextView != null && l(appCompatTextView)) {
                removeView(this.f923i);
                this.K.remove(this.f923i);
            }
        } else {
            if (this.f923i == null) {
                Context context = getContext();
                AppCompatTextView appCompatTextView2 = new AppCompatTextView(context, null);
                this.f923i = appCompatTextView2;
                appCompatTextView2.setSingleLine();
                this.f923i.setEllipsize(TextUtils.TruncateAt.END);
                int i6 = this.f933s;
                if (i6 != 0) {
                    this.f923i.setTextAppearance(context, i6);
                }
                ColorStateList colorStateList = this.G;
                if (colorStateList != null) {
                    this.f923i.setTextColor(colorStateList);
                }
            }
            if (!l(this.f923i)) {
                b(this.f923i, true);
            }
        }
        AppCompatTextView appCompatTextView3 = this.f923i;
        if (appCompatTextView3 != null) {
            appCompatTextView3.setText(charSequence);
        }
        this.E = charSequence;
    }

    public void setSubtitleTextColor(ColorStateList colorStateList) {
        this.G = colorStateList;
        AppCompatTextView appCompatTextView = this.f923i;
        if (appCompatTextView != null) {
            appCompatTextView.setTextColor(colorStateList);
        }
    }

    public void setTitle(CharSequence charSequence) {
        if (TextUtils.isEmpty(charSequence)) {
            AppCompatTextView appCompatTextView = this.f922h;
            if (appCompatTextView != null && l(appCompatTextView)) {
                removeView(this.f922h);
                this.K.remove(this.f922h);
            }
        } else {
            if (this.f922h == null) {
                Context context = getContext();
                AppCompatTextView appCompatTextView2 = new AppCompatTextView(context, null);
                this.f922h = appCompatTextView2;
                appCompatTextView2.setSingleLine();
                this.f922h.setEllipsize(TextUtils.TruncateAt.END);
                int i6 = this.f932r;
                if (i6 != 0) {
                    this.f922h.setTextAppearance(context, i6);
                }
                ColorStateList colorStateList = this.F;
                if (colorStateList != null) {
                    this.f922h.setTextColor(colorStateList);
                }
            }
            if (!l(this.f922h)) {
                b(this.f922h, true);
            }
        }
        AppCompatTextView appCompatTextView3 = this.f922h;
        if (appCompatTextView3 != null) {
            appCompatTextView3.setText(charSequence);
        }
        this.D = charSequence;
    }

    public void setTitleTextColor(ColorStateList colorStateList) {
        this.F = colorStateList;
        AppCompatTextView appCompatTextView = this.f922h;
        if (appCompatTextView != null) {
            appCompatTextView.setTextColor(colorStateList);
        }
    }
}
