package d9;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;

/* JADX INFO: loaded from: classes.dex */
public abstract class l0 extends ViewDataBinding {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final /* synthetic */ int f8496q = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f8497e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ImageView f8498h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearLayout f8499i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final TextView f8500j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ContrastTextView f8501k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ContrastTextView f8502l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ContrastTextView f8503m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ImageView f8504n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ContrastTextView f8505o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public u9.c f8506p;

    public l0(Object obj, View view, FrameLayout frameLayout, ImageView imageView, LinearLayout linearLayout, TextView textView, ContrastTextView contrastTextView, ContrastTextView contrastTextView2, ContrastTextView contrastTextView3, ImageView imageView2, ContrastTextView contrastTextView4) {
        super(obj, view, 1);
        this.f8497e = frameLayout;
        this.f8498h = imageView;
        this.f8499i = linearLayout;
        this.f8500j = textView;
        this.f8501k = contrastTextView;
        this.f8502l = contrastTextView2;
        this.f8503m = contrastTextView3;
        this.f8504n = imageView2;
        this.f8505o = contrastTextView4;
    }

    public abstract void c(u9.c cVar);
}
