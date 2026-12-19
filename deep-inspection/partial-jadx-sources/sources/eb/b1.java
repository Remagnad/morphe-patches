package eb;

import com.honeyspace.sdk.source.entity.FolderItem;

/* JADX INFO: loaded from: classes2.dex */
public final class b1 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9287e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h1 f9288h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b1(h1 h1Var, int i6) {
        super(1);
        this.f9287e = i6;
        this.f9288h = h1Var;
    }

    public final void a(FolderItem folderItem) {
        int i6 = this.f9287e;
        h1 h1Var = this.f9288h;
        switch (i6) {
            case 1:
                o0.D(h1Var, folderItem, false, 6);
                break;
            default:
                o0.D(h1Var, folderItem, false, 6);
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f9287e) {
            case 0:
                boolean zBooleanValue = ((Boolean) obj).booleanValue();
                h1 h1Var = this.f9288h;
                if (!zBooleanValue) {
                    h1Var.q().c();
                } else {
                    h1Var.G();
                }
                break;
            case 1:
                a((FolderItem) obj);
                break;
            default:
                a((FolderItem) obj);
                break;
        }
        return nVar;
    }
}
