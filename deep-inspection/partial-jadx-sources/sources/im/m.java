package im;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.TreeMap;

/* JADX INFO: loaded from: classes2.dex */
public final class m {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final List f14624c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final m f14625d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final m f14626e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final m f14627f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final m f14628g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final m f14629h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final m f14630i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final m f14631j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final m f14632k;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l f14633a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f14634b = null;

    static {
        TreeMap treeMap = new TreeMap();
        for (l lVar : l.values()) {
            m mVar = (m) treeMap.put(Integer.valueOf(lVar.f14623e), new m(lVar));
            if (mVar != null) {
                throw new IllegalStateException("Code value duplication between " + mVar.f14633a.name() + " & " + lVar.name());
            }
        }
        f14624c = Collections.unmodifiableList(new ArrayList(treeMap.values()));
        f14625d = l.OK.a();
        l.CANCELLED.a();
        f14626e = l.UNKNOWN.a();
        f14627f = l.INVALID_ARGUMENT.a();
        l.DEADLINE_EXCEEDED.a();
        f14628g = l.NOT_FOUND.a();
        l.ALREADY_EXISTS.a();
        f14629h = l.PERMISSION_DENIED.a();
        f14630i = l.UNAUTHENTICATED.a();
        l.RESOURCE_EXHAUSTED.a();
        f14631j = l.FAILED_PRECONDITION.a();
        l.ABORTED.a();
        l.OUT_OF_RANGE.a();
        l.UNIMPLEMENTED.a();
        l.INTERNAL.a();
        f14632k = l.UNAVAILABLE.a();
        l.DATA_LOSS.a();
    }

    public m(l lVar) {
        this.f14633a = lVar;
    }

    public final boolean equals(Object obj) {
        boolean zEquals;
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof m)) {
            return false;
        }
        m mVar = (m) obj;
        if (this.f14633a == mVar.f14633a) {
            String str = this.f14634b;
            String str2 = mVar.f14634b;
            if (str == null) {
                zEquals = str2 == null;
            } else {
                zEquals = str.equals(str2);
            }
            if (zEquals) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f14633a, this.f14634b});
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("Status{canonicalCode=");
        sb2.append(this.f14633a);
        sb2.append(", description=");
        return com.honeyspace.ui.common.parser.a.m(sb2, this.f14634b, "}");
    }
}
