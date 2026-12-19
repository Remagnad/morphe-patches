package jf;

import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15578e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q f15579h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ItemData f15580i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ k(q qVar, ItemData itemData, int i6) {
        super(1);
        this.f15578e = i6;
        this.f15579h = qVar;
        this.f15580i = itemData;
    }

    public final void invoke(String str) {
        int i6 = this.f15578e;
        ItemData itemData = this.f15580i;
        q qVar = this.f15579h;
        switch (i6) {
            case 0:
                gi.k.m(str, "it");
                qVar.f15621i.deleteItem(itemData, "invalid shortcut in workspace(" + str + ")");
                break;
            case 1:
                gi.k.m(str, "it");
                HoneyDataSource honeyDataSource = qVar.f15621i;
                gi.k.l(itemData, "data");
                honeyDataSource.deleteItem(itemData, "invalid shortcut intent - ".concat(str));
                break;
            case 2:
                gi.k.m(str, "it");
                qVar.f15621i.deleteItem(itemData, "invalid pair apps in workspace");
                break;
            default:
                gi.k.m(str, "it");
                qVar.f15621i.deleteItem(itemData, "invalid shortcut in workspace");
                break;
        }
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f15578e) {
            case 0:
                invoke((String) obj);
                break;
            case 1:
                invoke((String) obj);
                break;
            case 2:
                invoke((String) obj);
                break;
            default:
                invoke((String) obj);
                break;
        }
        return nVar;
    }
}
