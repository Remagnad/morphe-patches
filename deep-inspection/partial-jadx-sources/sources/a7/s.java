package a7;

import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.appcompat.widget.x2;
import com.google.android.material.internal.CheckableImageButton;
import com.google.android.material.textfield.TextInputLayout;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;
import y0.l0;
import y0.n0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class s extends LinearLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextInputLayout f248e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AppCompatTextView f249h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CharSequence f250i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CheckableImageButton f251j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ColorStateList f252k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public PorterDuff.Mode f253l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public View.OnLongClickListener f254m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f255n;

    public s(TextInputLayout textInputLayout, x2 x2Var) {
        CharSequence charSequenceK;
        super(textInputLayout.getContext());
        this.f248e = textInputLayout;
        setVisibility(8);
        setOrientation(0);
        setLayoutParams(new FrameLayout.LayoutParams(-2, -1, 8388611));
        CheckableImageButton checkableImageButton = (CheckableImageButton) LayoutInflater.from(getContext()).inflate(R.layout.design_text_input_start_icon, (ViewGroup) this, false);
        this.f251j = checkableImageButton;
        AppCompatTextView appCompatTextView = new AppCompatTextView(getContext(), null);
        this.f249h = appCompatTextView;
        if (k9.a.X(getContext())) {
            y0.j.g((ViewGroup.MarginLayoutParams) checkableImageButton.getLayoutParams(), 0);
        }
        View.OnLongClickListener onLongClickListener = this.f254m;
        checkableImageButton.setOnClickListener(null);
        xn.s.d0(checkableImageButton, onLongClickListener);
        this.f254m = null;
        checkableImageButton.setOnLongClickListener(null);
        xn.s.d0(checkableImageButton, null);
        if (x2Var.l(62)) {
            this.f252k = k9.a.F(getContext(), x2Var, 62);
        }
        if (x2Var.l(63)) {
            this.f253l = k9.a.k0(x2Var.h(63, -1), null);
        }
        if (x2Var.l(61)) {
            a(x2Var.e(61));
            if (x2Var.l(60) && checkableImageButton.getContentDescription() != (charSequenceK = x2Var.k(60))) {
                checkableImageButton.setContentDescription(charSequenceK);
            }
            checkableImageButton.setCheckable(x2Var.a(59, true));
        }
        appCompatTextView.setVisibility(8);
        appCompatTextView.setId(R.id.textinput_prefix_text);
        appCompatTextView.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
        WeakHashMap weakHashMap = y0.f25901a;
        n0.f(appCompatTextView, 1);
        appCompatTextView.setTextAppearance(x2Var.i(55, 0));
        if (x2Var.l(56)) {
            appCompatTextView.setTextColor(x2Var.b(56));
        }
        CharSequence charSequenceK2 = x2Var.k(54);
        this.f250i = TextUtils.isEmpty(charSequenceK2) ? null : charSequenceK2;
        appCompatTextView.setText(charSequenceK2);
        d();
        addView(checkableImageButton);
        addView(appCompatTextView);
    }

    public final void a(Drawable drawable) {
        CheckableImageButton checkableImageButton = this.f251j;
        checkableImageButton.setImageDrawable(drawable);
        if (drawable != null) {
            ColorStateList colorStateList = this.f252k;
            PorterDuff.Mode mode = this.f253l;
            TextInputLayout textInputLayout = this.f248e;
            xn.s.b(textInputLayout, checkableImageButton, colorStateList, mode);
            b(true);
            xn.s.Y(textInputLayout, checkableImageButton, this.f252k);
            return;
        }
        b(false);
        View.OnLongClickListener onLongClickListener = this.f254m;
        checkableImageButton.setOnClickListener(null);
        xn.s.d0(checkableImageButton, onLongClickListener);
        this.f254m = null;
        checkableImageButton.setOnLongClickListener(null);
        xn.s.d0(checkableImageButton, null);
        if (checkableImageButton.getContentDescription() != null) {
            checkableImageButton.setContentDescription(null);
        }
    }

    public final void b(boolean z2) {
        CheckableImageButton checkableImageButton = this.f251j;
        if ((checkableImageButton.getVisibility() == 0) != z2) {
            checkableImageButton.setVisibility(z2 ? 0 : 8);
            c();
            d();
        }
    }

    public final void c() {
        EditText editText = this.f248e.f5293j;
        if (editText == null) {
            return;
        }
        int iF = 0;
        if (!(this.f251j.getVisibility() == 0)) {
            WeakHashMap weakHashMap = y0.f25901a;
            iF = l0.f(editText);
        }
        int compoundPaddingTop = editText.getCompoundPaddingTop();
        int dimensionPixelSize = getContext().getResources().getDimensionPixelSize(R.dimen.material_input_text_to_prefix_suffix_padding);
        int compoundPaddingBottom = editText.getCompoundPaddingBottom();
        WeakHashMap weakHashMap2 = y0.f25901a;
        l0.k(this.f249h, iF, compoundPaddingTop, dimensionPixelSize, compoundPaddingBottom);
    }

    public final void d() {
        int i6 = (this.f250i == null || this.f255n) ? 8 : 0;
        setVisibility(this.f251j.getVisibility() == 0 || i6 == 0 ? 0 : 8);
        this.f249h.setVisibility(i6);
        this.f248e.o();
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10);
        c();
    }
}
