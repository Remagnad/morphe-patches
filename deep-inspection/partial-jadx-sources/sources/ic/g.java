package ic;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import java.util.Iterator;
import java.util.List;
import s9.z;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HotseatCellLayout f14229e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderIconView f14230h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f14231i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ IconView f14232j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ fc.i f14233k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f14234l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ o f14235m;

    public g(HotseatCellLayout hotseatCellLayout, FolderIconView folderIconView, List list, IconView iconView, fc.i iVar, int i6, o oVar) {
        this.f14229e = hotseatCellLayout;
        this.f14230h = folderIconView;
        this.f14231i = list;
        this.f14232j = iconView;
        this.f14233k = iVar;
        this.f14234l = i6;
        this.f14235m = oVar;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator, boolean z2) {
        gi.k.m(animator, "animation");
        HotseatCellLayout hotseatCellLayout = this.f14229e;
        LogTagBuildersKt.info(hotseatCellLayout, "dropToCreateFolder onAnimationEnd");
        this.f14230h.setVisibility(0);
        Iterator it = this.f14231i.iterator();
        while (it.hasNext()) {
            ViewExtensionKt.removeFromParent((View) it.next());
        }
        hotseatCellLayout.x(this.f14232j);
        hotseatCellLayout.getOccupied().markCells(this.f14233k.c(), 0, 1, 1, true);
        hotseatCellLayout.B(new z(hotseatCellLayout, this.f14234l, this.f14235m));
    }
}
