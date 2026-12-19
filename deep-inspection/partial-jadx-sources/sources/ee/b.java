package ee;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.common.util.SplitBounds;
import gi.k;
import java.time.Duration;
import java.util.List;
import w8.h0;

/* JADX INFO: loaded from: classes2.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List f9705a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SplitBounds f9706b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final h0 f9707c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f9708d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final List f9709e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final MutableLiveData f9710f;

    public b(List list, SplitBounds splitBounds, h0 h0Var, boolean z2, List list2) {
        k.m(list, "tasks");
        k.m(splitBounds, "splitBounds");
        k.m(h0Var, "lockData");
        k.m(list2, "isCoverLauncherTask");
        this.f9705a = list;
        this.f9706b = splitBounds;
        this.f9707c = h0Var;
        this.f9708d = z2;
        this.f9709e = list2;
        this.f9710f = new MutableLiveData(Duration.ZERO);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return k.d(this.f9705a, bVar.f9705a) && k.d(this.f9706b, bVar.f9706b) && k.d(this.f9707c, bVar.f9707c) && this.f9708d == bVar.f9708d && k.d(this.f9709e, bVar.f9709e);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v7, types: [int] */
    /* JADX WARN: Type inference failed for: r1v5, types: [int] */
    /* JADX WARN: Type inference failed for: r1v6 */
    /* JADX WARN: Type inference failed for: r1v7 */
    public final int hashCode() {
        int iHashCode = (this.f9707c.hashCode() + ((this.f9706b.hashCode() + (this.f9705a.hashCode() * 31)) * 31)) * 31;
        boolean z2 = this.f9708d;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return this.f9709e.hashCode() + ((iHashCode + r10) * 31);
    }

    public final String toString() {
        return "TaskData(tasks=" + this.f9705a + ", splitBounds=" + this.f9706b + ", lockData=" + this.f9707c + ", isRunning=" + this.f9708d + ", isCoverLauncherTask=" + this.f9709e + ")";
    }
}
