package v8;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ i f24244e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ String f24245h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(i iVar, String str, Continuation continuation) {
        super(2, continuation);
        this.f24244e = iVar;
        this.f24245h = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b(this.f24244e, this.f24245h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b bVar = (b) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        bVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        i iVar = this.f24244e;
        LogTagBuildersKt.infoToFile$default(iVar, iVar.f24291j, iVar.f24289h, "clearAll - " + this.f24245h, null, 8, null);
        i iVar2 = this.f24244e;
        w8.c0 c0VarS = iVar2.f24288e.s();
        Object obj2 = c0VarS.f24809a;
        f3.d0 d0Var = (f3.d0) obj2;
        d0Var.b();
        k.d dVar = (k.d) c0VarS.f24821m;
        k3.j jVarC = dVar.c();
        d0Var.c();
        try {
            jVarC.l();
            ((f3.d0) obj2).p();
            d0Var.l();
            dVar.h(jVarC);
            w8.c0 c0VarS2 = iVar2.f24288e.s();
            Object obj3 = c0VarS2.f24809a;
            f3.d0 d0Var2 = (f3.d0) obj3;
            d0Var2.b();
            k.d dVar2 = (k.d) c0VarS2.f24822n;
            k3.j jVarC2 = dVar2.c();
            d0Var2.c();
            try {
                jVarC2.l();
                ((f3.d0) obj3).p();
                d0Var2.l();
                dVar2.h(jVarC2);
                w8.c0 c0VarS3 = iVar2.f24288e.s();
                Object obj4 = c0VarS3.f24809a;
                f3.d0 d0Var3 = (f3.d0) obj4;
                d0Var3.b();
                k.d dVar3 = (k.d) c0VarS3.f24823o;
                k3.j jVarC3 = dVar3.c();
                d0Var3.c();
                try {
                    jVarC3.l();
                    ((f3.d0) obj4).p();
                    return mm.n.f17980a;
                } finally {
                    d0Var3.l();
                    dVar3.h(jVarC3);
                }
            } catch (Throwable th2) {
                d0Var2.l();
                dVar2.h(jVarC2);
                throw th2;
            }
        } catch (Throwable th3) {
            d0Var.l();
            dVar.h(jVarC);
            throw th3;
        }
    }
}
