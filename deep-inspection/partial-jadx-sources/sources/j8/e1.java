package j8;

import com.honeyspace.common.di.HoneySpaceType;
import com.honeyspace.common.log.SALogging;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class e1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HoneySpaceType f14945a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f14946b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f14947c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f14948d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f14949e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList f14950f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f14951g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f14952h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList f14953i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ArrayList f14954j;

    public e1(HoneySpaceType honeySpaceType) {
        gi.k.m(honeySpaceType, SALogging.Constants.Detail.KEY_TYPE);
        this.f14945a = honeySpaceType;
        this.f14946b = true;
        this.f14948d = new ArrayList();
        this.f14949e = new ArrayList();
        this.f14950f = new ArrayList();
        this.f14952h = new ArrayList();
        this.f14953i = new ArrayList();
        this.f14954j = new ArrayList();
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof e1) && this.f14945a == ((e1) obj).f14945a;
    }

    public final int hashCode() {
        return this.f14945a.hashCode();
    }

    public final String toString() {
        return "SpaceItem(type=" + this.f14945a + ")";
    }
}
