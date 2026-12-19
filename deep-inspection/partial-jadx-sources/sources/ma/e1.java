package ma;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class e1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17594e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17595h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f17596i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ HiddenType f17597j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e1(ApplistViewModel applistViewModel, List list, HiddenType hiddenType, Continuation continuation) {
        super(2, continuation);
        this.f17595h = applistViewModel;
        this.f17596i = list;
        this.f17597j = hiddenType;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e1(this.f17595h, this.f17596i, this.f17597j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        AppItem appItem;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17594e;
        ApplistViewModel applistViewModel = this.f17595h;
        if (i6 == 0) {
            uh.a.l0(obj);
            LogTagBuildersKt.info(applistViewModel, "showApps showItems size : " + this.f17596i.size());
            ia.a aVar = applistViewModel.f6654h;
            HiddenType hiddenType = this.f17597j;
            List<ComponentKey> list = this.f17596i;
            this.f17594e = 1;
            fa.q qVar = (fa.q) aVar;
            obj = qVar.f10932o.handleUnHidden(hiddenType, list, qVar.f10941y, new fa.p(qVar), new fa.c(qVar, 1), this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        List list2 = (List) obj;
        if (!list2.isEmpty()) {
            applistViewModel.getClass();
            LogTagBuildersKt.info(applistViewModel, "showApps : ".concat(ApplistViewModel.C(list2)));
            ArrayList<ha.c> arrayList = new ArrayList();
            for (Object obj2 : list2) {
                ha.c cVar = (ha.c) obj2;
                Iterator<T> it = applistViewModel.w.getPackageSource().getActivityList().iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    appItem = cVar.f12930e;
                    gi.k.k(appItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                } while (!gi.k.d((ComponentKey) next, appItem.getComponent()));
                if (next != null) {
                    arrayList.add(obj2);
                }
            }
            for (ha.c cVar2 : arrayList) {
                boolean zX = ApplistViewModel.X(cVar2.f12930e);
                ObservableArrayList observableArrayList = applistViewModel.C;
                if (!zX || applistViewModel.T0) {
                    ArrayList arrayList2 = applistViewModel.E;
                    if (zX) {
                        applistViewModel.m(arrayList2, cVar2);
                    } else if (applistViewModel.T0) {
                        applistViewModel.m(observableArrayList, cVar2);
                    } else {
                        applistViewModel.m(arrayList2, cVar2);
                    }
                } else {
                    applistViewModel.m(observableArrayList, cVar2);
                }
            }
            if (applistViewModel.B()) {
                applistViewModel.D0(true);
            }
        }
        return mm.n.f17980a;
    }
}
