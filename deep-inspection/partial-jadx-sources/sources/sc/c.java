package sc;

import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.Guideline;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextView f22420e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ImageView f22421h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearLayout f22422i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Guideline f22423j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Guideline f22424k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final TextView f22425l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final TextView f22426m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public tc.a f22427n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Integer f22428o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Integer f22429p;

    public c(Object obj, View view, TextView textView, ImageView imageView, LinearLayout linearLayout, Guideline guideline, Guideline guideline2, TextView textView2, TextView textView3) {
        super(obj, view, 0);
        this.f22420e = textView;
        this.f22421h = imageView;
        this.f22422i = linearLayout;
        this.f22423j = guideline;
        this.f22424k = guideline2;
        this.f22425l = textView2;
        this.f22426m = textView3;
    }

    public abstract void c(tc.a aVar);

    public abstract void d(Integer num);

    public abstract void e(Integer num);
}
