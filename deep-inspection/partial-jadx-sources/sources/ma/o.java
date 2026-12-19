package ma;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17646e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17647h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f17648i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(ApplistViewModel applistViewModel, List list, Continuation continuation) {
        super(2, continuation);
        this.f17647h = applistViewModel;
        this.f17648i = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o(this.f17647h, this.f17648i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ObservableArrayList observableArrayList;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17646e;
        if (i6 == 0) {
            uh.a.l0(obj);
            List list = this.f17648i;
            int id2 = ((BaseItem) nm.m.N0(list)).getId();
            ApplistViewModel applistViewModel = this.f17647h;
            ha.e eVarD = applistViewModel.D(id2);
            if (eVarD != null) {
                int newHoneyId = applistViewModel.f6665l.getNewHoneyId();
                ha.d dVarT = applistViewModel.T(applistViewModel.F() ? eVarD.d() : 0, applistViewModel.F() ? eVarD.e() : 0, newHoneyId, eVarD.c());
                ArrayList arrayList = new ArrayList();
                Iterator it = list.iterator();
                while (true) {
                    boolean zHasNext = it.hasNext();
                    observableArrayList = applistViewModel.C;
                    if (!zHasNext) {
                        break;
                    }
                    ha.e eVarD2 = applistViewModel.D(((BaseItem) it.next()).getId());
                    if (eVarD2 != null) {
                        ((fa.q) applistViewModel.f6654h).u(eVarD2, newHoneyId, ContainerType.FOLDER);
                        observableArrayList.remove(eVarD2);
                        arrayList.add(eVarD2);
                    }
                }
                boolean zB = applistViewModel.B();
                nm.o oVar = nm.o.f18313e;
                if (zB) {
                    ApplistViewModel.i(applistViewModel);
                    ApplistViewModel.d0(applistViewModel, arrayList, oVar, true, false, false, 112);
                    applistViewModel.n0();
                    ArrayList arrayList2 = new ArrayList();
                    arrayList2.addAll(observableArrayList);
                    arrayList2.add(dVarT);
                    applistViewModel.f6655h0.m(ApplistViewModel.L(ApplistViewModel.w(applistViewModel, arrayList2, false, null, 3)));
                    applistViewModel.f6655h0.e();
                    observableArrayList.add(dVarT);
                } else {
                    ApplistViewModel.d0(applistViewModel, arrayList, oVar, true, false, false, 112);
                    observableArrayList.add(dVarT);
                    applistViewModel.n0();
                    ApplistViewModel.d0(applistViewModel, oVar, applistViewModel.C, false, false, false, 112);
                }
                this.f17646e = 1;
                if (applistViewModel.E0.emit(dVarT, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
