package t;

import com.honeyspace.common.constants.ParserConstants;
import fc.i;
import java.util.List;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class a extends k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22659e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f22660h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(List list, int i6) {
        super(1);
        this.f22659e = i6;
        this.f22660h = list;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        int i6 = this.f22659e;
        List list = this.f22660h;
        switch (i6) {
            case 0:
                gi.k.m(obj, "state");
                int size = list.size() - 1;
                if (size >= 0) {
                    int i10 = 0;
                    while (true) {
                        int i11 = i10 + 1;
                        ((um.c) list.get(i10)).invoke(obj);
                        if (i11 <= size) {
                            i10 = i11;
                        }
                    }
                }
                return n.f17980a;
            case 1:
                n2.d dVar = (n2.d) obj;
                gi.k.m(dVar, "it");
                return Boolean.valueOf(list.contains(dVar.o()));
            case 2:
                i iVar = (i) obj;
                gi.k.m(iVar, ParserConstants.TAG_ITEM);
                return Boolean.valueOf(list.contains(Integer.valueOf(iVar.b().getId())));
            default:
                ee.b bVar = (ee.b) obj;
                gi.k.m(bVar, "it");
                return Boolean.valueOf(gi.k.d(bVar.f9705a, list));
        }
    }
}
