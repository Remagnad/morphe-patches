package di;

import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f8889e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g f8890h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ArrayList f8891i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(g gVar, ArrayList arrayList, Continuation continuation) {
        super(2, continuation);
        this.f8890h = gVar;
        this.f8891i = arrayList;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f8890h, this.f8891i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objK;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f8889e;
        g gVar = this.f8890h;
        if (i6 == 0) {
            uh.a.l0(obj);
            w wVar = gVar.f8892a;
            this.f8889e = 1;
            objK = wVar.k(this);
            if (objK == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            objK = obj;
        }
        List<ui.i> list = (List) objK;
        for (ui.i iVar : list) {
            gVar.getClass();
            int i10 = iVar.f24123a;
            int i11 = iVar.f24125c;
            int i12 = iVar.f24126d;
            String str = iVar.f24127e;
            int i13 = iVar.f24128f;
            int i14 = iVar.f24124b;
            String str2 = iVar.f24132j;
            if (str2 == null) {
                str2 = "";
            }
            this.f8891i.add(new h(i10, null, i11, i12, str, i13, i14, str2, iVar.f24130h, iVar.f24131i, 66));
        }
        return list;
    }
}
