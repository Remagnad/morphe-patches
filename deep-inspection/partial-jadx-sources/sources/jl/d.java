package jl;

import android.view.View;
import android.widget.FrameLayout;
import androidx.appcompat.widget.Toolbar;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes2.dex */
public abstract class d extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f15726e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Toolbar f15727h;

    public d(Object obj, View view, FrameLayout frameLayout, Toolbar toolbar) {
        super(obj, view, 0);
        this.f15726e = frameLayout;
        this.f15727h = toolbar;
    }
}
