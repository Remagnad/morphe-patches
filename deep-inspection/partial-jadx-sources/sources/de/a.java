package de;

import android.view.View;
import android.widget.Button;
import androidx.constraintlayout.widget.Guideline;
import androidx.databinding.ViewDataBinding;
import ue.c0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Button f8749e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Guideline f8750h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Boolean f8751i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Integer f8752j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Integer f8753k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Boolean f8754l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public c0 f8755m;

    public a(Object obj, View view, Button button, Guideline guideline) {
        super(obj, view, 0);
        this.f8749e = button;
        this.f8750h = guideline;
    }

    public abstract void c(c0 c0Var);

    public abstract void d(Boolean bool);

    public abstract void e(Boolean bool);

    public abstract void f(Integer num);

    public abstract void g(Integer num);
}
