package m2;

import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class f extends k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17407e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ um.c f17408h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f(int i6, um.c cVar) {
        super(2);
        this.f17407e = i6;
        this.f17408h = cVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        int i6 = this.f17407e;
        um.c cVar = this.f17408h;
        switch (i6) {
            case 0:
                ((Boolean) obj).booleanValue();
                cVar.invoke(Boolean.valueOf(((Boolean) obj2).booleanValue()));
                return n.f17980a;
            default:
                ((Boolean) obj).booleanValue();
                return (Boolean) cVar.invoke(Boolean.valueOf(((Boolean) obj2).booleanValue()));
        }
    }
}
