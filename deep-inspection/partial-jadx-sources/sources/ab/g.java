package ab;

import android.os.UserHandle;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.DataSanitizer;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f328e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i f329h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f330i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(int i6, i iVar, Continuation continuation) {
        super(2, continuation);
        this.f329h = iVar;
        this.f330i = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g(this.f330i, this.f329h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f328e;
        if (i6 == 0) {
            uh.a.l0(obj);
            DataSanitizer dataSanitizer = this.f329h.f345r;
            UserHandle userHandle = UserHandleWrapper.INSTANCE.getUserHandle(this.f330i);
            this.f328e = 1;
            if (dataSanitizer.updateDeepShortcutPinnedState(userHandle, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }
}
