package nb;

import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends gi.k {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ int f18124q;

    public /* synthetic */ a(int i6) {
        this.f18124q = i6;
    }

    public final boolean e0(AppsEdgeItem appsEdgeItem, AppsEdgeItem appsEdgeItem2) {
        switch (this.f18124q) {
            case 3:
                return gi.k.d(appsEdgeItem, appsEdgeItem2);
            default:
                return appsEdgeItem.getPosition() == appsEdgeItem2.getPosition() && gi.k.d(appsEdgeItem, appsEdgeItem2);
        }
    }

    public final boolean f0(AppsEdgeItem appsEdgeItem, AppsEdgeItem appsEdgeItem2) {
        switch (this.f18124q) {
            case 3:
                return appsEdgeItem.getItem().getId() == appsEdgeItem2.getItem().getId();
            default:
                return appsEdgeItem.getPosition() == appsEdgeItem2.getPosition() && gi.k.d(appsEdgeItem, appsEdgeItem2);
        }
    }
}
