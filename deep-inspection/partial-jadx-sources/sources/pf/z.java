package pf;

import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class z extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20343e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ um.f f20344h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ lf.i0 f20345i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20346j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int[] f20347k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.v f20348l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z(um.f fVar, lf.i0 i0Var, WorkspaceViewModel workspaceViewModel, int[] iArr, kotlin.jvm.internal.v vVar, Continuation continuation) {
        super(2, continuation);
        this.f20344h = fVar;
        this.f20345i = i0Var;
        this.f20346j = workspaceViewModel;
        this.f20347k = iArr;
        this.f20348l = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new z(this.f20344h, this.f20345i, this.f20346j, this.f20347k, this.f20348l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((z) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:16:0x004f  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20343e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f20343e = 1;
            if (DelayKt.delay(350L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        int[] iArr = this.f20347k;
        WorkspaceViewModel workspaceViewModel = this.f20346j;
        um.f fVar = this.f20344h;
        if (fVar != null) {
            lf.i0 i0Var = this.f20345i;
            if (i0Var instanceof WidgetItem) {
                workspaceViewModel.S1.invoke(Boxing.boxInt(workspaceViewModel.Z(iArr[0])), Boxing.boxBoolean(false), new i1.a(29, fVar, i0Var));
            } else {
                workspaceViewModel.S1.invoke(Boxing.boxInt(workspaceViewModel.Z(iArr[0])), Boxing.boxBoolean(this.f20348l.f16615e), null);
            }
        } else {
            workspaceViewModel.S1.invoke(Boxing.boxInt(workspaceViewModel.Z(iArr[0])), Boxing.boxBoolean(this.f20348l.f16615e), null);
        }
        return mm.n.f17980a;
    }
}
