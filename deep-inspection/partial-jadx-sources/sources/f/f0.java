package f;

import android.view.ActionMode;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.SearchEvent;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityEvent;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class f0 implements Window.Callback {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Window.Callback f9962e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public v0 f9963h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f9964i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f9965j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f9966k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ l0 f9967l;

    public f0(l0 l0Var, Window.Callback callback) {
        this.f9967l = l0Var;
        if (callback == null) {
            throw new IllegalArgumentException("Window callback may not be null");
        }
        this.f9962e = callback;
    }

    public final void a(Window.Callback callback) {
        try {
            this.f9964i = true;
            callback.onContentChanged();
        } finally {
            this.f9964i = false;
        }
    }

    @Override // android.view.Window.Callback
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final boolean dispatchGenericMotionEvent(MotionEvent motionEvent) {
        return this.f9962e.dispatchGenericMotionEvent(motionEvent);
    }

    public final boolean c(KeyEvent keyEvent) {
        return this.f9962e.dispatchKeyEvent(keyEvent);
    }

    public final boolean d(KeyEvent keyEvent) {
        return this.f9962e.dispatchKeyShortcutEvent(keyEvent);
    }

    @Override // android.view.Window.Callback
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        if (this.f9965j) {
            return this.f9962e.dispatchKeyEvent(keyEvent);
        }
        return this.f9967l.x(keyEvent) || c(keyEvent);
    }

    @Override // android.view.Window.Callback
    public final boolean dispatchKeyShortcutEvent(KeyEvent keyEvent) {
        boolean z2;
        if (d(keyEvent)) {
            return true;
        }
        int keyCode = keyEvent.getKeyCode();
        l0 l0Var = this.f9967l;
        l0Var.E();
        b bVar = l0Var.f10048u;
        if (bVar == null || !bVar.i(keyCode, keyEvent)) {
            k0 k0Var = l0Var.S;
            if (k0Var == null || !l0Var.I(k0Var, keyEvent.getKeyCode(), keyEvent)) {
                if (l0Var.S == null) {
                    k0 k0VarC = l0Var.C(0);
                    l0Var.J(k0VarC, keyEvent);
                    boolean zI = l0Var.I(k0VarC, keyEvent.getKeyCode(), keyEvent);
                    k0VarC.f10018k = false;
                    if (zI) {
                    }
                }
                z2 = false;
            } else {
                k0 k0Var2 = l0Var.S;
                if (k0Var2 != null) {
                    k0Var2.f10019l = true;
                }
            }
            z2 = true;
        } else {
            z2 = true;
        }
        return z2;
    }

    @Override // android.view.Window.Callback
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public final boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        return this.f9962e.dispatchPopulateAccessibilityEvent(accessibilityEvent);
    }

    @Override // android.view.Window.Callback
    /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        return this.f9962e.dispatchTouchEvent(motionEvent);
    }

    @Override // android.view.Window.Callback
    /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
    public final boolean dispatchTrackballEvent(MotionEvent motionEvent) {
        return this.f9962e.dispatchTrackballEvent(motionEvent);
    }

    @Override // android.view.Window.Callback
    /* JADX INFO: renamed from: h, reason: merged with bridge method [inline-methods] */
    public final void onActionModeFinished(ActionMode actionMode) {
        this.f9962e.onActionModeFinished(actionMode);
    }

    @Override // android.view.Window.Callback
    /* JADX INFO: renamed from: i, reason: merged with bridge method [inline-methods] */
    public final void onActionModeStarted(ActionMode actionMode) {
        this.f9962e.onActionModeStarted(actionMode);
    }

    @Override // android.view.Window.Callback
    /* JADX INFO: renamed from: j, reason: merged with bridge method [inline-methods] */
    public final void onAttachedToWindow() {
        this.f9962e.onAttachedToWindow();
    }

    public final boolean k(int i6, Menu menu) {
        return this.f9962e.onCreatePanelMenu(i6, menu);
    }

    public final View l(int i6) {
        return this.f9962e.onCreatePanelView(i6);
    }

    @Override // android.view.Window.Callback
    /* JADX INFO: renamed from: m, reason: merged with bridge method [inline-methods] */
    public final void onDetachedFromWindow() {
        this.f9962e.onDetachedFromWindow();
    }

    @Override // android.view.Window.Callback
    /* JADX INFO: renamed from: n, reason: merged with bridge method [inline-methods] */
    public final boolean onMenuItemSelected(int i6, MenuItem menuItem) {
        return this.f9962e.onMenuItemSelected(i6, menuItem);
    }

    public final boolean o(int i6, Menu menu) {
        return this.f9962e.onMenuOpened(i6, menu);
    }

    @Override // android.view.Window.Callback
    public final void onContentChanged() {
        if (this.f9964i) {
            this.f9962e.onContentChanged();
        }
    }

    @Override // android.view.Window.Callback
    public final boolean onCreatePanelMenu(int i6, Menu menu) {
        if (i6 != 0 || (menu instanceof k.l)) {
            return k(i6, menu);
        }
        return false;
    }

    @Override // android.view.Window.Callback
    public final View onCreatePanelView(int i6) {
        v0 v0Var = this.f9963h;
        if (v0Var != null) {
            View view = i6 == 0 ? new View(v0Var.f10109a.f10123a.a()) : null;
            if (view != null) {
                return view;
            }
        }
        return l(i6);
    }

    @Override // android.view.Window.Callback
    public final boolean onMenuOpened(int i6, Menu menu) {
        o(i6, menu);
        l0 l0Var = this.f9967l;
        if (i6 == 108) {
            l0Var.E();
            b bVar = l0Var.f10048u;
            if (bVar != null) {
                bVar.c(true);
            }
        } else {
            l0Var.getClass();
        }
        return true;
    }

    @Override // android.view.Window.Callback
    public final void onPanelClosed(int i6, Menu menu) {
        if (this.f9966k) {
            this.f9962e.onPanelClosed(i6, menu);
            return;
        }
        p(i6, menu);
        l0 l0Var = this.f9967l;
        if (i6 == 108) {
            l0Var.E();
            b bVar = l0Var.f10048u;
            if (bVar != null) {
                bVar.c(false);
                return;
            }
            return;
        }
        if (i6 != 0) {
            l0Var.getClass();
            return;
        }
        k0 k0VarC = l0Var.C(i6);
        if (k0VarC.f10020m) {
            l0Var.v(k0VarC, false);
        }
    }

    @Override // android.view.Window.Callback
    public final boolean onPreparePanel(int i6, View view, Menu menu) {
        k.l lVar = menu instanceof k.l ? (k.l) menu : null;
        if (i6 == 0 && lVar == null) {
            return false;
        }
        if (lVar != null) {
            lVar.f15942x = true;
        }
        v0 v0Var = this.f9963h;
        if (v0Var != null && i6 == 0) {
            x0 x0Var = v0Var.f10109a;
            if (!x0Var.f10126d) {
                x0Var.f10123a.f1302l = true;
                x0Var.f10126d = true;
            }
        }
        boolean zR = r(i6, view, menu);
        if (lVar != null) {
            lVar.f15942x = false;
        }
        return zR;
    }

    @Override // android.view.Window.Callback
    public final void onProvideKeyboardShortcuts(List list, Menu menu, int i6) {
        k.l lVar = this.f9967l.C(0).f10015h;
        if (lVar != null) {
            s(list, lVar, i6);
        } else {
            s(list, menu, i6);
        }
    }

    @Override // android.view.Window.Callback
    public final ActionMode onWindowStartingActionMode(ActionMode.Callback callback) {
        return null;
    }

    public final void p(int i6, Menu menu) {
        this.f9962e.onPanelClosed(i6, menu);
    }

    @Override // android.view.Window.Callback
    /* JADX INFO: renamed from: q, reason: merged with bridge method [inline-methods] */
    public final void onPointerCaptureChanged(boolean z2) {
        j.p.a(this.f9962e, z2);
    }

    public final boolean r(int i6, View view, Menu menu) {
        return this.f9962e.onPreparePanel(i6, view, menu);
    }

    public final void s(List list, Menu menu, int i6) {
        j.o.a(this.f9962e, list, menu, i6);
    }

    @Override // android.view.Window.Callback
    /* JADX INFO: renamed from: t, reason: merged with bridge method [inline-methods] */
    public final boolean onSearchRequested() {
        return this.f9962e.onSearchRequested();
    }

    @Override // android.view.Window.Callback
    /* JADX INFO: renamed from: u, reason: merged with bridge method [inline-methods] */
    public final boolean onSearchRequested(SearchEvent searchEvent) {
        return j.n.a(this.f9962e, searchEvent);
    }

    @Override // android.view.Window.Callback
    /* JADX INFO: renamed from: v, reason: merged with bridge method [inline-methods] */
    public final void onWindowAttributesChanged(WindowManager.LayoutParams layoutParams) {
        this.f9962e.onWindowAttributesChanged(layoutParams);
    }

    @Override // android.view.Window.Callback
    /* JADX INFO: renamed from: w, reason: merged with bridge method [inline-methods] */
    public final void onWindowFocusChanged(boolean z2) {
        this.f9962e.onWindowFocusChanged(z2);
    }

    public final ActionMode x(ActionMode.Callback callback, int i6) {
        return j.n.b(this.f9962e, callback, i6);
    }

    @Override // android.view.Window.Callback
    public final ActionMode onWindowStartingActionMode(ActionMode.Callback callback, int i6) {
        l0 l0Var = this.f9967l;
        l0Var.getClass();
        if (i6 != 0) {
            return x(callback, i6);
        }
        w8.h0 h0Var = new w8.h0(l0Var.f10044q, callback);
        j.c cVarQ = l0Var.q(h0Var);
        if (cVarQ != null) {
            return h0Var.p(cVarQ);
        }
        return null;
    }
}
