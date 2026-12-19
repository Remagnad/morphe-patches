package dc;

import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f8689e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m f8690h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ItemData f8691i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ j(m mVar, ItemData itemData, int i6) {
        super(1);
        this.f8689e = i6;
        this.f8690h = mVar;
        this.f8691i = itemData;
    }

    public final void invoke(String str) {
        int i6 = this.f8689e;
        ItemData itemData = this.f8691i;
        m mVar = this.f8690h;
        switch (i6) {
            case 0:
                gi.k.m(str, "it");
                mVar.f8710i.deleteItem(itemData, "invalid shortcut intent - ".concat(str));
                break;
            case 1:
                gi.k.m(str, "it");
                HoneyDataSource honeyDataSource = mVar.f8710i;
                gi.k.l(itemData, "data");
                honeyDataSource.deleteItem(itemData, "invalid shortcut intent");
                break;
            case 2:
                gi.k.m(str, "it");
                HoneyDataSource honeyDataSource2 = mVar.f8710i;
                gi.k.l(itemData, "child");
                honeyDataSource2.deleteItem(itemData, "invalid pair apps item");
                break;
            case 3:
                gi.k.m(str, "it");
                mVar.f8710i.deleteItem(itemData, "invalid pair apps item");
                break;
            default:
                gi.k.m(str, "it");
                mVar.f8710i.deleteItem(itemData, "invalid shortcut in hotseat");
                break;
        }
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f8689e) {
            case 0:
                invoke((String) obj);
                break;
            case 1:
                invoke((String) obj);
                break;
            case 2:
                invoke((String) obj);
                break;
            case 3:
                invoke((String) obj);
                break;
            default:
                invoke((String) obj);
                break;
        }
        return nVar;
    }
}
