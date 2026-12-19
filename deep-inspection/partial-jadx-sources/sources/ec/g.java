package ec;

import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g extends ViewDataBinding {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f9680k = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f9681e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ConstraintLayout f9682h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ImageView f9683i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final TextView f9684j;

    public g(Object obj, View view, ImageView imageView, ConstraintLayout constraintLayout, ImageView imageView2, TextView textView) {
        super(obj, view, 0);
        this.f9681e = imageView;
        this.f9682h = constraintLayout;
        this.f9683i = imageView2;
        this.f9684j = textView;
    }
}
