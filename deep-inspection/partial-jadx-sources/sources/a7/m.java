package a7;

import android.content.Context;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.widget.EditText;
import com.google.android.material.internal.CheckableImageButton;
import com.google.android.material.textfield.TextInputLayout;

/* JADX INFO: loaded from: classes.dex */
public abstract class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextInputLayout f205a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l f206b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Context f207c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CheckableImageButton f208d;

    public m(l lVar) {
        this.f205a = lVar.f186e;
        this.f206b = lVar;
        this.f207c = lVar.getContext();
        this.f208d = lVar.f192m;
    }

    public void a() {
    }

    public void b() {
    }

    public int c() {
        return 0;
    }

    public int d() {
        return 0;
    }

    public View.OnFocusChangeListener e() {
        return null;
    }

    public View.OnClickListener f() {
        return null;
    }

    public View.OnFocusChangeListener g() {
        return null;
    }

    public z0.d h() {
        return null;
    }

    public boolean i(int i6) {
        return true;
    }

    public boolean j() {
        return false;
    }

    public boolean k() {
        return this instanceof i;
    }

    public boolean l() {
        return false;
    }

    public void m(EditText editText) {
    }

    public void n(z0.g gVar) {
    }

    public void o(AccessibilityEvent accessibilityEvent) {
    }

    public void p(boolean z2) {
    }

    public final void q() {
        this.f206b.e(false);
    }

    public abstract void r();

    public void s() {
    }
}
