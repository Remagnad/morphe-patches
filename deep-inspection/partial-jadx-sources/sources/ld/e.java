package ld;

import java.util.Objects;
import java.util.function.Predicate;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class e implements Predicate {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f16854a;

    public /* synthetic */ e(int i6) {
        this.f16854a = i6;
    }

    @Override // java.util.function.Predicate
    public final boolean test(Object obj) {
        wh.b bVar;
        switch (this.f16854a) {
            case 0:
                return Objects.isNull(obj);
            case 1:
                return Objects.isNull(obj);
            default:
                vh.c cVar = (vh.c) obj;
                return (cVar == null || (bVar = cVar.f24562a) == null || cVar.f24563b == null || !bVar.isAttachedToWindow()) ? false : true;
        }
    }
}
