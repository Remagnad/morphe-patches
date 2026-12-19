package g1;

import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Iterator f11467e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f11468h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f11469i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f11470j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ List f11471k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ List f11472l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(List list, List list2, Continuation continuation) {
        super(2, continuation);
        this.f11471k = list;
        this.f11472l = list2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g gVar = new g(this.f11471k, this.f11472l, continuation);
        gVar.f11470j = obj;
        return gVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create(obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Iterator it;
        List list;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11469i;
        if (i6 == 0) {
            uh.a.l0(obj);
            obj = this.f11470j;
            it = this.f11471k.iterator();
            list = this.f11472l;
        } else if (i6 == 1) {
            Object obj2 = this.f11468h;
            Iterator it2 = this.f11467e;
            List list2 = (List) this.f11470j;
            uh.a.l0(obj);
            if (((Boolean) obj).booleanValue()) {
                list2.add(new f(null));
                this.f11470j = list2;
                this.f11467e = it2;
                this.f11468h = null;
                this.f11469i = 2;
                throw null;
            }
            obj = obj2;
            it = it2;
            list = list2;
        } else {
            if (i6 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = this.f11467e;
            list = (List) this.f11470j;
            uh.a.l0(obj);
        }
        if (!it.hasNext()) {
            return obj;
        }
        android.support.v4.media.e.w(it.next());
        this.f11470j = list;
        this.f11467e = it;
        this.f11468h = obj;
        this.f11469i = 1;
        throw null;
    }
}
