package f;

import android.content.Context;
import android.graphics.drawable.ColorDrawable;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.Window;
import androidx.appcompat.widget.ActionMenuView;
import androidx.appcompat.widget.Toolbar;
import androidx.appcompat.widget.o4;
import androidx.appcompat.widget.s4;
import java.util.ArrayList;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class x0 extends b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final s4 f10123a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Window.Callback f10124b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final v0 f10125c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f10126d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f10127e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f10128f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ArrayList f10129g = new ArrayList();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final androidx.activity.e f10130h = new androidx.activity.e(2, this);

    public x0(Toolbar toolbar, CharSequence charSequence, f0 f0Var) {
        v0 v0Var = new v0(this);
        toolbar.getClass();
        s4 s4Var = new s4(toolbar, false);
        this.f10123a = s4Var;
        f0Var.getClass();
        this.f10124b = f0Var;
        s4Var.f1301k = f0Var;
        toolbar.setOnMenuItemClickListener(v0Var);
        if (!s4Var.f1297g) {
            s4Var.f1298h = charSequence;
            if ((s4Var.f1292b & 8) != 0) {
                toolbar.setTitle(charSequence);
                if (s4Var.f1297g) {
                    y0.y0.k(toolbar.getRootView(), charSequence);
                }
            }
        }
        this.f10125c = new v0(this);
    }

    @Override // f.b
    public final boolean a() {
        ActionMenuView actionMenuView = this.f10123a.f1291a.f919e;
        if (actionMenuView == null) {
            return false;
        }
        androidx.appcompat.widget.n nVar = actionMenuView.f777z;
        return nVar != null && nVar.h();
    }

    @Override // f.b
    public final boolean b() {
        o4 o4Var = this.f10123a.f1291a.S;
        if (!((o4Var == null || o4Var.f1205h == null) ? false : true)) {
            return false;
        }
        k.n nVar = o4Var == null ? null : o4Var.f1205h;
        if (nVar != null) {
            nVar.collapseActionView();
        }
        return true;
    }

    @Override // f.b
    public final void c(boolean z2) {
        if (z2 == this.f10128f) {
            return;
        }
        this.f10128f = z2;
        ArrayList arrayList = this.f10129g;
        if (arrayList.size() <= 0) {
            return;
        }
        android.support.v4.media.e.w(arrayList.get(0));
        throw null;
    }

    @Override // f.b
    public final int d() {
        return this.f10123a.f1292b;
    }

    @Override // f.b
    public final Context e() {
        return this.f10123a.a();
    }

    @Override // f.b
    public final boolean f() {
        s4 s4Var = this.f10123a;
        Toolbar toolbar = s4Var.f1291a;
        androidx.activity.e eVar = this.f10130h;
        toolbar.removeCallbacks(eVar);
        Toolbar toolbar2 = s4Var.f1291a;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.k0.m(toolbar2, eVar);
        return true;
    }

    @Override // f.b
    public final void g() {
    }

    @Override // f.b
    public final void h() {
        this.f10123a.f1291a.removeCallbacks(this.f10130h);
    }

    @Override // f.b
    public final boolean i(int i6, KeyEvent keyEvent) {
        Menu menuY = y();
        if (menuY == null) {
            return false;
        }
        menuY.setQwertyMode(KeyCharacterMap.load(keyEvent != null ? keyEvent.getDeviceId() : -1).getKeyboardType() != 1);
        return menuY.performShortcut(i6, keyEvent, 0);
    }

    @Override // f.b
    public final boolean j(KeyEvent keyEvent) {
        if (keyEvent.getAction() == 1) {
            k();
        }
        return true;
    }

    @Override // f.b
    public final boolean k() {
        s4 s4Var = this.f10123a;
        if (s4Var.b()) {
            return true;
        }
        ActionMenuView actionMenuView = s4Var.f1291a.f919e;
        if (actionMenuView != null) {
            androidx.appcompat.widget.n nVar = actionMenuView.f777z;
            if (nVar != null && nVar.l()) {
                return true;
            }
        }
        return false;
    }

    @Override // f.b
    public final void l(ColorDrawable colorDrawable) {
        s4 s4Var = this.f10123a;
        s4Var.getClass();
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.k0.q(s4Var.f1291a, colorDrawable);
    }

    @Override // f.b
    public final void m(boolean z2) {
    }

    @Override // f.b
    public final void n(boolean z2) {
        p(4, 4);
    }

    @Override // f.b
    public final void o() {
        p(12, -1);
    }

    @Override // f.b
    public final void p(int i6, int i10) {
        s4 s4Var = this.f10123a;
        s4Var.c((i6 & i10) | ((~i10) & s4Var.f1292b));
    }

    @Override // f.b
    public final void q() {
        p(0, 2);
    }

    @Override // f.b
    public final void r(boolean z2) {
        p(z2 ? 8 : 0, 8);
    }

    @Override // f.b
    public final void s(boolean z2) {
    }

    @Override // f.b
    public final void t(ColorDrawable colorDrawable) {
    }

    @Override // f.b
    public final void u(int i6) {
        s4 s4Var = this.f10123a;
        CharSequence text = i6 != 0 ? s4Var.a().getText(i6) : null;
        s4Var.f1297g = true;
        s4Var.f1298h = text;
        if ((s4Var.f1292b & 8) != 0) {
            Toolbar toolbar = s4Var.f1291a;
            toolbar.setTitle(text);
            if (s4Var.f1297g) {
                y0.y0.k(toolbar.getRootView(), text);
            }
        }
    }

    @Override // f.b
    public final void v(String str) {
        s4 s4Var = this.f10123a;
        s4Var.f1297g = true;
        s4Var.f1298h = str;
        if ((s4Var.f1292b & 8) != 0) {
            Toolbar toolbar = s4Var.f1291a;
            toolbar.setTitle(str);
            if (s4Var.f1297g) {
                y0.y0.k(toolbar.getRootView(), str);
            }
        }
    }

    @Override // f.b
    public final void w(CharSequence charSequence) {
        s4 s4Var = this.f10123a;
        if (s4Var.f1297g) {
            return;
        }
        s4Var.f1298h = charSequence;
        if ((s4Var.f1292b & 8) != 0) {
            Toolbar toolbar = s4Var.f1291a;
            toolbar.setTitle(charSequence);
            if (s4Var.f1297g) {
                y0.y0.k(toolbar.getRootView(), charSequence);
            }
        }
    }

    public final Menu y() {
        boolean z2 = this.f10127e;
        s4 s4Var = this.f10123a;
        if (!z2) {
            w0 w0Var = new w0(this);
            u0 u0Var = new u0(1, this);
            Toolbar toolbar = s4Var.f1291a;
            toolbar.T = w0Var;
            toolbar.U = u0Var;
            ActionMenuView actionMenuView = toolbar.f919e;
            if (actionMenuView != null) {
                actionMenuView.A = w0Var;
                actionMenuView.B = u0Var;
            }
            this.f10127e = true;
        }
        return s4Var.f1291a.getMenu();
    }
}
