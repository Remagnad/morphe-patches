package sc;

import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.Guideline;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextView f22404e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f22405h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearLayout f22406i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final TextView f22407j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Guideline f22408k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Integer f22409l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Boolean f22410m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Boolean f22411n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Float f22412o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Integer f22413p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Boolean f22414q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Boolean f22415r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Boolean f22416s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Float f22417t;

    public a(Object obj, View view, TextView textView, LinearLayout linearLayout, LinearLayout linearLayout2, TextView textView2, Guideline guideline) {
        super(obj, view, 0);
        this.f22404e = textView;
        this.f22405h = linearLayout;
        this.f22406i = linearLayout2;
        this.f22407j = textView2;
        this.f22408k = guideline;
    }

    public abstract void c(Boolean bool);

    public abstract void d(Integer num);

    public abstract void e(Boolean bool);

    public abstract void f(Boolean bool);

    public abstract void g(Integer num);

    public abstract void h(Boolean bool);

    public abstract void i(Boolean bool);

    public abstract void j(Float f10);

    public abstract void k(Float f10);
}
