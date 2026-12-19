package yi;

import com.honeyspace.sdk.Honey;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ i f26128e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(i iVar) {
        super(0);
        this.f26128e = iVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        Honey.DefaultImpls.doOnStateChangeStart$default(this.f26128e, i.E, 300L, false, 4, null);
        return n.f17980a;
    }
}
