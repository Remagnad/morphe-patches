package s9;

import com.honeyspace.common.log.SALogging;

/* JADX INFO: loaded from: classes.dex */
public final class s extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22270e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c9.w0 f22271h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ s(c9.w0 w0Var, int i6) {
        super(0);
        this.f22270e = i6;
        this.f22271h = w0Var;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f22270e) {
            case 0:
                invoke();
                break;
            case 1:
                invoke();
                break;
            case 2:
                invoke();
                break;
            default:
                invoke();
                break;
        }
        return nVar;
    }

    public final void invoke() {
        int i6 = this.f22270e;
        c9.w0 w0Var = this.f22271h;
        switch (i6) {
            case 0:
                i9.c cVar = i9.c.f14208e;
                String str = w0Var.f4268a;
                int size = w0Var.f4272e.size();
                cVar.getClass();
                i9.c.e(SALogging.Constants.Screen.HOME_FOLDER_ADD_APPS, size, str);
                break;
            case 1:
                i9.c cVar2 = i9.c.f14208e;
                String str2 = w0Var.f4268a;
                int size2 = w0Var.f4272e.size();
                cVar2.getClass();
                i9.c.e("306", size2, str2);
                break;
            case 2:
                i9.c cVar3 = i9.c.f14208e;
                String str3 = w0Var.f4268a;
                int size3 = w0Var.f4272e.size();
                cVar3.getClass();
                i9.c.e(SALogging.Constants.Screen.HOME_FOLDER_ADD_APPS, size3, str3);
                break;
            default:
                i9.c cVar4 = i9.c.f14208e;
                String str4 = w0Var.f4268a;
                int size4 = w0Var.f4272e.size();
                cVar4.getClass();
                i9.c.e("306", size4, str4);
                break;
        }
    }
}
