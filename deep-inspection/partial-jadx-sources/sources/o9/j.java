package o9;

import android.content.ContentResolver;
import android.util.Log;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ContentResolver f18673e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i f18674h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k f18675i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(ContentResolver contentResolver, i iVar, k kVar, Continuation continuation) {
        super(2, continuation);
        this.f18673e = contentResolver;
        this.f18674h = iVar;
        this.f18675i = kVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j(this.f18673e, this.f18674h, this.f18675i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        j jVar = (j) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        jVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        k kVar = this.f18675i;
        i iVar = this.f18674h;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ContentResolver contentResolver = this.f18673e;
        long jA = en.d.a();
        try {
            contentResolver.call(iVar.f18662b, iVar.f18663c, iVar.f18664d, iVar.f18665e);
        } catch (Exception e3) {
            Boxing.boxInt(Log.e(kVar.f18679b, "fail to wakeup " + iVar.f18661a + " " + e3));
        }
        long jA2 = en.e.a(jA);
        Log.d(kVar.f18679b, iVar.f18661a + " takes " + en.a.c(jA2));
        return mm.n.f17980a;
    }
}
