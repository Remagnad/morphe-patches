package be;

import android.content.ContentValues;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.data.db.InternalTaskLockProvider;
import com.honeyspace.ui.honeypots.tasklist.data.db.TaskLockDB;
import f3.d0;
import fe.f;
import fe.g;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3799e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ContentValues f3800h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ InternalTaskLockProvider f3801i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(ContentValues contentValues, InternalTaskLockProvider internalTaskLockProvider, Continuation continuation) {
        super(2, continuation);
        this.f3800h = contentValues;
        this.f3801i = internalTaskLockProvider;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c(this.f3800h, this.f3801i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        g gVarR;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f3799e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ContentValues contentValues = this.f3800h;
            Object obj2 = contentValues != null ? contentValues.get("lock_id") : null;
            String str = obj2 instanceof String ? (String) obj2 : null;
            if (str != null && uh.a.D(str) != null) {
                String strR = android.support.v4.media.e.r("insert lockId = ", str, " by provider");
                InternalTaskLockProvider internalTaskLockProvider = this.f3801i;
                LogTagBuildersKt.info(internalTaskLockProvider, strR);
                TaskLockDB taskLockDB = internalTaskLockProvider.f7271h;
                if (taskLockDB != null && (gVarR = taskLockDB.r()) != null) {
                    ee.c cVar = new ee.c(str, "");
                    this.f3799e = 1;
                    if (k.w((d0) gVarR.f11185h, new f(gVarR, cVar, 0), this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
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
