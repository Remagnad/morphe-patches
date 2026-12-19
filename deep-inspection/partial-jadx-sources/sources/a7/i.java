package a7;

import android.animation.ValueAnimator;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.LinearInterpolator;
import android.widget.AutoCompleteTextView;
import android.widget.EditText;
import android.widget.Spinner;
import com.google.android.material.textfield.TextInputLayout;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class i extends m {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AutoCompleteTextView f173e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final e2.a f174f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final b f175g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final n0.f f176h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f177i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f178j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f179k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f180l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public AccessibilityManager f181m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ValueAnimator f182n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ValueAnimator f183o;

    public i(l lVar) {
        super(lVar);
        this.f174f = new e2.a(7, this);
        this.f175g = new b(1, this);
        this.f176h = new n0.f(2, this);
        this.f180l = Long.MAX_VALUE;
    }

    @Override // a7.m
    public final void a() {
        if (this.f181m.isTouchExplorationEnabled()) {
            if ((this.f173e.getInputType() != 0) && !this.f208d.hasFocus()) {
                this.f173e.dismissDropDown();
            }
        }
        this.f173e.post(new androidx.activity.b(12, this));
    }

    @Override // a7.m
    public final int c() {
        return R.string.exposed_dropdown_menu_content_description;
    }

    @Override // a7.m
    public final int d() {
        return R.drawable.mtrl_dropdown_arrow;
    }

    @Override // a7.m
    public final View.OnFocusChangeListener e() {
        return this.f175g;
    }

    @Override // a7.m
    public final View.OnClickListener f() {
        return this.f174f;
    }

    @Override // a7.m
    public final z0.d h() {
        return this.f176h;
    }

    @Override // a7.m
    public final boolean i(int i6) {
        return i6 != 0;
    }

    @Override // a7.m
    public final boolean j() {
        return this.f177i;
    }

    @Override // a7.m
    public final boolean l() {
        return this.f179k;
    }

    @Override // a7.m
    public final void m(EditText editText) {
        if (!(editText instanceof AutoCompleteTextView)) {
            throw new RuntimeException("EditText needs to be an AutoCompleteTextView if an Exposed Dropdown Menu is being used.");
        }
        AutoCompleteTextView autoCompleteTextView = (AutoCompleteTextView) editText;
        this.f173e = autoCompleteTextView;
        autoCompleteTextView.setOnTouchListener(new androidx.picker.features.composable.widget.b(1, this));
        this.f173e.setOnDismissListener(new AutoCompleteTextView.OnDismissListener() { // from class: a7.h
            @Override // android.widget.AutoCompleteTextView.OnDismissListener
            public final void onDismiss() {
                i iVar = this.f172a;
                iVar.f178j = true;
                iVar.f180l = System.currentTimeMillis();
                iVar.t(false);
            }
        });
        this.f173e.setThreshold(0);
        TextInputLayout textInputLayout = this.f205a;
        textInputLayout.setErrorIconDrawable((Drawable) null);
        if (!(editText.getInputType() != 0) && this.f181m.isTouchExplorationEnabled()) {
            WeakHashMap weakHashMap = y0.f25901a;
            k0.s(this.f208d, 2);
        }
        textInputLayout.setEndIconVisible(true);
    }

    @Override // a7.m
    public final void n(z0.g gVar) {
        if (!(this.f173e.getInputType() != 0)) {
            gVar.h(Spinner.class.getName());
        }
        AccessibilityNodeInfo accessibilityNodeInfo = gVar.f26202a;
        if (accessibilityNodeInfo.isShowingHintText()) {
            accessibilityNodeInfo.setHintText(null);
        }
    }

    @Override // a7.m
    public final void o(AccessibilityEvent accessibilityEvent) {
        if (accessibilityEvent.getEventType() == 1 && this.f181m.isEnabled()) {
            if (this.f173e.getInputType() != 0) {
                return;
            }
            u();
            this.f178j = true;
            this.f180l = System.currentTimeMillis();
        }
    }

    @Override // a7.m
    public final void r() {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        LinearInterpolator linearInterpolator = e6.a.f9219a;
        valueAnimatorOfFloat.setInterpolator(linearInterpolator);
        valueAnimatorOfFloat.setDuration(67);
        int i6 = 0;
        valueAnimatorOfFloat.addUpdateListener(new g(i6, this));
        this.f183o = valueAnimatorOfFloat;
        ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(1.0f, 0.0f);
        valueAnimatorOfFloat2.setInterpolator(linearInterpolator);
        valueAnimatorOfFloat2.setDuration(50);
        valueAnimatorOfFloat2.addUpdateListener(new g(i6, this));
        this.f182n = valueAnimatorOfFloat2;
        valueAnimatorOfFloat2.addListener(new androidx.appcompat.widget.e(9, this));
        this.f181m = (AccessibilityManager) this.f207c.getSystemService("accessibility");
    }

    @Override // a7.m
    public final void s() {
        AutoCompleteTextView autoCompleteTextView = this.f173e;
        if (autoCompleteTextView != null) {
            autoCompleteTextView.setOnTouchListener(null);
            this.f173e.setOnDismissListener(null);
        }
    }

    public final void t(boolean z2) {
        if (this.f179k != z2) {
            this.f179k = z2;
            this.f183o.cancel();
            this.f182n.start();
        }
    }

    public final void u() {
        if (this.f173e == null) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis() - this.f180l;
        if (jCurrentTimeMillis < 0 || jCurrentTimeMillis > 300) {
            this.f178j = false;
        }
        if (this.f178j) {
            this.f178j = false;
            return;
        }
        t(!this.f179k);
        if (!this.f179k) {
            this.f173e.dismissDropDown();
        } else {
            this.f173e.requestFocus();
            this.f173e.showDropDown();
        }
    }
}
