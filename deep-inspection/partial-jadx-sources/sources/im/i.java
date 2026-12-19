package im;

import java.util.Collections;
import java.util.EnumSet;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Map f14602b = Collections.emptyMap();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f14603a;

    static {
        Collections.unmodifiableSet(EnumSet.noneOf(h.class));
    }

    public i(j jVar) {
        if (jVar == null) {
            throw new NullPointerException("context");
        }
        this.f14603a = jVar;
    }
}
