package com.google.android.setupdesign.view;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.widget.Button;
import o7.e;

/* JADX INFO: loaded from: classes.dex */
public class NavigationBarButton extends Button {
    public NavigationBarButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        if (isInEditMode()) {
            return;
        }
        Drawable[] compoundDrawablesRelative = getCompoundDrawablesRelative();
        for (int i6 = 0; i6 < compoundDrawablesRelative.length; i6++) {
            Drawable drawable = compoundDrawablesRelative[i6];
            if (drawable != null) {
                compoundDrawablesRelative[i6] = e.a(drawable);
            }
        }
        setCompoundDrawablesRelativeWithIntrinsicBounds(compoundDrawablesRelative[0], compoundDrawablesRelative[1], compoundDrawablesRelative[2], compoundDrawablesRelative[3]);
    }

    private Drawable[] getAllCompoundDrawables() {
        Drawable[] compoundDrawables = getCompoundDrawables();
        Drawable[] compoundDrawablesRelative = getCompoundDrawablesRelative();
        return new Drawable[]{compoundDrawables[0], compoundDrawables[1], compoundDrawables[2], compoundDrawables[3], compoundDrawablesRelative[0], compoundDrawablesRelative[2]};
    }

    public final void a() {
        ColorStateList textColors = getTextColors();
        if (textColors != null) {
            for (Drawable drawable : getAllCompoundDrawables()) {
                if (drawable instanceof e) {
                    e eVar = (e) drawable;
                    eVar.f18603e = textColors;
                    eVar.setColorFilter(textColors.getColorForState(eVar.getState(), 0), PorterDuff.Mode.SRC_IN);
                    eVar.invalidateSelf();
                }
            }
            invalidate();
        }
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawables(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        if (drawable != null) {
            drawable = e.a(drawable);
        }
        if (drawable2 != null) {
            drawable2 = e.a(drawable2);
        }
        if (drawable3 != null) {
            drawable3 = e.a(drawable3);
        }
        if (drawable4 != null) {
            drawable4 = e.a(drawable4);
        }
        super.setCompoundDrawables(drawable, drawable2, drawable3, drawable4);
        a();
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawablesRelative(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        if (drawable != null) {
            drawable = e.a(drawable);
        }
        if (drawable2 != null) {
            drawable2 = e.a(drawable2);
        }
        if (drawable3 != null) {
            drawable3 = e.a(drawable3);
        }
        if (drawable4 != null) {
            drawable4 = e.a(drawable4);
        }
        super.setCompoundDrawablesRelative(drawable, drawable2, drawable3, drawable4);
        a();
    }

    @Override // android.widget.TextView
    public void setTextColor(ColorStateList colorStateList) {
        super.setTextColor(colorStateList);
        a();
    }
}
