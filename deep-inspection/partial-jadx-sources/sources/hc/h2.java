package hc;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;

/* JADX INFO: loaded from: classes2.dex */
public final class h2 extends androidx.recyclerview.widget.i0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f13322c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ androidx.recyclerview.widget.k1 f13323d;

    public /* synthetic */ h2(androidx.recyclerview.widget.k1 k1Var, int i6) {
        this.f13322c = i6;
        this.f13323d = k1Var;
    }

    @Override // androidx.recyclerview.widget.i0
    public final int c(int i6) {
        int i10 = this.f13322c;
        boolean z2 = true;
        androidx.recyclerview.widget.k1 k1Var = this.f13323d;
        switch (i10) {
            case 0:
                IconItem iconItem = ((i2) k1Var).f13333h;
                gi.k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                return (((AppItem) iconItem).getRunningTaskIdList().size() > 4 || i6 < 3) ? 1 : 2;
            default:
                qk.b bVar = (qk.b) k1Var;
                int itemViewType = bVar.getItemViewType(i6);
                if (itemViewType != 0 && itemViewType != 3 && itemViewType != 5 && itemViewType != 8 && itemViewType != 9) {
                    z2 = false;
                }
                if (z2) {
                    return 60;
                }
                return 60 / bVar.f20977z;
        }
    }
}
