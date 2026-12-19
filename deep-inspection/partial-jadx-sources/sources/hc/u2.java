package hc;

import com.honeyspace.sdk.source.entity.IconItem;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class u2 extends zn.a {

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final /* synthetic */ int f13513x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final /* synthetic */ List f13514y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final /* synthetic */ androidx.recyclerview.widget.k1 f13515z;

    public /* synthetic */ u2(androidx.recyclerview.widget.k1 k1Var, List list, int i6) {
        this.f13513x = i6;
        this.f13515z = k1Var;
        this.f13514y = list;
    }

    @Override // zn.a
    public final boolean c(int i6, int i10) {
        int i11 = this.f13513x;
        List list = this.f13514y;
        androidx.recyclerview.widget.k1 k1Var = this.f13515z;
        switch (i11) {
            case 0:
                return ((yc.g) ((v2) k1Var).f13530m.get(i6)).f26066e == ((yc.g) list.get(i10)).f26066e;
            case 1:
                return gi.k.d(((ni.d) k1Var).f18226l.get(i6), list.get(i10));
            default:
                return gi.k.d(((qk.b) k1Var).w.get(i6), list.get(i10));
        }
    }

    @Override // zn.a
    public final boolean d(int i6, int i10) {
        int i11 = this.f13513x;
        List list = this.f13514y;
        androidx.recyclerview.widget.k1 k1Var = this.f13515z;
        switch (i11) {
            case 0:
                return ((yc.g) ((v2) k1Var).f13530m.get(i6)).f26066e == ((yc.g) list.get(i10)).f26066e;
            case 1:
                return ((AppsEdgeItem) ((ni.d) k1Var).f18226l.get(i6)).getItem().getId() == ((AppsEdgeItem) list.get(i10)).getItem().getId();
            default:
                IconItem item = ((FromRecentItem) ((qk.b) k1Var).w.get(i6)).getItem();
                Integer numValueOf = item != null ? Integer.valueOf(item.getId()) : null;
                IconItem item2 = ((FromRecentItem) list.get(i10)).getItem();
                return gi.k.d(numValueOf, item2 != null ? Integer.valueOf(item2.getId()) : null);
        }
    }

    @Override // zn.a
    public final int w() {
        int i6 = this.f13513x;
        List list = this.f13514y;
        switch (i6) {
            case 0:
                break;
            case 1:
                break;
            default:
                break;
        }
        return list.size();
    }

    @Override // zn.a
    public final int x() {
        int i6 = this.f13513x;
        androidx.recyclerview.widget.k1 k1Var = this.f13515z;
        switch (i6) {
            case 0:
                return ((v2) k1Var).f13530m.size();
            case 1:
                return ((ni.d) k1Var).f18226l.size();
            default:
                return ((qk.b) k1Var).w.size();
        }
    }
}
