package pf;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class l0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20161e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f20162h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20163i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ List f20164j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(WorkspaceViewModel workspaceViewModel, List list, Continuation continuation) {
        super(2, continuation);
        this.f20163i = workspaceViewModel;
        this.f20164j = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l0 l0Var = new l0(this.f20163i, this.f20164j, continuation);
        l0Var.f20162h = obj;
        return l0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:24:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:27:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:32:0x00c4 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:34:0x00ae A[SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        mm.n nVar;
        ObservableArrayList observableArrayList;
        int i6;
        Iterator it;
        lf.i0 i0VarH0;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f20161e;
        mm.n nVar2 = mm.n.f17980a;
        List list = this.f20164j;
        WorkspaceViewModel workspaceViewModel = this.f20163i;
        if (i10 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.f20162h;
            lf.i0 i0VarH1 = workspaceViewModel.h0(((BaseItem) nm.m.N0(list)).getId());
            if (i0VarH1 != null) {
                mf.b bVar = workspaceViewModel.f7588j;
                int iQ = ((jf.q) bVar).q();
                lf.d0 d0VarI = WorkspaceViewModel.i(workspaceViewModel, iQ, i0VarH1.c(), i0VarH1.d(), i0VarH1.e());
                Iterator it2 = list.iterator();
                int i11 = 0;
                while (true) {
                    boolean zHasNext = it2.hasNext();
                    observableArrayList = workspaceViewModel.f7578e0;
                    if (!zHasNext) {
                        break;
                    }
                    BaseItem baseItem = (BaseItem) it2.next();
                    lf.i0 i0VarH2 = workspaceViewModel.h0(baseItem.getId());
                    if (i0VarH2 != null) {
                        i6 = i11 + 1;
                        ((jf.q) bVar).E(i0VarH2, iQ, i11, ContainerType.FOLDER);
                        Boxing.boxBoolean(observableArrayList.remove(i0VarH2));
                    } else {
                        int id2 = baseItem.getId();
                        i6 = i11 + 1;
                        ((jf.q) bVar).C(id2, iQ, i11, ContainerType.FOLDER);
                    }
                    i11 = i6;
                }
                observableArrayList.add(d0VarI);
                this.f20162h = coroutineScope;
                this.f20161e = 1;
                if (workspaceViewModel.F1.emit(d0VarI, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                nVar = null;
            }
            if (nVar == null) {
                it = list.iterator();
                while (it.hasNext()) {
                    i0VarH0 = workspaceViewModel.h0(((BaseItem) it.next()).getId());
                    if (i0VarH0 != null) {
                        workspaceViewModel.f7578e0.remove(i0VarH0);
                    }
                }
            }
            return nVar2;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        nVar = nVar2;
        if (nVar == null) {
            it = list.iterator();
            while (it.hasNext()) {
                i0VarH0 = workspaceViewModel.h0(((BaseItem) it.next()).getId());
                if (i0VarH0 != null) {
                    workspaceViewModel.f7578e0.remove(i0VarH0);
                }
            }
        }
        return nVar2;
    }
}
