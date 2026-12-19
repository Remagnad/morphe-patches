package nn;

import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final p f18512a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f18513b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final o f18514c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final androidx.activity.result.j f18515d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Map f18516e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public volatile d f18517f;

    public y(w8.h hVar) {
        this.f18512a = (p) hVar.f24854h;
        this.f18513b = (String) hVar.f24855i;
        c4.c cVar = (c4.c) hVar.f24856j;
        cVar.getClass();
        this.f18514c = new o(cVar);
        this.f18515d = (androidx.activity.result.j) hVar.f24857k;
        Map map = (Map) hVar.f24858l;
        byte[] bArr = on.c.f19545a;
        this.f18516e = map.isEmpty() ? Collections.emptyMap() : Collections.unmodifiableMap(new LinkedHashMap(map));
    }

    public final String a(String str) {
        return this.f18514c.c(str);
    }

    public final String toString() {
        return "Request{method=" + this.f18513b + ", url=" + this.f18512a + ", tags=" + this.f18516e + '}';
    }
}
