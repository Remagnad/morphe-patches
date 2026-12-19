package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.text.InputFilter;
import android.util.AttributeSet;
import android.widget.RadioButton;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public class AppCompatRadioButton extends RadioButton implements c1.u {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final u f792e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final s f793h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final v0 f794i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public y f795j;

    public AppCompatRadioButton(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    private y getEmojiTextViewHelper() {
        if (this.f795j == null) {
            this.f795j = new y(this);
        }
        return this.f795j;
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        s sVar = this.f793h;
        if (sVar != null) {
            sVar.a();
        }
        v0 v0Var = this.f794i;
        if (v0Var != null) {
            v0Var.b();
        }
    }

    @Override // android.widget.CompoundButton, android.widget.TextView
    public int getCompoundPaddingLeft() {
        int compoundPaddingLeft = super.getCompoundPaddingLeft();
        u uVar = this.f792e;
        if (uVar != null) {
            uVar.getClass();
        }
        return compoundPaddingLeft;
    }

    public ColorStateList getSupportBackgroundTintList() {
        s sVar = this.f793h;
        if (sVar != null) {
            return sVar.b();
        }
        return null;
    }

    public PorterDuff.Mode getSupportBackgroundTintMode() {
        s sVar = this.f793h;
        if (sVar != null) {
            return sVar.c();
        }
        return null;
    }

    @Override // c1.u
    public ColorStateList getSupportButtonTintList() {
        u uVar = this.f792e;
        if (uVar != null) {
            return uVar.f1313b;
        }
        return null;
    }

    public PorterDuff.Mode getSupportButtonTintMode() {
        u uVar = this.f792e;
        if (uVar != null) {
            return uVar.f1314c;
        }
        return null;
    }

    public ColorStateList getSupportCompoundDrawablesTintList() {
        return this.f794i.d();
    }

    public PorterDuff.Mode getSupportCompoundDrawablesTintMode() {
        return this.f794i.e();
    }

    @Override // android.widget.TextView
    public void setAllCaps(boolean z2) {
        super.setAllCaps(z2);
        getEmojiTextViewHelper().c(z2);
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        s sVar = this.f793h;
        if (sVar != null) {
            sVar.e();
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i6) {
        super.setBackgroundResource(i6);
        s sVar = this.f793h;
        if (sVar != null) {
            sVar.f(i6);
        }
    }

    @Override // android.widget.CompoundButton
    public void setButtonDrawable(Drawable drawable) {
        super.setButtonDrawable(drawable);
        u uVar = this.f792e;
        if (uVar != null) {
            if (uVar.f1317f) {
                uVar.f1317f = false;
            } else {
                uVar.f1317f = true;
                uVar.a();
            }
        }
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawables(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        super.setCompoundDrawables(drawable, drawable2, drawable3, drawable4);
        v0 v0Var = this.f794i;
        if (v0Var != null) {
            v0Var.b();
        }
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawablesRelative(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        super.setCompoundDrawablesRelative(drawable, drawable2, drawable3, drawable4);
        v0 v0Var = this.f794i;
        if (v0Var != null) {
            v0Var.b();
        }
    }

    public void setEmojiCompatEnabled(boolean z2) {
        getEmojiTextViewHelper().d(z2);
    }

    @Override // android.widget.TextView
    public void setFilters(InputFilter[] inputFilterArr) {
        super.setFilters(getEmojiTextViewHelper().a(inputFilterArr));
    }

    public void setSupportBackgroundTintList(ColorStateList colorStateList) {
        s sVar = this.f793h;
        if (sVar != null) {
            sVar.h(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(PorterDuff.Mode mode) {
        s sVar = this.f793h;
        if (sVar != null) {
            sVar.i(mode);
        }
    }

    @Override // c1.u
    public void setSupportButtonTintList(ColorStateList colorStateList) {
        u uVar = this.f792e;
        if (uVar != null) {
            uVar.f1313b = colorStateList;
            uVar.f1315d = true;
            uVar.a();
        }
    }

    @Override // c1.u
    public void setSupportButtonTintMode(PorterDuff.Mode mode) {
        u uVar = this.f792e;
        if (uVar != null) {
            uVar.f1314c = mode;
            uVar.f1316e = true;
            uVar.a();
        }
    }

    public void setSupportCompoundDrawablesTintList(ColorStateList colorStateList) {
        v0 v0Var = this.f794i;
        v0Var.h(colorStateList);
        v0Var.b();
    }

    public void setSupportCompoundDrawablesTintMode(PorterDuff.Mode mode) {
        v0 v0Var = this.f794i;
        v0Var.i(mode);
        v0Var.b();
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppCompatRadioButton(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, R.attr.radioButtonStyle);
        i4.a(context);
        h4.a(getContext(), this);
        u uVar = new u(this, 1);
        this.f792e = uVar;
        uVar.c(attributeSet, R.attr.radioButtonStyle);
        s sVar = new s(this);
        this.f793h = sVar;
        sVar.d(attributeSet, R.attr.radioButtonStyle);
        v0 v0Var = new v0(this);
        this.f794i = v0Var;
        v0Var.f(attributeSet, R.attr.radioButtonStyle);
        getEmojiTextViewHelper().b(attributeSet, R.attr.radioButtonStyle);
    }

    @Override // android.widget.CompoundButton
    public void setButtonDrawable(int i6) {
        setButtonDrawable(k9.c.E(getContext(), i6));
    }
}
