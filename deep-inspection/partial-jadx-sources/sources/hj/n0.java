package hj;

import android.view.View;
import android.widget.FrameLayout;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.log.LogTag;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.common.ui.IconViewContainer;

/* JADX INFO: loaded from: classes2.dex */
public final class n0 extends androidx.recyclerview.widget.r implements LogTag {
    public boolean A;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final String f13778z = "AppsEdge.FavoriteItemAnimator";

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13778z;
    }

    @Override // androidx.recyclerview.widget.r, androidx.recyclerview.widget.y2
    public final boolean l(t2 t2Var) {
        d(t2Var);
        return false;
    }

    @Override // androidx.recyclerview.widget.r, androidx.recyclerview.widget.y2
    public final boolean m(t2 t2Var, t2 t2Var2, int i6, int i10, int i11, int i12) {
        d(t2Var);
        d(t2Var2);
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0022  */
    @Override // androidx.recyclerview.widget.r, androidx.recyclerview.widget.y2
    public final boolean n(t2 t2Var, int i6, int i10, int i11, int i12) {
        boolean z2;
        FrameLayout frameLayout;
        if (this.A) {
            View view = t2Var != null ? t2Var.itemView : null;
            IconViewContainer iconViewContainer = view instanceof IconViewContainer ? (IconViewContainer) view : null;
            if (iconViewContainer == null) {
                z2 = false;
            } else {
                if (iconViewContainer.f7738h != null) {
                    z2 = false;
                } else {
                    z2 = true;
                }
            }
            if (z2) {
                j0 j0Var = t2Var instanceof j0 ? (j0) t2Var : null;
                Object tag = (j0Var == null || (frameLayout = j0Var.f13751i) == null) ? null : frameLayout.getTag();
                AppsEdgeItem appsEdgeItem = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
                if ((appsEdgeItem == null || appsEdgeItem.isEmpty()) ? false : true) {
                    return super.n(t2Var, i6, i10, i11, i12);
                }
            }
        }
        d(t2Var);
        return false;
    }

    @Override // androidx.recyclerview.widget.r, androidx.recyclerview.widget.y2
    public final boolean o(t2 t2Var) {
        d(t2Var);
        return false;
    }
}
