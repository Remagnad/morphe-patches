package ma;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.BaseItem;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17627e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ BaseItem f17628h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ k(BaseItem baseItem, int i6) {
        super(1);
        this.f17627e = i6;
        this.f17628h = baseItem;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        int i6 = this.f17627e;
        BaseItem baseItem = this.f17628h;
        switch (i6) {
            case 0:
                return Boolean.valueOf(((ha.e) obj).c().getId() == baseItem.getId());
            case 1:
                ha.l lVar = (ha.l) obj;
                gi.k.m(lVar, "it");
                return Boolean.valueOf(lVar.f12950a == baseItem.getId());
            case 2:
                return Boolean.valueOf(((cb.n) obj).d().getId() == baseItem.getId());
            case 3:
                hb.c cVar = (hb.c) obj;
                gi.k.m(cVar, "it");
                return Boolean.valueOf(cVar.f13024a == baseItem.getId());
            case 4:
                fc.i iVar = (fc.i) obj;
                gi.k.m(iVar, "it");
                return Boolean.valueOf(iVar.b().getId() == baseItem.getId());
            default:
                lf.i0 i0Var = (lf.i0) obj;
                gi.k.m(i0Var, ParserConstants.TAG_ITEM);
                return Boolean.valueOf(i0Var.getId() == baseItem.getId());
        }
    }
}
