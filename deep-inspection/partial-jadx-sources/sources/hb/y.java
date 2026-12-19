package hb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.model.FolderStyle;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class y extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13180e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f13181h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i0 f13182i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f13183j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(i0 i0Var, Continuation continuation, boolean z2, boolean z3) {
        super(2, continuation);
        this.f13181h = z2;
        this.f13182i = i0Var;
        this.f13183j = z3;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new y(this.f13182i, continuation, this.f13181h, this.f13183j);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((y) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00b9  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        boolean zBooleanValue;
        boolean z3;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13180e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f13180e = 1;
            if (DelayKt.delay(100L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        i0 i0Var = this.f13182i;
        boolean zBooleanValue2 = ((Boolean) i0Var.f13090s0.mo181invoke()).booleanValue();
        mm.n nVar = mm.n.f17980a;
        if (this.f13181h != zBooleanValue2) {
            LogTagBuildersKt.info(i0Var, "nightMode is changed while refresh " + i0Var.d0());
            return nVar;
        }
        LogTagBuildersKt.info(i0Var, "refresh icon and label launched " + i0Var.d0());
        if (i0Var.P == 5 && (i0Var.f13087r & 8) == 0 && ((Number) i0Var.f13091t.mo181invoke()).intValue() != 33554431) {
            FolderStyle folderStyleS = i0Var.S();
            int iIntValue = ((Number) i0Var.f13091t.mo181invoke()).intValue();
            if (iIntValue <= 0) {
                iIntValue = 0;
            }
            int color = folderStyleS.getColor(iIntValue);
            if (i0Var.f13085q != color) {
                LogTagBuildersKt.info(i0Var, "refreshOnColorChanged " + i0Var.d0());
                i0Var.s1(color, false, (12 & 4) != 0, false);
                z2 = true;
            } else {
                z2 = false;
            }
        } else {
            z2 = false;
        }
        if (!z2 && (i0Var.f13087r & 8) == 0 && ((Number) i0Var.f13091t.mo181invoke()).intValue() != 33554431 && (z3 = this.f13183j) != (zBooleanValue = ((Boolean) i0Var.f13090s0.mo181invoke()).booleanValue()) && i0Var.s1(((Number) i0Var.f13091t.mo181invoke()).intValue(), false, (12 & 4) != 0, false)) {
            LogTagBuildersKt.info(i0Var, "checkNightModeChanged " + z3 + " " + zBooleanValue + " " + i0Var.d0());
        }
        i0.v1(i0Var, 0L, true, 1);
        return nVar;
    }
}
