package dc;

import android.os.UserHandle;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.DataSanitizer;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f8705e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m f8706h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f8707i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(m mVar, int i6, Continuation continuation) {
        super(2, continuation);
        this.f8706h = mVar;
        this.f8707i = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l(this.f8706h, this.f8707i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f8705e;
        if (i6 == 0) {
            uh.a.l0(obj);
            DataSanitizer dataSanitizer = this.f8706h.f8722u;
            UserHandle userHandle = UserHandleWrapper.INSTANCE.getUserHandle(this.f8707i);
            this.f8705e = 1;
            if (dataSanitizer.updateDeepShortcutPinnedState(userHandle, this) == coroutine_suspended) {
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
