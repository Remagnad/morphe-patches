package jc;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15416e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15417h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ v(HotseatViewModel hotseatViewModel, int i6) {
        super(1);
        this.f15416e = i6;
        this.f15417h = hotseatViewModel;
    }

    public final void a(fc.i iVar) {
        int i6 = this.f15416e;
        HotseatViewModel hotseatViewModel = this.f15417h;
        switch (i6) {
            case 0:
                gi.k.m(iVar, ParserConstants.TAG_ITEM);
                LogTagBuildersKt.info(hotseatViewModel, "Package changed [REMOVED] : " + iVar);
                ((dc.m) hotseatViewModel.f6992k).a(iVar, "package changed");
                if (iVar instanceof fc.c) {
                    hotseatViewModel.V();
                }
                hotseatViewModel.P.remove(iVar);
                HotseatViewModel.j0(this.f15417h, true, true, null, true, null, false, 52);
                break;
            case 1:
                gi.k.m(iVar, ParserConstants.TAG_ITEM);
                uh.a.o0(hotseatViewModel.f6992k, iVar, hotseatViewModel.L, iVar.c(), 8);
                break;
            case 2:
                gi.k.m(iVar, ParserConstants.TAG_ITEM);
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new w(hotseatViewModel, iVar, null), 3, null);
                break;
            default:
                gi.k.m(iVar, "updateItem");
                uh.a.o0(hotseatViewModel.f6992k, iVar, hotseatViewModel.L, 0, 12);
                break;
        }
    }

    public final void b(List list) {
        int i6 = this.f15416e;
        HotseatViewModel hotseatViewModel = this.f15417h;
        switch (i6) {
            case 3:
                gi.k.m(list, "removed");
                LogTagBuildersKt.info(hotseatViewModel, "Package removed : ".concat(nm.m.M0(list, null, null, null, fa.d.J, 31)));
                if (!list.isEmpty()) {
                    Iterator it = list.iterator();
                    while (it.hasNext()) {
                        fc.i iVar = (fc.i) it.next();
                        hotseatViewModel.P.remove(iVar);
                        ((dc.m) hotseatViewModel.f6992k).a(iVar, "package removed");
                        if (iVar instanceof fc.c) {
                            hotseatViewModel.V();
                        }
                    }
                    a aVar = hotseatViewModel.A0;
                    ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
                    Iterator it2 = list.iterator();
                    while (it2.hasNext()) {
                        arrayList.add(((fc.i) it2.next()).b());
                    }
                    aVar.f(arrayList, new c(hotseatViewModel, 3));
                }
                break;
            default:
                gi.k.m(list, "removedItems");
                Iterator it3 = list.iterator();
                while (it3.hasNext()) {
                    fc.i iVar2 = (fc.i) it3.next();
                    LogTagBuildersKt.info(hotseatViewModel, "checkValidationForSecureFolder [REMOVED] : " + iVar2);
                    ((dc.m) hotseatViewModel.f6992k).a(iVar2, "checkValidationForSecureFolder");
                    hotseatViewModel.P.remove(iVar2);
                }
                HotseatViewModel.j0(this.f15417h, true, true, null, true, null, false, 52);
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f15416e) {
            case 0:
                a((fc.i) obj);
                break;
            case 1:
                a((fc.i) obj);
                break;
            case 2:
                a((fc.i) obj);
                break;
            case 3:
                b((List) obj);
                break;
            case 4:
                AppItem appItem = (AppItem) obj;
                gi.k.m(appItem, "appItem");
                appItem.updatePromiseItem(this.f15417h.f6994l);
                break;
            case 5:
                a((fc.i) obj);
                break;
            default:
                b((List) obj);
                break;
        }
        return nVar;
    }
}
