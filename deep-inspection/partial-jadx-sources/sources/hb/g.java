package hb;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13048e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f13049h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g(int i6, i0 i0Var) {
        super(1);
        this.f13048e = i6;
        this.f13049h = i0Var;
    }

    public final void a(cb.n nVar) {
        int i6 = this.f13048e;
        i0 i0Var = this.f13049h;
        switch (i6) {
            case 1:
                gi.k.m(nVar, ParserConstants.TAG_ITEM);
                LogTagBuildersKt.info(i0Var, "Package available: " + nVar + " " + i0Var.d0());
                i0.d(i0Var);
                break;
            case 2:
                gi.k.m(nVar, ParserConstants.TAG_ITEM);
                LogTagBuildersKt.info(i0Var, "Package unavailable: " + nVar + " " + i0Var.d0());
                i0.d(i0Var);
                break;
            case 3:
                gi.k.m(nVar, ParserConstants.TAG_ITEM);
                LogTagBuildersKt.info(i0Var, "Package suspended: " + nVar + " " + i0Var.d0());
                i0.d(i0Var);
                break;
            default:
                gi.k.m(nVar, ParserConstants.TAG_ITEM);
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(i0Var), null, null, new j(nVar, i0Var, null), 3, null);
                break;
        }
    }

    public final void b(List list) {
        int i6 = this.f13048e;
        i0 i0Var = this.f13049h;
        switch (i6) {
            case 0:
                gi.k.m(list, "removedItems");
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    cb.n nVar = (cb.n) it.next();
                    LogTagBuildersKt.info(i0Var, "checkValidationForSecureFolder [REMOVED] : " + nVar);
                    i0Var.R().c(nVar, "checkValidationForSecureFolder");
                    i0Var.f13071j.remove(nVar);
                }
                i0.Z0(i0Var, list);
                break;
            default:
                gi.k.m(list, "removed");
                if (!list.isEmpty()) {
                    Iterator it2 = list.iterator();
                    while (it2.hasNext()) {
                        cb.n nVar2 = (cb.n) it2.next();
                        LogTagBuildersKt.info(i0Var, "Package removed: " + nVar2 + " " + i0Var.d0());
                        i0Var.f13071j.remove(nVar2);
                        i0Var.R().c(nVar2, "package removed");
                    }
                    i0.Z0(i0Var, list);
                }
                break;
        }
    }

    @Override // um.c
    public final /* bridge */ /* synthetic */ Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f13048e) {
            case 0:
                b((List) obj);
                break;
            case 1:
                a((cb.n) obj);
                break;
            case 2:
                a((cb.n) obj);
                break;
            case 3:
                a((cb.n) obj);
                break;
            case 4:
                a((cb.n) obj);
                break;
            default:
                b((List) obj);
                break;
        }
        return nVar;
    }
}
