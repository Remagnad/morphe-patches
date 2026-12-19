package xd;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.honeypots.taskbar.presentation.TaskbarView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25427e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f25428h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ int f25429i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ r0 f25430j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25430j = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a0 a0Var = new a0(this.f25430j, continuation);
        a0Var.f25429i = ((Number) obj).intValue();
        return a0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a0) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:24:0x005a  */
    /* JADX WARN: Code duplicated, block: B:25:0x005c  */
    /* JADX WARN: Code duplicated, block: B:32:0x007f  */
    /* JADX WARN: Code duplicated, block: B:35:0x0084  */
    /* JADX WARN: Code duplicated, block: B:37:0x0091  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v12 */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v8 */
    /* JADX WARN: Type inference failed for: r1v9 */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        int i6;
        ?? BooleanValue;
        int i10;
        int i11;
        boolean z2;
        boolean z3;
        TaskbarView taskbarView;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = this.f25428h;
        r0 r0Var = this.f25430j;
        if (i12 == 0) {
            uh.a.l0(obj);
            i6 = this.f25429i == 1 ? 1 : 0;
            MutableStateFlow state = HoneySharedDataKt.getState(r0Var.f25562h, "IsTaskbarStashed");
            BooleanValue = state != null ? ((Boolean) state.getValue()).booleanValue() : 0;
            if (BooleanValue != 0 && i6 == 0) {
                r0Var.m();
                this.f25429i = i6;
                this.f25427e = BooleanValue == true ? 1 : 0;
                this.f25428h = 1;
                if (DelayKt.delay(500L, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                i10 = i6;
                i11 = BooleanValue == true ? 1 : 0;
            }
            if (i6 != 0) {
                z2 = true;
            } else {
                z2 = false;
            }
            r0Var.t(z2);
            r0.s(r0Var, 0, false, 63);
            r0Var.r();
            z3 = (i6 != 0 || ((Boolean) r0Var.l().Z.getValue()).booleanValue() || BooleanValue == 0) ? false : true;
            taskbarView = r0Var.C;
            if (taskbarView != null) {
                r0Var.f25569o.a(taskbarView, z3, new z(0));
                return mm.n.f17980a;
            }
            gi.k.Z("taskbarContainer");
            throw null;
        }
        if (i12 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        i11 = this.f25427e;
        i10 = this.f25429i;
        uh.a.l0(obj);
        i6 = i10;
        BooleanValue = i11;
        if (i6 != 0) {
            z2 = true;
        } else {
            z2 = false;
        }
        r0Var.t(z2);
        r0.s(r0Var, 0, false, 63);
        r0Var.r();
        if (i6 != 0) {
        }
        taskbarView = r0Var.C;
        if (taskbarView != null) {
            r0Var.f25569o.a(taskbarView, z3, new z(0));
            return mm.n.f17980a;
        }
        gi.k.Z("taskbarContainer");
        throw null;
    }
}
