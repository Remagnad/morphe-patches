package com.honeyspace.ui.honeypots.folder.presentation;

import android.animation.ObjectAnimator;
import android.content.Context;
import android.graphics.Paint;
import android.text.Editable;
import android.text.Selection;
import android.text.method.KeyListener;
import android.util.AttributeSet;
import android.util.Property;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.LinearInterpolator;
import android.widget.EditText;
import androidx.databinding.DataBindingUtil;
import bb.o;
import cb.h;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.util.EditTitleFilter;
import com.sec.android.app.launcher.R;
import dn.n;
import gb.a;
import gi.k;
import hb.i0;

/* JADX INFO: loaded from: classes2.dex */
public class OpenFolderTitle extends EditText implements View.OnFocusChangeListener, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6811e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final KeyListener f6812h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CharSequence f6813i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public OpenFolderTitle(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6811e = "OpenFolderTitle";
        KeyListener keyListener = getKeyListener();
        k.l(keyListener, "keyListener");
        this.f6812h = keyListener;
        this.f6813i = getHint();
    }

    public void a() {
        o oVar = (o) DataBindingUtil.getBinding(this);
        if (oVar != null) {
            i0 i0Var = oVar.f3712h;
            e(i0Var != null ? i0Var.H : null);
        }
    }

    public void b() {
        if (length() < 13) {
            setTextSize(0, getContext().getResources().getDimensionPixelSize(R.dimen.title_text_size));
        } else {
            setTextSize(0, getContext().getResources().getDimensionPixelSize(R.dimen.title_text_size_small));
        }
    }

    public final ObjectAnimator c(boolean z2) {
        Property property = View.ALPHA;
        float[] fArr = new float[1];
        fArr[0] = z2 ? 1.0f : 0.0f;
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this, (Property<OpenFolderTitle, Float>) property, fArr);
        LinearInterpolator linearInterpolator = a.f12108a;
        objectAnimatorOfFloat.setInterpolator(a.f12109b);
        objectAnimatorOfFloat.setDuration(z2 ? 150L : 200L);
        objectAnimatorOfFloat.setStartDelay(z2 ? 300L : 0L);
        return objectAnimatorOfFloat;
    }

    public void d() {
        o oVar = (o) DataBindingUtil.getBinding(this);
        if (oVar != null) {
            LogTagBuildersKt.info(this, "focus out update vm title " + ((Object) getText()));
            i0 i0Var = oVar.f3712h;
            if (i0Var == null || k.d(getText().toString(), i0Var.f13095v.getValue())) {
                return;
            }
            i0Var.w1(getText().toString());
            i0Var.f13061b0.invoke(Integer.valueOf(i0Var.f13069i));
        }
    }

    @Override // android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (getAlpha() == 1.0f) {
            return super.dispatchTouchEvent(motionEvent);
        }
        return false;
    }

    public final void e(h hVar) {
        if (hVar != null) {
            int iA = hVar.f4426t.A();
            float textSize = getTextSize();
            Paint paint = new Paint();
            paint.setTextSize(textSize);
            Paint.FontMetrics fontMetrics = paint.getFontMetrics();
            float f10 = iA;
            if (f10 < (fontMetrics.bottom - fontMetrics.top) + fontMetrics.leading) {
                Paint paint2 = new Paint();
                paint2.setTextSize(1.0f);
                Paint.FontMetrics fontMetrics2 = paint2.getFontMetrics();
                setTextSize(0, (f10 / ((fontMetrics2.bottom - fontMetrics2.top) + fontMetrics2.leading)) * 0.95f);
            }
        }
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6811e;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        a();
    }

    @Override // android.widget.TextView
    public final void onEditorAction(int i6) {
        LogTagBuildersKt.info(this, "onEditorAction actionCode: " + i6);
        if (i6 == 6) {
            clearFocus();
        }
        super.onEditorAction(i6);
    }

    @Override // android.view.View
    public void onFinishInflate() {
        super.onFinishInflate();
        setOnFocusChangeListener(this);
        EditTitleFilter editTitleFilter = EditTitleFilter.INSTANCE;
        Context context = getContext();
        k.l(context, "context");
        setFilters(EditTitleFilter.getFilter$default(editTitleFilter, context, this, 30, false, 8, null));
        setKeyListener(null);
        setPrivateImeOptions("disableImage=true;disableSticker=true;disableGifKeyboard=true");
    }

    @Override // android.view.View.OnFocusChangeListener
    public final void onFocusChange(View view, boolean z2) {
        if (z2) {
            LogTagBuildersKt.info(this, "prepareEditing");
            setKeyListener(this.f6812h);
            setHint("");
            return;
        }
        LogTagBuildersKt.info(this, "completeEditing");
        d();
        setKeyListener(null);
        setHint(this.f6813i);
        Editable text = getText();
        k.l(text, "text");
        setText(n.K0(text).toString());
        Selection.setSelection(getText(), 0, 0);
    }

    @Override // android.widget.TextView, android.view.View
    public final boolean onKeyPreIme(int i6, KeyEvent keyEvent) {
        LogTagBuildersKt.info(this, "onKeyPreIme keyCode: " + i6 + " action: " + (keyEvent != null ? Integer.valueOf(keyEvent.getAction()) : null));
        if (i6 == 4) {
            boolean z2 = false;
            if (keyEvent != null && keyEvent.getAction() == 1) {
                z2 = true;
            }
            if (z2) {
                clearFocus();
            }
        }
        return super.onKeyPreIme(i6, keyEvent);
    }

    @Override // android.widget.TextView
    public final void onTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        super.onTextChanged(charSequence, i6, i10, i11);
        b();
        a();
    }
}
