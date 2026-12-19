package xa;

import com.honeyspace.common.utils.AppPickerUtils;
import com.honeyspace.common.utils.SemWrapper;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25266e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f25267h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ l f25268i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ h(ArrayList arrayList, l lVar, int i6) {
        super(1);
        this.f25266e = i6;
        this.f25267h = arrayList;
        this.f25268i = lVar;
    }

    public final Boolean a(n2.d dVar) {
        int i6 = this.f25266e;
        boolean z2 = false;
        l lVar = this.f25268i;
        List list = this.f25267h;
        switch (i6) {
            case 0:
                gi.k.m(dVar, "it");
                if (list.contains(new mm.f(dVar.o(), Integer.valueOf(dVar.f().f18014i))) || (dVar.f().f18014i != lVar.c().f6778u && !AppPickerUtils.INSTANCE.isHomeFolder())) {
                    z2 = true;
                }
                return Boolean.valueOf(z2);
            default:
                gi.k.m(dVar, "it");
                if (list.contains(new mm.f(dVar.o(), Integer.valueOf(dVar.f().f18014i))) || (dVar.f().f18014i != lVar.c().f6778u && !SemWrapper.INSTANCE.isDualAppId(dVar.f().f18014i) && !AppPickerUtils.INSTANCE.isHomeFolder())) {
                    z2 = true;
                }
                return Boolean.valueOf(z2);
        }
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        switch (this.f25266e) {
            case 0:
                break;
            default:
                break;
        }
        return a((n2.d) obj);
    }
}
