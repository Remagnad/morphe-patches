package d9;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;

/* JADX INFO: loaded from: classes.dex */
public abstract class a0 extends ViewDataBinding {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f8393l = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ContrastTextView f8394e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ContrastTextView f8395h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ContrastTextView f8396i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ContrastTextView f8397j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public u9.c f8398k;

    public a0(Object obj, View view, ContrastTextView contrastTextView, ContrastTextView contrastTextView2, ContrastTextView contrastTextView3, ContrastTextView contrastTextView4) {
        super(obj, view, 0);
        this.f8394e = contrastTextView;
        this.f8395h = contrastTextView2;
        this.f8396i = contrastTextView3;
        this.f8397j = contrastTextView4;
    }

    public abstract void c(u9.c cVar);
}
