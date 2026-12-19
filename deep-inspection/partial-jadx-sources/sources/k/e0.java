package k;

import android.R;
import android.content.Context;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.PopupWindow;
import androidx.appcompat.widget.c2;
import androidx.appcompat.widget.l1;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends u implements PopupWindow.OnDismissListener, View.OnKeyListener {
    public boolean A;
    public int B;
    public boolean D;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f15882h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final l f15883i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final i f15884j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f15885k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f15886l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f15887m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f15888n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final c2 f15889o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final boolean f15890p;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final e f15893s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final f f15894t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public PopupWindow.OnDismissListener f15895u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public View f15896v;
    public View w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public y f15897x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public ViewTreeObserver f15898y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f15899z;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public l1 f15891q = null;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f15892r = true;
    public int C = 0;

    public e0(int i6, int i10, Context context, View view, l lVar, boolean z2) {
        boolean z3 = false;
        this.f15890p = false;
        int i11 = 1;
        this.f15893s = new e(i11, this);
        this.f15894t = new f(i11, this);
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(R.attr.popupTheme, typedValue, false);
        if (typedValue.data != 0) {
            this.f15882h = new j.f(context, typedValue.data);
        } else {
            this.f15882h = context;
        }
        this.f15883i = lVar;
        this.f15890p = lVar instanceof f0;
        this.f15885k = z2;
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        int size = lVar.size();
        for (int i12 = 0; i12 < size; i12++) {
            if ((((n) this.f15883i.getItem(i12)).f15968x & 4) != 0) {
                z3 = true;
                break;
            }
        }
        if (z3) {
            this.f15884j = new i(lVar, layoutInflaterFrom, this.f15885k, com.sec.android.app.launcher.R.layout.sesl_popup_sub_menu_item_layout);
        } else {
            this.f15884j = new i(lVar, layoutInflaterFrom, this.f15885k, com.sec.android.app.launcher.R.layout.sesl_popup_menu_item_layout);
        }
        this.f15887m = i6;
        this.f15888n = i10;
        this.f15886l = context.getResources().getDisplayMetrics().widthPixels - (this.f15882h.getResources().getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_menu_popup_offset_horizontal) * 2);
        this.f15896v = view;
        c2 c2Var = new c2(this.f15882h, i6, i10);
        this.f15889o = c2Var;
        c2Var.E = this.f15885k;
        lVar.b(this, context);
    }

    @Override // k.d0
    public final boolean a() {
        return !this.f15899z && this.f15889o.a();
    }

    @Override // k.z
    public final void b(l lVar, boolean z2) {
        if (lVar != this.f15883i) {
            return;
        }
        dismiss();
        y yVar = this.f15897x;
        if (yVar != null) {
            yVar.b(lVar, z2);
        }
    }

    @Override // k.z
    public final boolean d(f0 f0Var) {
        MenuItem item;
        if (f0Var.hasVisibleItems()) {
            x xVar = new x(this.f15887m, this.f15888n, this.f15882h, this.w, f0Var, this.f15885k);
            y yVar = this.f15897x;
            xVar.f15992i = yVar;
            e0 e0Var = xVar.f15993j;
            if (e0Var != null) {
                e0Var.f15897x = yVar;
            }
            boolean zK = u.k(f0Var);
            xVar.f15991h = zK;
            e0 e0Var2 = xVar.f15993j;
            if (e0Var2 != null) {
                e0Var2.f15884j.f15915k = zK;
            }
            xVar.f15994k = this.f15895u;
            View childAt = null;
            this.f15895u = null;
            l lVar = this.f15883i;
            int size = lVar.size();
            int i6 = 0;
            while (true) {
                if (i6 >= size) {
                    item = null;
                    break;
                }
                item = lVar.getItem(i6);
                if (item.hasSubMenu() && f0Var == item.getSubMenu()) {
                    break;
                }
                i6++;
            }
            i iVar = this.f15884j;
            int count = iVar.getCount();
            int i10 = 0;
            while (true) {
                if (i10 >= count) {
                    i10 = -1;
                    break;
                }
                if (item == iVar.getItem(i10)) {
                    break;
                }
                i10++;
            }
            l1 l1Var = this.f15891q;
            if (l1Var != null) {
                int firstVisiblePosition = i10 - l1Var.getFirstVisiblePosition();
                if (firstVisiblePosition >= 0) {
                    this.f15891q.getChildCount();
                }
                childAt = this.f15891q.getChildAt(firstVisiblePosition);
            }
            if (childAt != null) {
                childAt.getMeasuredHeight();
            }
            xVar.f15990g = this.C;
            lVar.c(false);
            if (xVar.e(0, 0)) {
                y yVar2 = this.f15897x;
                if (yVar2 == null) {
                    return true;
                }
                yVar2.g(f0Var);
                return true;
            }
        }
        return false;
    }

    @Override // k.d0
    public final void dismiss() {
        if (a()) {
            this.f15889o.dismiss();
        }
    }

    @Override // k.z
    public final boolean f() {
        return false;
    }

    @Override // k.z
    public final void g() {
        this.A = false;
        i iVar = this.f15884j;
        if (iVar != null) {
            iVar.notifyDataSetChanged();
        }
    }

    @Override // k.d0
    public final l1 h() {
        return this.f15889o.f1363i;
    }

    @Override // android.widget.PopupWindow.OnDismissListener
    public final void onDismiss() {
        this.f15899z = true;
        this.f15883i.c(true);
        ViewTreeObserver viewTreeObserver = this.f15898y;
        if (viewTreeObserver != null) {
            if (!viewTreeObserver.isAlive()) {
                this.f15898y = this.w.getViewTreeObserver();
            }
            this.f15898y.removeGlobalOnLayoutListener(this.f15893s);
            this.f15898y = null;
        }
        this.w.removeOnAttachStateChangeListener(this.f15894t);
        PopupWindow.OnDismissListener onDismissListener = this.f15895u;
        if (onDismissListener != null) {
            onDismissListener.onDismiss();
        }
    }

    @Override // android.view.View.OnKeyListener
    public final boolean onKey(View view, int i6, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 1 || i6 != 82) {
            return false;
        }
        dismiss();
        return true;
    }
}
