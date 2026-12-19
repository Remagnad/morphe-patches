package ma;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17659e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17660h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f17661i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f17662j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(ApplistViewModel applistViewModel, List list, int i6, Continuation continuation) {
        super(2, continuation);
        this.f17660h = applistViewModel;
        this.f17661i = list;
        this.f17662j = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q(this.f17660h, this.f17661i, this.f17662j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:41:0x00ad A[LOOP:1: B:39:0x00a7->B:41:0x00ad, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:45:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:47:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:48:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:54:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:57:0x0101  */
    /* JADX WARN: Code duplicated, block: B:60:0x012a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:70:0x00f1 A[SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        int size;
        ha.d dVarT;
        Iterator<T> it;
        Object next;
        ha.e eVar;
        boolean z2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17659e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ApplistViewModel applistViewModel = this.f17660h;
            int newHoneyId = applistViewModel.f6665l.getNewHoneyId();
            int iH = applistViewModel.B() ? 0 : applistViewModel.H(0);
            ObservableArrayList observableArrayList = applistViewModel.C;
            if (iH == -1) {
                Iterator<T> it2 = observableArrayList.iterator();
                if (!it2.hasNext()) {
                    throw new NoSuchElementException();
                }
                int iD = ((ha.e) it2.next()).d();
                while (it2.hasNext()) {
                    int iD2 = ((ha.e) it2.next()).d();
                    if (iD < iD2) {
                        iD = iD2;
                    }
                }
                iH = iD + 1;
            } else {
                if (!applistViewModel.B()) {
                    ArrayList arrayList = new ArrayList();
                    for (Object obj2 : observableArrayList) {
                        if (((ha.e) obj2).d() == iH) {
                            arrayList.add(obj2);
                        }
                    }
                    size = arrayList.size();
                }
                List<BaseItem> list = this.f17661i;
                dVarT = applistViewModel.T(iH, size, newHoneyId, (BaseItem) list.get(0));
                for (BaseItem baseItem : list) {
                    gi.k.k(baseItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                    ((fa.q) applistViewModel.f6654h).u(new ha.c((AppItem) baseItem, dVarT.f12937h, dVarT.f12938i), newHoneyId, ContainerType.FOLDER);
                }
                it = observableArrayList.iterator();
                do {
                    if (it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    if (((ha.e) next).c().getId() == this.f17662j) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                } while (!z2);
                eVar = (ha.e) next;
                if (eVar != null) {
                    applistViewModel.f6655h0.o(eVar, null);
                }
                if (applistViewModel.B()) {
                    ApplistViewModel.i(applistViewModel);
                    ArrayList arrayList2 = new ArrayList();
                    arrayList2.addAll(observableArrayList);
                    arrayList2.add(dVarT);
                    applistViewModel.f6655h0.m(ApplistViewModel.L(ApplistViewModel.w(applistViewModel, arrayList2, false, null, 3)));
                }
                observableArrayList.add(dVarT);
                this.f17659e = 1;
                if (applistViewModel.E0.emit(dVarT, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            size = 0;
            List<BaseItem> list2 = this.f17661i;
            dVarT = applistViewModel.T(iH, size, newHoneyId, (BaseItem) list2.get(0));
            while (r5.hasNext()) {
                gi.k.k(baseItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                ((fa.q) applistViewModel.f6654h).u(new ha.c((AppItem) baseItem, dVarT.f12937h, dVarT.f12938i), newHoneyId, ContainerType.FOLDER);
            }
            it = observableArrayList.iterator();
            do {
                if (it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                if (((ha.e) next).c().getId() == this.f17662j) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            } while (!z2);
            eVar = (ha.e) next;
            if (eVar != null) {
                applistViewModel.f6655h0.o(eVar, null);
            }
            if (applistViewModel.B()) {
                ApplistViewModel.i(applistViewModel);
                ArrayList arrayList3 = new ArrayList();
                arrayList3.addAll(observableArrayList);
                arrayList3.add(dVarT);
                applistViewModel.f6655h0.m(ApplistViewModel.L(ApplistViewModel.w(applistViewModel, arrayList3, false, null, 3)));
            }
            observableArrayList.add(dVarT);
            this.f17659e = 1;
            if (applistViewModel.E0.emit(dVarT, this) == coroutine_suspended) {
                return coroutine_suspended;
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
