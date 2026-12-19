package d9;

import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;

/* JADX INFO: loaded from: classes.dex */
public abstract class p0 extends ViewDataBinding {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final /* synthetic */ int f8541n = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f8542e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ContrastTextView f8543h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ContrastTextView f8544i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ImageView f8545j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ContrastTextView f8546k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final RelativeLayout f8547l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public u9.c f8548m;

    public p0(Object obj, View view, ImageView imageView, ContrastTextView contrastTextView, ContrastTextView contrastTextView2, ImageView imageView2, ContrastTextView contrastTextView3, RelativeLayout relativeLayout) {
        super(obj, view, 1);
        this.f8542e = imageView;
        this.f8543h = contrastTextView;
        this.f8544i = contrastTextView2;
        this.f8545j = imageView2;
        this.f8546k = contrastTextView3;
        this.f8547l = relativeLayout;
    }

    public abstract void c(u9.c cVar);
}
