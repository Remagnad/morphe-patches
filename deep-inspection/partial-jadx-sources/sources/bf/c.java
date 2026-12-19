package bf;

import com.samsung.android.sdk.command.provider.CommandProvider;
import gi.k;
import java.util.function.Predicate;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class c implements Predicate {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3806a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f3807b;

    public /* synthetic */ c(int i6, Object obj) {
        this.f3806a = i6;
        this.f3807b = obj;
    }

    @Override // java.util.function.Predicate
    public final boolean test(Object obj) {
        int i6 = this.f3806a;
        Object obj2 = this.f3807b;
        switch (i6) {
            case 0:
                um.c cVar = (um.c) obj2;
                k.m(cVar, "$tmp0");
                return ((Boolean) cVar.invoke(obj)).booleanValue();
            case 1:
                um.c cVar2 = (um.c) obj2;
                k.m(cVar2, "$tmp0");
                return ((Boolean) cVar2.invoke(obj)).booleanValue();
            case 2:
                um.c cVar3 = (um.c) obj2;
                k.m(cVar3, "$tmp0");
                return ((Boolean) cVar3.invoke(obj)).booleanValue();
            case 3:
                um.c cVar4 = (um.c) obj2;
                k.m(cVar4, "$tmp0");
                return ((Boolean) cVar4.invoke(obj)).booleanValue();
            case 4:
                um.c cVar5 = (um.c) obj2;
                k.m(cVar5, "$tmp0");
                return ((Boolean) cVar5.invoke(obj)).booleanValue();
            case 5:
                um.c cVar6 = (um.c) obj2;
                k.m(cVar6, "$tmp0");
                return ((Boolean) cVar6.invoke(obj)).booleanValue();
            case 6:
                return ((Boolean) ((um.c) obj2).invoke(obj)).booleanValue();
            default:
                String[] strArr = CommandProvider.f7665e;
                return ((String) obj).equalsIgnoreCase(((CommandProvider) obj2).getCallingPackage());
        }
    }
}
