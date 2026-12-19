package pf;

import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class j2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20132e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20133h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HiddenType f20134i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ List f20135j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j2(WorkspaceViewModel workspaceViewModel, HiddenType hiddenType, List list, Continuation continuation) {
        super(2, continuation);
        this.f20133h = workspaceViewModel;
        this.f20134i = hiddenType;
        this.f20135j = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j2(this.f20133h, this.f20134i, this.f20135j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        AppItem appItem;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20132e;
        WorkspaceViewModel workspaceViewModel = this.f20133h;
        if (i6 == 0) {
            uh.a.l0(obj);
            mf.b bVar = workspaceViewModel.f7588j;
            HiddenType hiddenType = this.f20134i;
            List<ComponentKey> list = this.f20135j;
            this.f20132e = 1;
            jf.q qVar = (jf.q) bVar;
            obj = qVar.G ? qVar.f15635x.handleUnHidden(hiddenType, list, qVar.L, new jf.p(qVar), new jc.q1(9, qVar), this) : nm.o.f18313e;
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj2 : (Iterable) obj) {
            lf.b0 b0Var = (lf.b0) obj2;
            Iterator<T> it = workspaceViewModel.f7585i.getPackageSource().getActivityList().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                appItem = b0Var.f16896m;
                gi.k.k(appItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            } while (!gi.k.d((ComponentKey) next, appItem.getComponent()));
            if (next != null) {
                arrayList.add(obj2);
            }
        }
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            workspaceViewModel.u((lf.b0) it2.next());
        }
        return mm.n.f17980a;
    }
}
