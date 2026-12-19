package fc;

import com.honeyspace.ui.common.util.SplitBounds;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List f11021a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SplitBounds f11022b;

    public o(ArrayList arrayList, SplitBounds splitBounds) {
        gi.k.m(splitBounds, "splitBounds");
        this.f11021a = arrayList;
        this.f11022b = splitBounds;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof o)) {
            return false;
        }
        o oVar = (o) obj;
        return gi.k.d(this.f11021a, oVar.f11021a) && gi.k.d(this.f11022b, oVar.f11022b);
    }

    public final int hashCode() {
        return this.f11022b.hashCode() + (this.f11021a.hashCode() * 31);
    }

    public final String toString() {
        return "TaskData(tasks=" + this.f11021a + ", splitBounds=" + this.f11022b + ")";
    }
}
