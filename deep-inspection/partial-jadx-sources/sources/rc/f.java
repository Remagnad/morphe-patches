package rc;

import android.content.SharedPreferences;
import com.honeyspace.common.utils.BnrUtils;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21618e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f21619h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ h f21620i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(h hVar, Continuation continuation) {
        super(2, continuation);
        this.f21620i = hVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f fVar = new f(this.f21620i, continuation);
        fVar.f21619h = obj;
        return fVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f21618e;
        int i10 = 1;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.f21619h;
            SharedPreferences sharedPreferences = this.f21620i.f21629e.getSharedPreferences(BnrUtils.RECENTS_SHARED_PREF_KEY, 0);
            q8.h hVar = new q8.h(sharedPreferences, producerScope, i10);
            sharedPreferences.registerOnSharedPreferenceChangeListener(hVar);
            i1.a aVar = new i1.a(21, sharedPreferences, hVar);
            this.f21618e = 1;
            if (ProduceKt.awaitClose(producerScope, aVar, this) == coroutine_suspended) {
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
