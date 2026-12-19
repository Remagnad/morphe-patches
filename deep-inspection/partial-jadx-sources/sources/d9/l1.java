package d9;

import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes.dex */
public abstract class l1 extends ViewDataBinding {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f8507l = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f8508e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f8509h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f8510i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final TextView f8511j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public u9.c f8512k;

    public l1(Object obj, View view, LinearLayout linearLayout, TextView textView, TextView textView2, TextView textView3) {
        super(obj, view, 0);
        this.f8508e = linearLayout;
        this.f8509h = textView;
        this.f8510i = textView2;
        this.f8511j = textView3;
    }

    public abstract void c(u9.c cVar);
}
