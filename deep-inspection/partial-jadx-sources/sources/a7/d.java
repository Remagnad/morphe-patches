package a7;

import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.view.View;
import android.view.animation.LinearInterpolator;
import android.widget.EditText;
import com.google.android.material.internal.CheckableImageButton;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class d extends m {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public EditText f164e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final e2.a f165f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final b f166g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AnimatorSet f167h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ValueAnimator f168i;

    public d(l lVar) {
        super(lVar);
        this.f165f = new e2.a(6, this);
        this.f166g = new b(0, this);
    }

    @Override // a7.m
    public final void a() {
        if (this.f206b.f199t != null) {
            return;
        }
        t(u());
    }

    @Override // a7.m
    public final int c() {
        return R.string.clear_text_end_icon_content_description;
    }

    @Override // a7.m
    public final int d() {
        return R.drawable.mtrl_ic_cancel;
    }

    @Override // a7.m
    public final View.OnFocusChangeListener e() {
        return this.f166g;
    }

    @Override // a7.m
    public final View.OnClickListener f() {
        return this.f165f;
    }

    @Override // a7.m
    public final View.OnFocusChangeListener g() {
        return this.f166g;
    }

    @Override // a7.m
    public final void m(EditText editText) {
        this.f164e = editText;
        this.f205a.setEndIconVisible(u());
    }

    @Override // a7.m
    public final void p(boolean z2) {
        if (this.f206b.f199t == null) {
            return;
        }
        t(z2);
    }

    @Override // a7.m
    public final void r() {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.8f, 1.0f);
        valueAnimatorOfFloat.setInterpolator(e6.a.f9222d);
        valueAnimatorOfFloat.setDuration(150L);
        final int i6 = 0;
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener(this) { // from class: a7.a

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ d f159h;

            {
                this.f159h = this;
            }

            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                int i10 = i6;
                d dVar = this.f159h;
                switch (i10) {
                    case 0:
                        dVar.getClass();
                        float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                        CheckableImageButton checkableImageButton = dVar.f208d;
                        checkableImageButton.setScaleX(fFloatValue);
                        checkableImageButton.setScaleY(fFloatValue);
                        break;
                    default:
                        dVar.getClass();
                        dVar.f208d.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
                        break;
                }
            }
        });
        ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(0.0f, 1.0f);
        LinearInterpolator linearInterpolator = e6.a.f9219a;
        valueAnimatorOfFloat2.setInterpolator(linearInterpolator);
        valueAnimatorOfFloat2.setDuration(100L);
        final int i10 = 1;
        valueAnimatorOfFloat2.addUpdateListener(new ValueAnimator.AnimatorUpdateListener(this) { // from class: a7.a

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ d f159h;

            {
                this.f159h = this;
            }

            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                int i11 = i10;
                d dVar = this.f159h;
                switch (i11) {
                    case 0:
                        dVar.getClass();
                        float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                        CheckableImageButton checkableImageButton = dVar.f208d;
                        checkableImageButton.setScaleX(fFloatValue);
                        checkableImageButton.setScaleY(fFloatValue);
                        break;
                    default:
                        dVar.getClass();
                        dVar.f208d.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
                        break;
                }
            }
        });
        AnimatorSet animatorSet = new AnimatorSet();
        this.f167h = animatorSet;
        animatorSet.playTogether(valueAnimatorOfFloat, valueAnimatorOfFloat2);
        this.f167h.addListener(new c(this, i6));
        ValueAnimator valueAnimatorOfFloat3 = ValueAnimator.ofFloat(1.0f, 0.0f);
        valueAnimatorOfFloat3.setInterpolator(linearInterpolator);
        valueAnimatorOfFloat3.setDuration(100L);
        valueAnimatorOfFloat3.addUpdateListener(new ValueAnimator.AnimatorUpdateListener(this) { // from class: a7.a

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ d f159h;

            {
                this.f159h = this;
            }

            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                int i11 = i10;
                d dVar = this.f159h;
                switch (i11) {
                    case 0:
                        dVar.getClass();
                        float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                        CheckableImageButton checkableImageButton = dVar.f208d;
                        checkableImageButton.setScaleX(fFloatValue);
                        checkableImageButton.setScaleY(fFloatValue);
                        break;
                    default:
                        dVar.getClass();
                        dVar.f208d.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
                        break;
                }
            }
        });
        this.f168i = valueAnimatorOfFloat3;
        valueAnimatorOfFloat3.addListener(new c(this, i10));
    }

    @Override // a7.m
    public final void s() {
        EditText editText = this.f164e;
        if (editText != null) {
            editText.post(new androidx.activity.b(11, this));
        }
    }

    public final void t(boolean z2) {
        boolean z3 = this.f206b.c() == z2;
        if (z2 && !this.f167h.isRunning()) {
            this.f168i.cancel();
            this.f167h.start();
            if (z3) {
                this.f167h.end();
                return;
            }
            return;
        }
        if (z2) {
            return;
        }
        this.f167h.cancel();
        this.f168i.start();
        if (z3) {
            this.f168i.end();
        }
    }

    public final boolean u() {
        EditText editText = this.f164e;
        return editText != null && (editText.hasFocus() || this.f208d.hasFocus()) && this.f164e.getText().length() > 0;
    }
}
