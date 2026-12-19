package aj;

import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import ti.u;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f488e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f489h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f490i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ List f491j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(n nVar, int i6, List list, Continuation continuation) {
        super(2, continuation);
        this.f489h = nVar;
        this.f490i = i6;
        this.f491j = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k(this.f489h, this.f490i, this.f491j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f488e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            w wVar = this.f489h.f503i;
            List<cb.n> list = this.f491j;
            ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
            for (cb.n nVar2 : list) {
                arrayList.add(new mm.f(Boxing.boxInt(nVar2.d().getId()), Boxing.boxInt(nVar2.e())));
            }
            this.f488e = 1;
            wVar.getClass();
            int size = arrayList.size();
            StringBuilder sb2 = new StringBuilder("updateFolderItems : folderId=");
            int i10 = this.f490i;
            sb2.append(i10);
            sb2.append(", size=");
            sb2.append(size);
            LogTagBuildersKt.info(wVar, sb2.toString());
            Object objW0 = tm.a.w0(wVar.f23224i, new u(arrayList, wVar, i10, null), this);
            if (objW0 != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                objW0 = nVar;
            }
            if (objW0 == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }
}
