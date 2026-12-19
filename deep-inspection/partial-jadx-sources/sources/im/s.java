package im;

import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b f14640a;

    static {
        List listEmptyList = Collections.emptyList();
        if (!(listEmptyList.size() <= 32)) {
            throw new IllegalStateException("Invalid size");
        }
        f14640a = new b(Collections.unmodifiableList(listEmptyList));
    }

    public s(b bVar) {
        if (bVar == null) {
            throw new NullPointerException("parent");
        }
    }
}
