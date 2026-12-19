package oa;

import android.view.View;
import android.widget.ImageButton;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes2.dex */
public abstract class w extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageButton f18843e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ra.b f18844h;

    public w(Object obj, View view, ImageButton imageButton) {
        super(obj, view, 0);
        this.f18843e = imageButton;
    }

    public abstract void c(ra.b bVar);
}
