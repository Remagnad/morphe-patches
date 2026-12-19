package ej;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.samsung.app.honeyspace.edge.appsedge.common.RoundedCornerLayout;
import com.samsung.app.honeyspace.edge.appsedge.common.ui.TabStrip;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeRecyclerView;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeScrollView;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f9848e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f9849h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final AppsEdgeScrollView f9850i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final RoundedCornerLayout f9851j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final View f9852k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final View f9853l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final AppsEdgeRecyclerView f9854m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final LinearLayout f9855n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final TabStrip f9856o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final View f9857p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final AppsEdgeRecyclerView f9858q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final FrameLayout f9859r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public AppsEdgeViewModel f9860s;

    public a(Object obj, View view, FrameLayout frameLayout, LinearLayout linearLayout, AppsEdgeScrollView appsEdgeScrollView, RoundedCornerLayout roundedCornerLayout, View view2, View view3, AppsEdgeRecyclerView appsEdgeRecyclerView, LinearLayout linearLayout2, TabStrip tabStrip, View view4, AppsEdgeRecyclerView appsEdgeRecyclerView2, FrameLayout frameLayout2) {
        super(obj, view, 8);
        this.f9848e = frameLayout;
        this.f9849h = linearLayout;
        this.f9850i = appsEdgeScrollView;
        this.f9851j = roundedCornerLayout;
        this.f9852k = view2;
        this.f9853l = view3;
        this.f9854m = appsEdgeRecyclerView;
        this.f9855n = linearLayout2;
        this.f9856o = tabStrip;
        this.f9857p = view4;
        this.f9858q = appsEdgeRecyclerView2;
        this.f9859r = frameLayout2;
    }

    public abstract void c(AppsEdgeViewModel appsEdgeViewModel);
}
