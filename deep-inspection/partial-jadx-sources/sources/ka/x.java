package ka;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayout;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ApplistCellLayout f16394e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f16395h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f16396i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ List f16397j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ IconView f16398k;

    public x(ApplistCellLayout applistCellLayout, int i6, ArrayList arrayList, ArrayList arrayList2, IconView iconView) {
        this.f16394e = applistCellLayout;
        this.f16395h = i6;
        this.f16396i = arrayList;
        this.f16397j = arrayList2;
        this.f16398k = iconView;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator, boolean z2) {
        gi.k.m(animator, "animation");
        ApplistCellLayout applistCellLayout = this.f16394e;
        LogTagBuildersKt.info(applistCellLayout, "dropToExistFolder onAnimationEnd");
        ApplistViewModel applistViewModel = applistCellLayout.f6588h;
        if (applistViewModel == null) {
            gi.k.Z("viewModel");
            throw null;
        }
        if (applistViewModel.c0(this.f16395h, new r9.p(applistCellLayout, this.f16396i, this.f16397j, this.f16398k, 4))) {
            return;
        }
        LogTagBuildersKt.info(applistCellLayout, "dropToExistFolder no folder in items");
        ApplistCellLayout.c(applistCellLayout, this.f16396i, this.f16397j);
    }
}
