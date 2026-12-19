package ma;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ApplistViewModel f17652e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f17653h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17654i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f17655j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(ApplistViewModel applistViewModel, int i6, Continuation continuation) {
        super(2, continuation);
        this.f17654i = applistViewModel;
        this.f17655j = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p(this.f17654i, this.f17655j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        ApplistViewModel applistViewModel;
        Object next2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17653h;
        ApplistViewModel applistViewModel2 = this.f17654i;
        if (i6 == 0) {
            uh.a.l0(obj);
            int i10 = this.f17655j;
            ha.e eVarD = applistViewModel2.D(i10);
            if (eVarD != null) {
                ArrayList<ha.e> arrayList = new ArrayList();
                Iterator it = applistViewModel2.f6666l0.iterator();
                while (true) {
                    Object obj2 = null;
                    if (!it.hasNext()) {
                        break;
                    }
                    BaseItem baseItem = (BaseItem) it.next();
                    for (Object obj3 : applistViewModel2.f6681q0) {
                        if (((ha.e) obj3).c().getId() == baseItem.getId()) {
                            obj2 = obj3;
                            break;
                        }
                    }
                    ha.e eVar = (ha.e) obj2;
                    if (eVar != null) {
                        arrayList.add(eVar);
                    }
                }
                int newHoneyId = applistViewModel2.f6665l.getNewHoneyId();
                ha.d dVarT = applistViewModel2.T(0, 0, newHoneyId, eVarD.c());
                boolean z2 = applistViewModel2.f6669m0;
                ObservableArrayList observableArrayList = applistViewModel2.C;
                Iterator it2 = ApplistViewModel.w(applistViewModel2, z2 ? nm.m.P0(arrayList, observableArrayList) : observableArrayList, false, null, 3).iterator();
                do {
                    if (!it2.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it2.next();
                } while (!(((ha.e) next).c().getId() == i10));
                ha.e eVar2 = (ha.e) next;
                if (eVar2 != null) {
                    dVarT.f12937h = eVar2.d();
                    dVarT.f12938i = eVar2.e();
                }
                LogTagBuildersKt.info(applistViewModel2, "createFolderByDrop target: " + eVarD);
                applistViewModel2.G0(dVarT, eVarD, arrayList, newHoneyId);
                observableArrayList.remove(eVarD);
                for (ha.e eVar3 : arrayList) {
                    Iterator<T> it3 = observableArrayList.iterator();
                    do {
                        if (!it3.hasNext()) {
                            next2 = null;
                            break;
                        }
                        next2 = it3.next();
                    } while (!(((ha.e) next2).c().getId() == eVar3.c().getId()));
                    ha.e eVar4 = (ha.e) next2;
                    if (eVar4 != null) {
                        observableArrayList.remove(eVar4);
                    }
                }
                ApplistViewModel.i(applistViewModel2);
                ApplistViewModel.d0(applistViewModel2, nm.m.P0(uh.a.O(eVarD), arrayList), nm.o.f18313e, true, false, false, 112);
                observableArrayList.add(dVarT);
                dVarT.f12937h = 0;
                dVarT.f12938i = 0;
                applistViewModel2.D0(true);
                this.f17652e = applistViewModel2;
                this.f17653h = 1;
                if (applistViewModel2.E0.emit(dVarT, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                applistViewModel = applistViewModel2;
            }
            applistViewModel2.f6687s0.clear();
            applistViewModel2.f6666l0.clear();
            return mm.n.f17980a;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        applistViewModel = this.f17652e;
        uh.a.l0(obj);
        applistViewModel.S();
        applistViewModel2.f6687s0.clear();
        applistViewModel2.f6666l0.clear();
        return mm.n.f17980a;
    }
}
