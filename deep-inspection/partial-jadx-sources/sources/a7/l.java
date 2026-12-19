package a7;

import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.appcompat.widget.x2;
import com.google.android.material.internal.CheckableImageButton;
import com.google.android.material.textfield.TextInputLayout;
import com.sec.android.app.launcher.R;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.WeakHashMap;
import y0.k0;
import y0.l0;
import y0.n0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class l extends LinearLayout {
    public static final /* synthetic */ int A = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextInputLayout f186e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final FrameLayout f187h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CheckableImageButton f188i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ColorStateList f189j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public PorterDuff.Mode f190k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public View.OnLongClickListener f191l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final CheckableImageButton f192m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final androidx.activity.result.j f193n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f194o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final LinkedHashSet f195p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public ColorStateList f196q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public PorterDuff.Mode f197r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public View.OnLongClickListener f198s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public CharSequence f199t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final AppCompatTextView f200u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f201v;
    public EditText w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final AccessibilityManager f202x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public z0.d f203y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final j f204z;

    public l(TextInputLayout textInputLayout, x2 x2Var) {
        CharSequence charSequenceK;
        super(textInputLayout.getContext());
        this.f194o = 0;
        this.f195p = new LinkedHashSet();
        this.f204z = new j(this);
        k kVar = new k(this);
        this.f202x = (AccessibilityManager) getContext().getSystemService("accessibility");
        this.f186e = textInputLayout;
        setVisibility(8);
        setOrientation(0);
        setLayoutParams(new FrameLayout.LayoutParams(-2, -1, 8388613));
        FrameLayout frameLayout = new FrameLayout(getContext());
        this.f187h = frameLayout;
        frameLayout.setVisibility(8);
        frameLayout.setLayoutParams(new LinearLayout.LayoutParams(-2, -1));
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(getContext());
        CheckableImageButton checkableImageButtonA = a(this, layoutInflaterFrom, R.id.text_input_error_icon);
        this.f188i = checkableImageButtonA;
        CheckableImageButton checkableImageButtonA2 = a(frameLayout, layoutInflaterFrom, R.id.text_input_end_icon);
        this.f192m = checkableImageButtonA2;
        this.f193n = new androidx.activity.result.j(this, x2Var);
        AppCompatTextView appCompatTextView = new AppCompatTextView(getContext(), null);
        this.f200u = appCompatTextView;
        if (x2Var.l(33)) {
            this.f189j = k9.a.F(getContext(), x2Var, 33);
        }
        if (x2Var.l(34)) {
            this.f190k = k9.a.k0(x2Var.h(34, -1), null);
        }
        if (x2Var.l(32)) {
            h(x2Var.e(32));
        }
        checkableImageButtonA.setContentDescription(getResources().getText(R.string.error_icon_content_description));
        WeakHashMap weakHashMap = y0.f25901a;
        k0.s(checkableImageButtonA, 2);
        checkableImageButtonA.setClickable(false);
        checkableImageButtonA.setPressable(false);
        checkableImageButtonA.setFocusable(false);
        if (!x2Var.l(48)) {
            if (x2Var.l(28)) {
                this.f196q = k9.a.F(getContext(), x2Var, 28);
            }
            if (x2Var.l(29)) {
                this.f197r = k9.a.k0(x2Var.h(29, -1), null);
            }
        }
        if (x2Var.l(27)) {
            f(x2Var.h(27, 0));
            if (x2Var.l(25) && checkableImageButtonA2.getContentDescription() != (charSequenceK = x2Var.k(25))) {
                checkableImageButtonA2.setContentDescription(charSequenceK);
            }
            checkableImageButtonA2.setCheckable(x2Var.a(24, true));
        } else if (x2Var.l(48)) {
            if (x2Var.l(49)) {
                this.f196q = k9.a.F(getContext(), x2Var, 49);
            }
            if (x2Var.l(50)) {
                this.f197r = k9.a.k0(x2Var.h(50, -1), null);
            }
            f(x2Var.a(48, false) ? 1 : 0);
            CharSequence charSequenceK2 = x2Var.k(46);
            if (checkableImageButtonA2.getContentDescription() != charSequenceK2) {
                checkableImageButtonA2.setContentDescription(charSequenceK2);
            }
        }
        appCompatTextView.setVisibility(8);
        appCompatTextView.setId(R.id.textinput_suffix_text);
        appCompatTextView.setLayoutParams(new LinearLayout.LayoutParams(-2, -2, 80.0f));
        n0.f(appCompatTextView, 1);
        appCompatTextView.setTextAppearance(x2Var.i(65, 0));
        if (x2Var.l(66)) {
            appCompatTextView.setTextColor(x2Var.b(66));
        }
        CharSequence charSequenceK3 = x2Var.k(64);
        this.f199t = TextUtils.isEmpty(charSequenceK3) ? null : charSequenceK3;
        appCompatTextView.setText(charSequenceK3);
        m();
        frameLayout.addView(checkableImageButtonA2);
        addView(appCompatTextView);
        addView(frameLayout);
        addView(checkableImageButtonA);
        textInputLayout.f5292i0.add(kVar);
        if (textInputLayout.f5293j != null) {
            kVar.a(textInputLayout);
        }
        addOnAttachStateChangeListener(new k.f(4, this));
    }

    public final CheckableImageButton a(ViewGroup viewGroup, LayoutInflater layoutInflater, int i6) {
        CheckableImageButton checkableImageButton = (CheckableImageButton) layoutInflater.inflate(R.layout.design_text_input_end_icon, viewGroup, false);
        checkableImageButton.setId(i6);
        if (k9.a.X(getContext())) {
            y0.j.h((ViewGroup.MarginLayoutParams) checkableImageButton.getLayoutParams(), 0);
        }
        return checkableImageButton;
    }

    public final m b() {
        int i6 = this.f194o;
        androidx.activity.result.j jVar = this.f193n;
        SparseArray sparseArray = (SparseArray) jVar.f692i;
        m eVar = (m) sparseArray.get(i6);
        if (eVar == null) {
            if (i6 != -1) {
                int i10 = 1;
                if (i6 == 0) {
                    eVar = new e((l) jVar.f693j, i10);
                } else if (i6 == 1) {
                    eVar = new r((l) jVar.f693j, jVar.f691h);
                } else if (i6 == 2) {
                    eVar = new d((l) jVar.f693j);
                } else {
                    if (i6 != 3) {
                        throw new IllegalArgumentException(android.support.v4.media.e.l("Invalid end icon mode: ", i6));
                    }
                    eVar = new i((l) jVar.f693j);
                }
            } else {
                eVar = new e((l) jVar.f693j, 0);
            }
            sparseArray.append(i6, eVar);
        }
        return eVar;
    }

    public final boolean c() {
        return this.f187h.getVisibility() == 0 && this.f192m.getVisibility() == 0;
    }

    public final boolean d() {
        return this.f188i.getVisibility() == 0;
    }

    public final void e(boolean z2) {
        boolean z3;
        boolean zIsActivated;
        boolean zIsChecked;
        m mVarB = b();
        boolean zK = mVarB.k();
        CheckableImageButton checkableImageButton = this.f192m;
        boolean z9 = true;
        if (!zK || (zIsChecked = checkableImageButton.isChecked()) == mVarB.l()) {
            z3 = false;
        } else {
            checkableImageButton.setChecked(!zIsChecked);
            z3 = true;
        }
        if (!(mVarB instanceof i) || (zIsActivated = checkableImageButton.isActivated()) == mVarB.j()) {
            z9 = z3;
        } else {
            checkableImageButton.setActivated(!zIsActivated);
        }
        if (z2 || z9) {
            xn.s.Y(this.f186e, checkableImageButton, this.f196q);
        }
    }

    public final void f(int i6) {
        if (this.f194o == i6) {
            return;
        }
        m mVarB = b();
        z0.d dVar = this.f203y;
        AccessibilityManager accessibilityManager = this.f202x;
        if (dVar != null && accessibilityManager != null) {
            z0.c.b(accessibilityManager, dVar);
        }
        this.f203y = null;
        mVarB.s();
        this.f194o = i6;
        Iterator it = this.f195p.iterator();
        if (it.hasNext()) {
            android.support.v4.media.e.w(it.next());
            throw null;
        }
        g(i6 != 0);
        m mVarB2 = b();
        int iD = this.f193n.f690e;
        if (iD == 0) {
            iD = mVarB2.d();
        }
        Drawable drawableE = iD != 0 ? k9.c.E(getContext(), iD) : null;
        CheckableImageButton checkableImageButton = this.f192m;
        checkableImageButton.setImageDrawable(drawableE);
        TextInputLayout textInputLayout = this.f186e;
        if (drawableE != null) {
            xn.s.b(textInputLayout, checkableImageButton, this.f196q, this.f197r);
            xn.s.Y(textInputLayout, checkableImageButton, this.f196q);
        }
        int iC = mVarB2.c();
        CharSequence text = iC != 0 ? getResources().getText(iC) : null;
        if (checkableImageButton.getContentDescription() != text) {
            checkableImageButton.setContentDescription(text);
        }
        checkableImageButton.setCheckable(mVarB2.k());
        if (!mVarB2.i(textInputLayout.getBoxBackgroundMode())) {
            throw new IllegalStateException("The current box background mode " + textInputLayout.getBoxBackgroundMode() + " is not supported by the end icon mode " + i6);
        }
        mVarB2.r();
        z0.d dVarH = mVarB2.h();
        this.f203y = dVarH;
        if (dVarH != null && accessibilityManager != null) {
            WeakHashMap weakHashMap = y0.f25901a;
            if (n0.b(this)) {
                z0.c.a(accessibilityManager, this.f203y);
            }
        }
        View.OnClickListener onClickListenerF = mVarB2.f();
        View.OnLongClickListener onLongClickListener = this.f198s;
        checkableImageButton.setOnClickListener(onClickListenerF);
        xn.s.d0(checkableImageButton, onLongClickListener);
        EditText editText = this.w;
        if (editText != null) {
            mVarB2.m(editText);
            i(mVarB2);
        }
        xn.s.b(textInputLayout, checkableImageButton, this.f196q, this.f197r);
        e(true);
    }

    public final void g(boolean z2) {
        if (c() != z2) {
            this.f192m.setVisibility(z2 ? 0 : 8);
            j();
            l();
            this.f186e.o();
        }
    }

    public final void h(Drawable drawable) {
        CheckableImageButton checkableImageButton = this.f188i;
        checkableImageButton.setImageDrawable(drawable);
        k();
        xn.s.b(this.f186e, checkableImageButton, this.f189j, this.f190k);
    }

    public final void i(m mVar) {
        if (this.w == null) {
            return;
        }
        if (mVar.e() != null) {
            this.w.setOnFocusChangeListener(mVar.e());
        }
        if (mVar.g() != null) {
            this.f192m.setOnFocusChangeListener(mVar.g());
        }
    }

    public final void j() {
        this.f187h.setVisibility((this.f192m.getVisibility() != 0 || d()) ? 8 : 0);
        setVisibility(c() || d() || ((this.f199t == null || this.f201v) ? '\b' : (char) 0) == 0 ? 0 : 8);
    }

    public final void k() {
        CheckableImageButton checkableImageButton = this.f188i;
        Drawable drawable = checkableImageButton.getDrawable();
        TextInputLayout textInputLayout = this.f186e;
        checkableImageButton.setVisibility(drawable != null && textInputLayout.f5305p.f224k && textInputLayout.l() ? 0 : 8);
        j();
        l();
        if (this.f194o != 0) {
            return;
        }
        textInputLayout.o();
    }

    public final void l() {
        int iE;
        TextInputLayout textInputLayout = this.f186e;
        if (textInputLayout.f5293j == null) {
            return;
        }
        if (c() || d()) {
            iE = 0;
        } else {
            EditText editText = textInputLayout.f5293j;
            WeakHashMap weakHashMap = y0.f25901a;
            iE = l0.e(editText);
        }
        int dimensionPixelSize = getContext().getResources().getDimensionPixelSize(R.dimen.material_input_text_to_prefix_suffix_padding);
        int paddingTop = textInputLayout.f5293j.getPaddingTop();
        int paddingBottom = textInputLayout.f5293j.getPaddingBottom();
        WeakHashMap weakHashMap2 = y0.f25901a;
        l0.k(this.f200u, dimensionPixelSize, paddingTop, iE, paddingBottom);
    }

    public final void m() {
        AppCompatTextView appCompatTextView = this.f200u;
        int visibility = appCompatTextView.getVisibility();
        int i6 = (this.f199t == null || this.f201v) ? 8 : 0;
        if (visibility != i6) {
            b().p(i6 == 0);
        }
        j();
        appCompatTextView.setVisibility(i6);
        this.f186e.o();
    }
}
