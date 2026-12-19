package y3;

import androidx.window.extensions.embedding.SplitInfo;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class h extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ l f25926e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i f25927h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(l lVar, i iVar) {
        super(1);
        this.f25926e = lVar;
        this.f25927h = iVar;
    }

    public final void a(List list) {
        gi.k.m(list, "values");
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (obj instanceof SplitInfo) {
                arrayList.add(obj);
            }
        }
        this.f25926e.a(this.f25927h.f25929b.a(arrayList));
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        a((List) obj);
        return mm.n.f17980a;
    }
}
