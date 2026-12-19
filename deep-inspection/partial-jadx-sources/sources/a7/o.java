package a7;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.text.TextUtils;
import android.util.Property;
import android.view.View;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatTextView;
import com.google.android.material.textfield.TextInputLayout;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.WeakHashMap;
import y0.l0;
import y0.n0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f214a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TextInputLayout f215b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public LinearLayout f216c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f217d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public FrameLayout f218e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Animator f219f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float f220g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f221h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f222i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public CharSequence f223j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f224k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public AppCompatTextView f225l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public CharSequence f226m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f227n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ColorStateList f228o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public CharSequence f229p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f230q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public AppCompatTextView f231r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f232s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public ColorStateList f233t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public Typeface f234u;

    public o(TextInputLayout textInputLayout) {
        Context context = textInputLayout.getContext();
        this.f214a = context;
        this.f215b = textInputLayout;
        this.f220g = context.getResources().getDimensionPixelSize(R.dimen.design_textinput_caption_translate_y);
    }

    public final void a(TextView textView, int i6) {
        if (this.f216c == null && this.f218e == null) {
            Context context = this.f214a;
            LinearLayout linearLayout = new LinearLayout(context);
            this.f216c = linearLayout;
            linearLayout.setOrientation(0);
            LinearLayout linearLayout2 = this.f216c;
            TextInputLayout textInputLayout = this.f215b;
            textInputLayout.addView(linearLayout2, -1, -2);
            this.f218e = new FrameLayout(context);
            this.f216c.addView(this.f218e, new LinearLayout.LayoutParams(0, -2, 1.0f));
            if (textInputLayout.getEditText() != null) {
                b();
            }
        }
        if (i6 == 0 || i6 == 1) {
            this.f218e.setVisibility(0);
            this.f218e.addView(textView);
        } else {
            this.f216c.addView(textView, new LinearLayout.LayoutParams(-2, -2));
        }
        this.f216c.setVisibility(0);
        this.f217d++;
    }

    public final void b() {
        LinearLayout linearLayout = this.f216c;
        TextInputLayout textInputLayout = this.f215b;
        if ((linearLayout == null || textInputLayout.getEditText() == null) ? false : true) {
            EditText editText = textInputLayout.getEditText();
            Context context = this.f214a;
            boolean zX = k9.a.X(context);
            LinearLayout linearLayout2 = this.f216c;
            WeakHashMap weakHashMap = y0.f25901a;
            int iF = l0.f(editText);
            if (zX) {
                iF = context.getResources().getDimensionPixelSize(R.dimen.material_helper_text_font_1_3_padding_horizontal);
            }
            int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.material_helper_text_default_padding_top);
            if (zX) {
                dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.material_helper_text_font_1_3_padding_top);
            }
            int iE = l0.e(editText);
            if (zX) {
                iE = context.getResources().getDimensionPixelSize(R.dimen.material_helper_text_font_1_3_padding_horizontal);
            }
            l0.k(linearLayout2, iF, dimensionPixelSize, iE, 0);
        }
    }

    public final void c() {
        Animator animator = this.f219f;
        if (animator != null) {
            animator.cancel();
        }
    }

    public final void d(ArrayList arrayList, boolean z2, TextView textView, int i6, int i10, int i11) {
        if (textView == null || !z2) {
            return;
        }
        if (i6 == i11 || i6 == i10) {
            ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(textView, (Property<TextView, Float>) View.ALPHA, i11 == i6 ? 1.0f : 0.0f);
            objectAnimatorOfFloat.setDuration(167L);
            objectAnimatorOfFloat.setInterpolator(e6.a.f9219a);
            arrayList.add(objectAnimatorOfFloat);
            if (i11 == i6) {
                ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(textView, (Property<TextView, Float>) View.TRANSLATION_Y, -this.f220g, 0.0f);
                objectAnimatorOfFloat2.setDuration(217L);
                objectAnimatorOfFloat2.setInterpolator(e6.a.f9222d);
                arrayList.add(objectAnimatorOfFloat2);
            }
        }
    }

    public final TextView e(int i6) {
        if (i6 == 1) {
            return this.f225l;
        }
        if (i6 != 2) {
            return null;
        }
        return this.f231r;
    }

    public final void f() {
        this.f223j = null;
        c();
        if (this.f221h == 1) {
            if (!this.f230q || TextUtils.isEmpty(this.f229p)) {
                this.f222i = 0;
            } else {
                this.f222i = 2;
            }
        }
        i(this.f221h, this.f222i, h(this.f225l, ""));
    }

    public final void g(TextView textView, int i6) {
        FrameLayout frameLayout;
        LinearLayout linearLayout = this.f216c;
        if (linearLayout == null) {
            return;
        }
        boolean z2 = true;
        if (i6 != 0 && i6 != 1) {
            z2 = false;
        }
        if (!z2 || (frameLayout = this.f218e) == null) {
            linearLayout.removeView(textView);
        } else {
            frameLayout.removeView(textView);
        }
        int i10 = this.f217d - 1;
        this.f217d = i10;
        LinearLayout linearLayout2 = this.f216c;
        if (i10 == 0) {
            linearLayout2.setVisibility(8);
        }
    }

    public final boolean h(TextView textView, CharSequence charSequence) {
        WeakHashMap weakHashMap = y0.f25901a;
        TextInputLayout textInputLayout = this.f215b;
        return n0.c(textInputLayout) && textInputLayout.isEnabled() && !(this.f222i == this.f221h && textView != null && TextUtils.equals(textView.getText(), charSequence));
    }

    public final void i(int i6, int i10, boolean z2) {
        TextView textViewE;
        TextView textViewE2;
        if (i6 == i10) {
            return;
        }
        if (z2) {
            AnimatorSet animatorSet = new AnimatorSet();
            this.f219f = animatorSet;
            ArrayList arrayList = new ArrayList();
            d(arrayList, this.f230q, this.f231r, 2, i6, i10);
            d(arrayList, this.f224k, this.f225l, 1, i6, i10);
            k9.a.l0(animatorSet, arrayList);
            animatorSet.addListener(new n(this, i10, e(i6), i6, e(i10)));
            animatorSet.start();
        } else if (i6 != i10) {
            if (i10 != 0 && (textViewE2 = e(i10)) != null) {
                textViewE2.setVisibility(0);
                textViewE2.setAlpha(1.0f);
            }
            if (i6 != 0 && (textViewE = e(i6)) != null) {
                textViewE.setVisibility(4);
                if (i6 == 1) {
                    textViewE.setText((CharSequence) null);
                }
            }
            this.f221h = i10;
        }
        TextInputLayout textInputLayout = this.f215b;
        textInputLayout.p();
        textInputLayout.s(z2, false);
        textInputLayout.v();
    }
}
