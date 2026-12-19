package pf;

import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class n0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20192e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20193h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f20194i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f20195j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ List f20196k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(WorkspaceViewModel workspaceViewModel, int i6, int i10, List list, Continuation continuation) {
        super(2, continuation);
        this.f20193h = workspaceViewModel;
        this.f20194i = i6;
        this.f20195j = i10;
        this.f20196k = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n0(this.f20193h, this.f20194i, this.f20195j, this.f20196k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        int i6;
        int i10;
        Object next;
        lf.i0 i0VarH0;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = this.f20192e;
        if (i11 == 0) {
            uh.a.l0(obj);
            WorkspaceViewModel workspaceViewModel = this.f20193h;
            lf.i0 i0VarW = WorkspaceViewModel.w(this.f20193h, uh.a.O(workspaceViewModel.f7615s.createFolderItem(-1, (916 & 2) != 0 ? -1 : 0, (916 & 4) != 0 ? null : null, (916 & 8) != 0 ? "" : null, (916 & 16) == 0 ? null : null, (916 & 32) != 0 ? 0 : 0, (916 & 64) != 0 ? new LinkedHashMap() : null, (916 & 128) != 0 ? UserHandleWrapper.INSTANCE.getMyUserId() : 0, (916 & 256) != 0 ? IconItemDataCreator.AnonymousClass1.INSTANCE : null, (916 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? IconItemDataCreator.C02722.INSTANCE : new h0(workspaceViewModel, 2))), this.f20194i, false, false, null, null, 124);
            Iterator<T> it = workspaceViewModel.f7578e0.iterator();
            do {
                boolean zHasNext = it.hasNext();
                i6 = 0;
                i10 = this.f20195j;
                if (!zHasNext) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((lf.i0) next).getItem().getId() == i10));
            if (((lf.i0) next) != null && (i0VarH0 = workspaceViewModel.h0(i10)) != null) {
                workspaceViewModel.T1.l(i0VarH0, null);
            }
            if (i0VarW != null) {
                Iterator it2 = this.f20196k.iterator();
                while (it2.hasNext()) {
                    ((jf.q) workspaceViewModel.f7588j).C(((BaseItem) it2.next()).getId(), i0VarW.getId(), i6, ContainerType.FOLDER);
                    i6++;
                }
                this.f20192e = 1;
                if (workspaceViewModel.F1.emit(i0VarW, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
