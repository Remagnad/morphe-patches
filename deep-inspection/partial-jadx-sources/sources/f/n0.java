package f;

import android.content.Context;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public class n0 extends androidx.activity.j implements s {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public l0 f10079i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final m0 f10080j;

    public n0(Context context, int i6) {
        int i10;
        if (i6 == 0) {
            TypedValue typedValue = new TypedValue();
            context.getTheme().resolveAttribute(R.attr.dialogTheme, typedValue, true);
            i10 = typedValue.resourceId;
        } else {
            i10 = i6;
        }
        super(context, i10);
        this.f10080j = new m0(this);
        w wVarC = c();
        if (i6 == 0) {
            TypedValue typedValue2 = new TypedValue();
            context.getTheme().resolveAttribute(R.attr.dialogTheme, typedValue2, true);
            i6 = typedValue2.resourceId;
        }
        ((l0) wVarC).Z = i6;
        wVarC.f();
    }

    @Override // androidx.activity.j, android.app.Dialog
    public final void addContentView(View view, ViewGroup.LayoutParams layoutParams) {
        c().a(view, layoutParams);
    }

    public final w c() {
        if (this.f10079i == null) {
            s0 s0Var = w.f10110e;
            this.f10079i = new l0(getContext(), getWindow(), this, this);
        }
        return this.f10079i;
    }

    final boolean d(KeyEvent keyEvent) {
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.app.Dialog, android.content.DialogInterface
    public final void dismiss() {
        super.dismiss();
        c().g();
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        getWindow().getDecorView();
        m0 m0Var = this.f10080j;
        if (m0Var == null) {
            return false;
        }
        return m0Var.superDispatchKeyEvent(keyEvent);
    }

    @Override // android.app.Dialog
    public final View findViewById(int i6) {
        l0 l0Var = (l0) c();
        l0Var.z();
        return l0Var.f10045r.findViewById(i6);
    }

    @Override // android.app.Dialog
    public final void invalidateOptionsMenu() {
        c().d();
    }

    @Override // androidx.activity.j, android.app.Dialog
    public void onCreate(Bundle bundle) {
        c().c();
        super.onCreate(bundle);
        c().f();
    }

    @Override // androidx.activity.j, android.app.Dialog
    public final void onStop() {
        super.onStop();
        c().i();
    }

    @Override // f.s
    public final void onSupportActionModeFinished(j.c cVar) {
    }

    @Override // f.s
    public final void onSupportActionModeStarted(j.c cVar) {
    }

    @Override // f.s
    public final j.c onWindowStartingSupportActionMode(j.b bVar) {
        return null;
    }

    @Override // androidx.activity.j, android.app.Dialog
    public void setContentView(int i6) {
        c().m(i6);
    }

    @Override // android.app.Dialog
    public void setTitle(CharSequence charSequence) {
        super.setTitle(charSequence);
        c().p(charSequence);
    }

    @Override // androidx.activity.j, android.app.Dialog
    public void setContentView(View view) {
        c().n(view);
    }

    @Override // androidx.activity.j, android.app.Dialog
    public void setContentView(View view, ViewGroup.LayoutParams layoutParams) {
        c().o(view, layoutParams);
    }

    @Override // android.app.Dialog
    public final void setTitle(int i6) {
        super.setTitle(i6);
        c().p(getContext().getString(i6));
    }
}
