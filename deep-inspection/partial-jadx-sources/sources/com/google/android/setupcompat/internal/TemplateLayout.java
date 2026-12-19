package com.google.android.setupcompat.internal;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.sec.android.app.launcher.R;
import e7.f;
import f7.b;
import i7.d;
import java.util.HashMap;
import k0.g;

/* JADX INFO: loaded from: classes.dex */
public class TemplateLayout extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ViewGroup f5454e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HashMap f5455h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f5456i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public g f5457j;

    public TemplateLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5455h = new HashMap();
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, f.f9246f, R.attr.sucLayoutTheme, 0);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(1, 0);
        d(attributeSet);
        super.addView(e(LayoutInflater.from(getContext()), resourceId), -1, generateDefaultLayoutParams());
        ViewGroup viewGroupA = a(resourceId2);
        this.f5454e = viewGroupA;
        if (viewGroupA == null) {
            throw new IllegalArgumentException("Container cannot be null in TemplateLayout");
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    public ViewGroup a(int i6) {
        return (ViewGroup) findViewById(i6);
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i6, ViewGroup.LayoutParams layoutParams) {
        this.f5454e.addView(view, i6, layoutParams);
    }

    public final d b(Class cls) {
        return (d) this.f5455h.get(cls);
    }

    public final View c(LayoutInflater layoutInflater, int i6, int i10) {
        if (i10 == 0) {
            throw new IllegalArgumentException("android:layout not specified for TemplateLayout");
        }
        if (i6 != 0) {
            layoutInflater = LayoutInflater.from(new b(layoutInflater.getContext(), i6));
        }
        return layoutInflater.inflate(i10, (ViewGroup) this, false);
    }

    public void d(AttributeSet attributeSet) {
    }

    public View e(LayoutInflater layoutInflater, int i6) {
        return c(layoutInflater, 0, i6);
    }

    public final void f(Class cls, d dVar) {
        this.f5455h.put(cls, dVar);
    }

    public float getXFraction() {
        return this.f5456i;
    }

    public void setXFraction(float f10) {
        this.f5456i = f10;
        int width = getWidth();
        if (width != 0) {
            setTranslationX(width * f10);
        } else if (this.f5457j == null) {
            this.f5457j = new g(5, this);
            getViewTreeObserver().addOnPreDrawListener(this.f5457j);
        }
    }
}
