package ka;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayout;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ApplistCellLayout f16385e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderIconView f16386h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ IconView f16387i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ List f16388j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ List f16389k;

    public w(ApplistCellLayout applistCellLayout, FolderIconView folderIconView, IconView iconView, ArrayList arrayList, ArrayList arrayList2) {
        this.f16385e = applistCellLayout;
        this.f16386h = folderIconView;
        this.f16387i = iconView;
        this.f16388j = arrayList;
        this.f16389k = arrayList2;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator, boolean z2) {
        gi.k.m(animator, "animation");
        ApplistCellLayout applistCellLayout = this.f16385e;
        LogTagBuildersKt.info(applistCellLayout, "dropToCreateFolder onAnimationEnd");
        FolderIconView folderIconView = this.f16386h;
        if (folderIconView != null) {
            folderIconView.setVisibility(0);
        }
        ApplistViewModel applistViewModel = applistCellLayout.f6588h;
        if (applistViewModel == null) {
            gi.k.Z("viewModel");
            throw null;
        }
        ma.d dVar = applistViewModel.f6673n1;
        if (dVar != null) {
            ((y1) dVar).m(this.f16387i.getItemId());
        }
        if (!(folderIconView instanceof SearchableView)) {
            folderIconView = null;
        }
        int itemId = folderIconView != null ? folderIconView.getItemId() : -1;
        ApplistViewModel applistViewModel2 = applistCellLayout.f6588h;
        if (applistViewModel2 == null) {
            gi.k.Z("viewModel");
            throw null;
        }
        if (applistViewModel2.c0(itemId, new r9.p(applistCellLayout, this.f16388j, this.f16389k, this.f16386h, 3))) {
            return;
        }
        LogTagBuildersKt.info(applistCellLayout, "dropToCreateFolder no folder in items");
        ApplistCellLayout.c(applistCellLayout, this.f16388j, this.f16389k);
    }
}
