package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.util.SparseBooleanArray;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.appcompat.view.menu.ActionMenuItemView;
import com.sec.android.app.launcher.R;
import java.text.NumberFormat;
import java.util.ArrayList;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class n implements k.z {
    public android.support.v4.media.j A;
    public j B;
    public final boolean D;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f1168e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Context f1169h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public k.l f1170i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final LayoutInflater f1171j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public k.y f1172k;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public k.b0 f1175n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public l f1176o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Drawable f1177p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f1178q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f1179r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f1180s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f1181t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f1182u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f1183v;
    public boolean w;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public i f1185y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public i f1186z;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f1173l = R.layout.sesl_action_menu_layout;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f1174m = R.layout.sesl_action_menu_item_layout;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final SparseBooleanArray f1184x = new SparseBooleanArray();
    public final f.u0 C = new f.u0(4, this);
    public final NumberFormat E = NumberFormat.getInstance(Locale.getDefault());

    public n(Context context) {
        this.f1168e = context;
        this.f1171j = LayoutInflater.from(context);
        this.D = context.getResources().getBoolean(R.bool.sesl_action_bar_text_item_mode);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final View a(k.n nVar, View view, ViewGroup viewGroup) {
        View actionView = nVar.getActionView();
        if (actionView == null || nVar.e()) {
            k.a0 a0Var = view instanceof k.a0 ? (k.a0) view : (k.a0) this.f1171j.inflate(this.f1174m, viewGroup, false);
            a0Var.c(nVar);
            ActionMenuItemView actionMenuItemView = (ActionMenuItemView) a0Var;
            actionMenuItemView.setItemInvoker((ActionMenuView) this.f1175n);
            if (this.B == null) {
                this.B = new j(this);
            }
            actionMenuItemView.setPopupCallback(this.B);
            actionView = (View) a0Var;
        }
        actionView.setVisibility(nVar.C ? 8 : 0);
        ViewGroup.LayoutParams layoutParams = actionView.getLayoutParams();
        if (!((ActionMenuView) viewGroup).checkLayoutParams(layoutParams)) {
            actionView.setLayoutParams(ActionMenuView.l(layoutParams));
        }
        return actionView;
    }

    @Override // k.z
    public final void b(k.l lVar, boolean z2) {
        h();
        i iVar = this.f1186z;
        if (iVar != null && iVar.b()) {
            iVar.f15993j.dismiss();
        }
        k.y yVar = this.f1172k;
        if (yVar != null) {
            yVar.b(lVar, z2);
        }
    }

    @Override // k.z
    public final /* bridge */ /* synthetic */ boolean c(k.n nVar) {
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // k.z
    public final boolean d(k.f0 f0Var) {
        View childAt;
        boolean z2;
        boolean z3 = false;
        if (f0Var == null || !f0Var.hasVisibleItems()) {
            return false;
        }
        k.f0 f0Var2 = f0Var;
        while (true) {
            k.l lVar = f0Var2.f15902z;
            if (lVar == this.f1170i) {
                break;
            }
            f0Var2 = (k.f0) lVar;
        }
        ViewGroup viewGroup = (ViewGroup) this.f1175n;
        if (viewGroup != null) {
            int childCount = viewGroup.getChildCount();
            int i6 = 0;
            while (true) {
                if (i6 >= childCount) {
                    childAt = 0;
                    break;
                }
                childAt = viewGroup.getChildAt(i6);
                if ((childAt instanceof k.a0) && ((k.a0) childAt).getItemData() == f0Var2.A) {
                    break;
                }
                i6++;
            }
        } else {
            childAt = 0;
            break;
        }
        if (childAt == 0) {
            return false;
        }
        f0Var.A.getClass();
        int size = f0Var.size();
        int i10 = 0;
        while (true) {
            if (i10 >= size) {
                z2 = false;
                break;
            }
            MenuItem item = f0Var.getItem(i10);
            if (item.isVisible() && item.getIcon() != null) {
                z2 = true;
                break;
            }
            i10++;
        }
        i iVar = new i(this, this.f1169h, f0Var, childAt);
        this.f1186z = iVar;
        iVar.f15991h = z2;
        k.e0 e0Var = iVar.f15993j;
        if (e0Var != null) {
            e0Var.f15884j.f15915k = z2;
        }
        if (iVar.b()) {
            z3 = true;
        } else if (iVar.f15989f != null) {
            iVar.d(0, 0, false, false);
            z3 = true;
        }
        if (!z3) {
            throw new IllegalStateException("MenuPopupHelper cannot be used without an anchor");
        }
        k.y yVar = this.f1172k;
        if (yVar != null) {
            yVar.g(f0Var);
        }
        return true;
    }

    @Override // k.z
    public final /* bridge */ /* synthetic */ boolean e(k.n nVar) {
        return false;
    }

    @Override // k.z
    public final boolean f() {
        int size;
        ArrayList arrayListL;
        int i6;
        boolean z2;
        k.l lVar = this.f1170i;
        if (lVar != null) {
            arrayListL = lVar.l();
            size = arrayListL.size();
        } else {
            size = 0;
            arrayListL = null;
        }
        int i10 = this.f1183v;
        int i11 = this.f1182u;
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 0);
        Object obj = this.f1175n;
        if (obj == null) {
            Log.d("ActionMenuPresenter", "mMenuView is null, maybe Menu has not been initialized.");
            return false;
        }
        ViewGroup viewGroup = (ViewGroup) obj;
        int i12 = 0;
        boolean z3 = false;
        int i13 = 0;
        int i14 = 0;
        while (true) {
            i6 = 2;
            z2 = true;
            if (i12 >= size) {
                break;
            }
            k.n nVar = (k.n) arrayListL.get(i12);
            int i15 = nVar.f15969y;
            if ((i15 & 2) == 2) {
                i13++;
            } else if ((i15 & 1) == 1) {
                i14++;
            } else {
                z3 = true;
            }
            if (this.w && nVar.C) {
                i10 = 0;
            }
            i12++;
        }
        if (this.f1179r && (z3 || i14 + i13 > i10)) {
            i10--;
        }
        int i16 = i10 - i13;
        SparseBooleanArray sparseBooleanArray = this.f1184x;
        sparseBooleanArray.clear();
        int i17 = 0;
        int i18 = 0;
        while (i17 < size) {
            k.n nVar2 = (k.n) arrayListL.get(i17);
            int i19 = nVar2.f15969y;
            boolean z9 = (i19 & 2) == i6 ? z2 : false;
            int i20 = nVar2.f15947b;
            if (z9) {
                View viewA = a(nVar2, null, viewGroup);
                viewA.measure(iMakeMeasureSpec, iMakeMeasureSpec);
                int measuredWidth = viewA.getMeasuredWidth();
                i11 -= measuredWidth;
                if (i18 == 0) {
                    i18 = measuredWidth;
                }
                if (i20 != 0) {
                    sparseBooleanArray.put(i20, z2);
                }
                nVar2.g(z2);
            } else {
                if ((i19 & 1) == z2 ? z2 : false) {
                    boolean z10 = sparseBooleanArray.get(i20);
                    boolean z11 = ((i16 > 0 || z10) && i11 > 0) ? z2 : false;
                    if (z11) {
                        View viewA2 = a(nVar2, null, viewGroup);
                        viewA2.measure(iMakeMeasureSpec, iMakeMeasureSpec);
                        int measuredWidth2 = viewA2.getMeasuredWidth();
                        i11 -= measuredWidth2;
                        if (i18 == 0) {
                            i18 = measuredWidth2;
                        }
                        z11 &= i11 >= 0;
                    }
                    if (z11 && i20 != 0) {
                        sparseBooleanArray.put(i20, true);
                    } else if (z10) {
                        sparseBooleanArray.put(i20, false);
                        for (int i21 = 0; i21 < i17; i21++) {
                            k.n nVar3 = (k.n) arrayListL.get(i21);
                            if (nVar3.f15947b == i20) {
                                if (nVar3.f()) {
                                    i16++;
                                }
                                nVar3.g(false);
                            }
                        }
                    }
                    if (z11) {
                        i16--;
                    }
                    nVar2.g(z11);
                } else {
                    nVar2.g(false);
                }
                i17++;
                i6 = 2;
                z2 = true;
            }
            i17++;
            i6 = 2;
            z2 = true;
        }
        return z2;
    }

    /* JADX WARN: Code duplicated, block: B:53:0x00c3  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // k.z
    public final void g() {
        boolean z2;
        k.b0 b0Var;
        String str;
        int dimension;
        int dimension2;
        int i6;
        boolean z3;
        ViewGroup viewGroup = (ViewGroup) this.f1175n;
        ArrayList arrayList = null;
        if (viewGroup != null) {
            k.l lVar = this.f1170i;
            if (lVar != null) {
                lVar.i();
                ArrayList arrayListL = this.f1170i.l();
                int size = arrayListL.size();
                i6 = 0;
                for (int i10 = 0; i10 < size; i10++) {
                    k.n nVar = (k.n) arrayListL.get(i10);
                    if (nVar.f()) {
                        View childAt = viewGroup.getChildAt(i6);
                        k.n itemData = childAt instanceof k.a0 ? ((k.a0) childAt).getItemData() : null;
                        View viewA = a(nVar, childAt, viewGroup);
                        if (nVar != itemData) {
                            viewA.setPressed(false);
                            viewA.jumpDrawablesToCurrentState();
                        }
                        if (viewA != childAt) {
                            ViewGroup viewGroup2 = (ViewGroup) viewA.getParent();
                            if (viewGroup2 != null) {
                                viewGroup2.removeView(viewA);
                            }
                            ((ViewGroup) this.f1175n).addView(viewA, i6);
                        }
                        i6++;
                    }
                }
            } else {
                i6 = 0;
            }
            while (i6 < viewGroup.getChildCount()) {
                if (viewGroup.getChildAt(i6) == this.f1176o) {
                    z3 = false;
                } else {
                    viewGroup.removeViewAt(i6);
                    z3 = true;
                }
                if (!z3) {
                    i6++;
                }
            }
        }
        Object obj = this.f1175n;
        if (obj != null) {
            ((View) obj).requestLayout();
        }
        k.l lVar2 = this.f1170i;
        if (lVar2 != null) {
            lVar2.i();
            ArrayList arrayList2 = lVar2.f15928i;
            int size2 = arrayList2.size();
            for (int i11 = 0; i11 < size2; i11++) {
                k.o oVar = ((k.n) arrayList2.get(i11)).A;
            }
        }
        k.l lVar3 = this.f1170i;
        if (lVar3 != null) {
            lVar3.i();
            arrayList = lVar3.f15929j;
        }
        if (!this.f1179r || arrayList == null) {
            z2 = false;
        } else {
            int size3 = arrayList.size();
            if (size3 == 1) {
                z2 = !((k.n) arrayList.get(0)).C;
            } else if (size3 > 0) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        if (z2) {
            if (this.f1176o == null) {
                l lVar4 = new l(this, this.f1168e);
                this.f1176o = lVar4;
                lVar4.setId(R.id.sesl_action_bar_overflow_button);
            }
            ViewGroup viewGroup3 = (ViewGroup) this.f1176o.getParent();
            if (viewGroup3 != this.f1175n) {
                if (viewGroup3 != null) {
                    viewGroup3.removeView(this.f1176o);
                }
                ActionMenuView actionMenuView = (ActionMenuView) this.f1175n;
                if (actionMenuView != null) {
                    l lVar5 = this.f1176o;
                    int i12 = ActionMenuView.P;
                    p pVar = new p();
                    ((LinearLayout.LayoutParams) pVar).gravity = 16;
                    pVar.f1207a = true;
                    actionMenuView.addView(lVar5, pVar);
                }
            }
        } else {
            l lVar6 = this.f1176o;
            if (lVar6 != null) {
                Object parent = lVar6.getParent();
                Object obj2 = this.f1175n;
                if (parent == obj2) {
                    if (obj2 != null) {
                        ((ViewGroup) obj2).removeView(this.f1176o);
                    }
                    if (j()) {
                        h();
                    }
                }
            }
        }
        if (this.f1176o != null && (b0Var = this.f1175n) != null) {
            ActionMenuView actionMenuView2 = (ActionMenuView) b0Var;
            String overflowBadgeText = actionMenuView2.getOverflowBadgeText();
            l lVar7 = this.f1176o;
            int sumOfDigitsInBadges = actionMenuView2.getSumOfDigitsInBadges();
            lVar7.getClass();
            if (sumOfDigitsInBadges > 99) {
                sumOfDigitsInBadges = 99;
            }
            ViewGroup viewGroup4 = lVar7.f1127e;
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) viewGroup4.getLayoutParams();
            if (overflowBadgeText != null) {
                dimension = (int) lVar7.getResources().getDimension(R.dimen.sesl_menu_item_badge_size);
                dimension2 = (int) lVar7.getResources().getDimension(R.dimen.sesl_menu_item_badge_size);
                str = "";
            } else {
                str = lVar7.f1132l.E.format(sumOfDigitsInBadges);
                dimension = (int) ((lVar7.getResources().getDimension(R.dimen.sesl_badge_additional_width) * str.length()) + lVar7.getResources().getDimension(R.dimen.sesl_badge_default_width));
                dimension2 = (int) (lVar7.getResources().getDimension(R.dimen.sesl_badge_additional_width) + lVar7.getResources().getDimension(R.dimen.sesl_badge_default_width));
                marginLayoutParams.topMargin = (int) lVar7.getResources().getDimension(R.dimen.sesl_menu_item_number_badge_top_margin);
                marginLayoutParams.setMarginEnd((int) lVar7.getResources().getDimension(R.dimen.sesl_menu_item_number_badge_end_margin));
            }
            lVar7.f1128h.setText(str);
            marginLayoutParams.width = dimension;
            marginLayoutParams.height = dimension2;
            viewGroup4.setLayoutParams(marginLayoutParams);
            viewGroup4.setVisibility(sumOfDigitsInBadges <= 0 ? 8 : 0);
            int visibility = viewGroup4.getVisibility();
            View view = lVar7.f1129i;
            if (visibility == 0) {
                if (view instanceof k) {
                    view.setContentDescription(lVar7.f1131k);
                }
            } else if (view instanceof k) {
                view.setContentDescription(lVar7.f1130j);
            }
        }
        l lVar8 = this.f1176o;
        if ((lVar8 == null || lVar8.getVisibility() != 0) && j()) {
            h();
        }
        k.b0 b0Var2 = this.f1175n;
        if (b0Var2 != null) {
            ((ActionMenuView) b0Var2).setOverflowReserved(this.f1179r);
        }
    }

    public final boolean h() {
        Object obj;
        android.support.v4.media.j jVar = this.A;
        if (jVar != null && (obj = this.f1175n) != null) {
            ((View) obj).removeCallbacks(jVar);
            this.A = null;
            return true;
        }
        i iVar = this.f1185y;
        if (iVar == null) {
            return false;
        }
        if (iVar.b()) {
            iVar.f15993j.dismiss();
        }
        return true;
    }

    @Override // k.z
    public final void i(Context context, k.l lVar) {
        int i6;
        this.f1169h = context;
        LayoutInflater.from(context);
        this.f1170i = lVar;
        Resources resources = context.getResources();
        if (!this.f1180s) {
            this.f1179r = true;
        }
        this.f1181t = (int) (context.getResources().getDisplayMetrics().widthPixels * 0.7f);
        Configuration configuration = context.getResources().getConfiguration();
        int i10 = configuration.screenWidthDp;
        int i11 = configuration.screenHeightDp;
        if (configuration.smallestScreenWidthDp > 600 || i10 > 600 || ((i10 > 960 && i11 > 720) || (i10 > 720 && i11 > 960))) {
            i6 = 5;
        } else if (i10 >= 500 || ((i10 > 640 && i11 > 480) || (i10 > 480 && i11 > 640))) {
            i6 = 4;
        } else {
            i6 = i10 >= 360 ? 3 : 2;
        }
        this.f1183v = i6;
        int measuredWidth = this.f1181t;
        if (this.f1179r) {
            if (this.f1176o == null) {
                l lVar2 = new l(this, this.f1168e);
                this.f1176o = lVar2;
                lVar2.setId(R.id.sesl_action_bar_overflow_button);
                if (this.f1178q) {
                    if (this.D) {
                        ((AppCompatImageView) this.f1176o.f1129i).setImageDrawable(this.f1177p);
                    }
                    this.f1177p = null;
                    this.f1178q = false;
                }
                int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 0);
                this.f1176o.measure(iMakeMeasureSpec, iMakeMeasureSpec);
            }
            measuredWidth -= this.f1176o.getMeasuredWidth();
        } else {
            this.f1176o = null;
        }
        this.f1182u = measuredWidth;
        float f10 = resources.getDisplayMetrics().density;
    }

    public final boolean j() {
        i iVar = this.f1185y;
        return iVar != null && iVar.b();
    }

    public final void k() {
        int i6;
        l lVar;
        Context context = this.f1169h;
        Configuration configuration = context.getResources().getConfiguration();
        int i10 = configuration.screenWidthDp;
        int i11 = configuration.screenHeightDp;
        if (configuration.smallestScreenWidthDp > 600 || i10 > 600 || ((i10 > 960 && i11 > 720) || (i10 > 720 && i11 > 960))) {
            i6 = 5;
        } else if (i10 >= 500 || ((i10 > 640 && i11 > 480) || (i10 > 480 && i11 > 640))) {
            i6 = 4;
        } else {
            i6 = i10 >= 360 ? 3 : 2;
        }
        this.f1183v = i6;
        int i12 = (int) (context.getResources().getDisplayMetrics().widthPixels * 0.7f);
        this.f1181t = i12;
        if (!this.f1179r || (lVar = this.f1176o) == null) {
            this.f1182u = i12;
        } else {
            this.f1182u = i12 - lVar.getMeasuredWidth();
        }
        k.l lVar2 = this.f1170i;
        if (lVar2 != null) {
            lVar2.p(true);
        }
    }

    public final boolean l() {
        k.l lVar;
        if (!this.f1179r || j() || (lVar = this.f1170i) == null || this.f1175n == null || this.A != null) {
            return false;
        }
        lVar.i();
        if (lVar.f15929j.isEmpty()) {
            return false;
        }
        android.support.v4.media.j jVar = new android.support.v4.media.j(1, this, new i(this, this.f1169h, this.f1170i, this.f1176o));
        this.A = jVar;
        ((View) this.f1175n).post(jVar);
        return true;
    }
}
