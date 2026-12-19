package eb;

import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderCellLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class p1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9515e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f9516h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ OpenFolderCellLayout f9517i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f9518j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p1(OpenFolderCellLayout openFolderCellLayout, int i6, Continuation continuation) {
        super(2, continuation);
        this.f9517i = openFolderCellLayout;
        this.f9518j = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p1 p1Var = new p1(this.f9517i, this.f9518j, continuation);
        p1Var.f9516h = obj;
        return p1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        hb.i0 i0Var;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f9515e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f9516h;
            this.f9516h = coroutineScope2;
            this.f9515e = 1;
            if (DelayKt.delay(200L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            coroutineScope = (CoroutineScope) this.f9516h;
            uh.a.l0(obj);
        }
        if (CoroutineScopeKt.isActive(coroutineScope)) {
            OpenFolderCellLayout openFolderCellLayout = this.f9517i;
            openFolderCellLayout.f6787h = null;
            bb.i iVar = openFolderCellLayout.f6790k;
            if (iVar != null && (i0Var = iVar.f3693h) != null) {
                i0Var.l1(this.f9518j, true);
            }
        }
        return mm.n.f17980a;
    }
}
