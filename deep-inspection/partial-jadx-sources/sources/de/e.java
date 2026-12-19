package de;

import android.view.View;
import androidx.constraintlayout.widget.Guideline;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Guideline f8764e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Boolean f8765h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Float f8766i;

    public e(Object obj, View view, Guideline guideline) {
        super(obj, view, 0);
        this.f8764e = guideline;
    }

    public abstract void c(Boolean bool);

    public abstract void d(Float f10);
}
