package d9;

import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes.dex */
public abstract class g0 extends ViewDataBinding {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f8451j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f8452e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f8453h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public u9.c f8454i;

    public g0(Object obj, View view, LinearLayout linearLayout, TextView textView) {
        super(obj, view, 0);
        this.f8452e = linearLayout;
        this.f8453h = textView;
    }

    public abstract void c(u9.c cVar);
}
