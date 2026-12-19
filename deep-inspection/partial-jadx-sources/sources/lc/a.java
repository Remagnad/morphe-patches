package lc;

import android.view.View;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.overlayapps.presentation.OverlayAppsContainer;
import com.honeyspace.ui.honeypots.overlayapps.presentation.OverlayAppsContainerView;
import com.honeyspace.ui.honeypots.overlayapps.viewmodel.OverlayAppsViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final /* synthetic */ int f16825n = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f16826e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final OverlayAppsContainer f16827h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f16828i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final TextView f16829j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final OverlayAppsContainerView f16830k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final c f16831l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public OverlayAppsViewModel f16832m;

    public a(Object obj, View view, View view2, OverlayAppsContainer overlayAppsContainer, View view3, TextView textView, OverlayAppsContainerView overlayAppsContainerView, c cVar) {
        super(obj, view, 1);
        this.f16826e = view2;
        this.f16827h = overlayAppsContainer;
        this.f16828i = view3;
        this.f16829j = textView;
        this.f16830k = overlayAppsContainerView;
        this.f16831l = cVar;
    }

    public abstract void c(OverlayAppsViewModel overlayAppsViewModel);
}
