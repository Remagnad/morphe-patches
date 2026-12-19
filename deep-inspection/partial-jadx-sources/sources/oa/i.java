package oa;

import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i extends ViewDataBinding {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f18799k = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextView f18800e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f18801h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f18802i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public AppscreenViewModel f18803j;

    public i(Object obj, View view, TextView textView, LinearLayout linearLayout, TextView textView2) {
        super(obj, view, 1);
        this.f18800e = textView;
        this.f18801h = linearLayout;
        this.f18802i = textView2;
    }

    public abstract void c(AppscreenViewModel appscreenViewModel);
}
