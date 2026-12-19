package d9;

import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes.dex */
public abstract class y extends ViewDataBinding {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f8608k = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f8609e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f8610h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearLayout f8611i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public u9.c f8612j;

    public y(Object obj, View view, ImageView imageView, TextView textView, LinearLayout linearLayout) {
        super(obj, view, 1);
        this.f8609e = imageView;
        this.f8610h = textView;
        this.f8611i = linearLayout;
    }

    public abstract void c(u9.c cVar);
}
