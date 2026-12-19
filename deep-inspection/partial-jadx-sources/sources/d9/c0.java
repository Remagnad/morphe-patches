package d9;

import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes.dex */
public abstract class c0 extends ViewDataBinding {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f8420k = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f8421e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f8422h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f8423i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public u9.c f8424j;

    public c0(Object obj, View view, ImageView imageView, LinearLayout linearLayout, TextView textView) {
        super(obj, view, 0);
        this.f8421e = imageView;
        this.f8422h = linearLayout;
        this.f8423i = textView;
    }

    public abstract void c(u9.c cVar);
}
