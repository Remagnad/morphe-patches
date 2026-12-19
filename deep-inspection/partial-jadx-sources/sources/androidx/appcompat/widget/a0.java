package androidx.appcompat.widget;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.text.method.KeyListener;
import android.text.method.NumberKeyListener;
import android.util.AttributeSet;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.widget.MultiAutoCompleteTextView;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends MultiAutoCompleteTextView {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final int[] f947j = {R.attr.popupBackground};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final s f948e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final v0 f949h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final android.support.v4.media.n f950i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, com.sec.android.app.launcher.R.attr.autoCompleteTextViewStyle);
        i4.a(context);
        h4.a(getContext(), this);
        x2 x2VarM = x2.m(getContext(), attributeSet, f947j, com.sec.android.app.launcher.R.attr.autoCompleteTextViewStyle);
        if (x2VarM.l(0)) {
            setDropDownBackgroundDrawable(x2VarM.e(0));
        }
        x2VarM.n();
        s sVar = new s(this);
        this.f948e = sVar;
        sVar.d(attributeSet, com.sec.android.app.launcher.R.attr.autoCompleteTextViewStyle);
        v0 v0Var = new v0(this);
        this.f949h = v0Var;
        v0Var.f(attributeSet, com.sec.android.app.launcher.R.attr.autoCompleteTextViewStyle);
        v0Var.b();
        android.support.v4.media.n nVar = new android.support.v4.media.n(this);
        this.f950i = nVar;
        nVar.l(attributeSet, com.sec.android.app.launcher.R.attr.autoCompleteTextViewStyle);
        KeyListener keyListener = getKeyListener();
        if (!(keyListener instanceof NumberKeyListener)) {
            boolean zIsFocusable = isFocusable();
            boolean zIsClickable = isClickable();
            boolean zIsLongClickable = isLongClickable();
            int inputType = getInputType();
            KeyListener keyListenerH = nVar.h(keyListener);
            if (keyListenerH == keyListener) {
                return;
            }
            super.setKeyListener(keyListenerH);
            setRawInputType(inputType);
            setFocusable(zIsFocusable);
            setClickable(zIsClickable);
            setLongClickable(zIsLongClickable);
        }
    }

    @Override // android.widget.TextView, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        s sVar = this.f948e;
        if (sVar != null) {
            sVar.a();
        }
        v0 v0Var = this.f949h;
        if (v0Var != null) {
            v0Var.b();
        }
    }

    public ColorStateList getSupportBackgroundTintList() {
        s sVar = this.f948e;
        if (sVar != null) {
            return sVar.b();
        }
        return null;
    }

    public PorterDuff.Mode getSupportBackgroundTintMode() {
        s sVar = this.f948e;
        if (sVar != null) {
            return sVar.c();
        }
        return null;
    }

    public ColorStateList getSupportCompoundDrawablesTintList() {
        return this.f949h.d();
    }

    public PorterDuff.Mode getSupportCompoundDrawablesTintMode() {
        return this.f949h.e();
    }

    @Override // android.widget.TextView, android.view.View
    public final InputConnection onCreateInputConnection(EditorInfo editorInfo) {
        InputConnection inputConnectionOnCreateInputConnection = super.onCreateInputConnection(editorInfo);
        xn.s.S(this, editorInfo, inputConnectionOnCreateInputConnection);
        return this.f950i.p(inputConnectionOnCreateInputConnection, editorInfo);
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        s sVar = this.f948e;
        if (sVar != null) {
            sVar.e();
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i6) {
        super.setBackgroundResource(i6);
        s sVar = this.f948e;
        if (sVar != null) {
            sVar.f(i6);
        }
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawables(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        super.setCompoundDrawables(drawable, drawable2, drawable3, drawable4);
        v0 v0Var = this.f949h;
        if (v0Var != null) {
            v0Var.b();
        }
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawablesRelative(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        super.setCompoundDrawablesRelative(drawable, drawable2, drawable3, drawable4);
        v0 v0Var = this.f949h;
        if (v0Var != null) {
            v0Var.b();
        }
    }

    @Override // android.widget.AutoCompleteTextView
    public void setDropDownBackgroundResource(int i6) {
        setDropDownBackgroundDrawable(k9.c.E(getContext(), i6));
    }

    public void setEmojiCompatEnabled(boolean z2) {
        ((w6.e) ((l1.b) this.f950i.f588i).f16646c).n(z2);
    }

    @Override // android.widget.TextView
    public void setKeyListener(KeyListener keyListener) {
        super.setKeyListener(this.f950i.h(keyListener));
    }

    public void setSupportBackgroundTintList(ColorStateList colorStateList) {
        s sVar = this.f948e;
        if (sVar != null) {
            sVar.h(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(PorterDuff.Mode mode) {
        s sVar = this.f948e;
        if (sVar != null) {
            sVar.i(mode);
        }
    }

    public void setSupportCompoundDrawablesTintList(ColorStateList colorStateList) {
        v0 v0Var = this.f949h;
        v0Var.h(colorStateList);
        v0Var.b();
    }

    public void setSupportCompoundDrawablesTintMode(PorterDuff.Mode mode) {
        v0 v0Var = this.f949h;
        v0Var.i(mode);
        v0Var.b();
    }

    @Override // android.widget.TextView
    public final void setTextAppearance(Context context, int i6) {
        super.setTextAppearance(context, i6);
        v0 v0Var = this.f949h;
        if (v0Var != null) {
            v0Var.g(context, i6);
        }
    }
}
