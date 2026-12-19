package de;

import android.view.View;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes2.dex */
public abstract class o extends ViewDataBinding {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f8806i = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextView f8807e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public pe.g f8808h;

    public o(Object obj, View view, TextView textView) {
        super(obj, view, 0);
        this.f8807e = textView;
    }

    public abstract void c(pe.g gVar);
}
