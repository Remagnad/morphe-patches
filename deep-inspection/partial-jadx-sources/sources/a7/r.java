package a7;

import android.text.method.PasswordTransformationMethod;
import android.view.View;
import android.widget.EditText;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class r extends m {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f245e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public EditText f246f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final e2.a f247g;

    public r(l lVar, int i6) {
        super(lVar);
        this.f245e = R.drawable.design_password_eye;
        this.f247g = new e2.a(8, this);
        if (i6 != 0) {
            this.f245e = i6;
        }
    }

    @Override // a7.m
    public final void b() {
        q();
    }

    @Override // a7.m
    public final int c() {
        return R.string.password_toggle_content_description;
    }

    @Override // a7.m
    public final int d() {
        return this.f245e;
    }

    @Override // a7.m
    public final View.OnClickListener f() {
        return this.f247g;
    }

    @Override // a7.m
    public final boolean k() {
        return true;
    }

    @Override // a7.m
    public final boolean l() {
        EditText editText = this.f246f;
        return !(editText != null && (editText.getTransformationMethod() instanceof PasswordTransformationMethod));
    }

    @Override // a7.m
    public final void m(EditText editText) {
        this.f246f = editText;
        q();
    }

    @Override // a7.m
    public final void r() {
        EditText editText = this.f246f;
        if (editText != null && (editText.getInputType() == 16 || editText.getInputType() == 128 || editText.getInputType() == 144 || editText.getInputType() == 224)) {
            this.f246f.setTransformationMethod(PasswordTransformationMethod.getInstance());
        }
    }

    @Override // a7.m
    public final void s() {
        EditText editText = this.f246f;
        if (editText != null) {
            editText.setTransformationMethod(PasswordTransformationMethod.getInstance());
        }
    }
}
