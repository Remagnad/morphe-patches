package d9;

import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes.dex */
public abstract class k extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextView f8481e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ImageView f8482h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f8483i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final LinearLayout f8484j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public t9.a f8485k;

    public k(Object obj, View view, TextView textView, ImageView imageView, TextView textView2, LinearLayout linearLayout) {
        super(obj, view, 0);
        this.f8481e = textView;
        this.f8482h = imageView;
        this.f8483i = textView2;
        this.f8484j = linearLayout;
    }

    public abstract void c(t9.a aVar);
}
