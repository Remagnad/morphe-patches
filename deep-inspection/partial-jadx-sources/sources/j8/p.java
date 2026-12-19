package j8;

import com.honeyspace.sdk.source.PreferenceDataSource;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public t f15052e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public kotlin.jvm.internal.z f15053h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f15054i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f15055j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ List f15056k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ t f15057l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f15058m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(List list, t tVar, kotlin.jvm.internal.z zVar, Continuation continuation) {
        super(2, continuation);
        this.f15056k = list;
        this.f15057l = tVar;
        this.f15058m = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p(this.f15056k, this.f15057l, this.f15058m, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Iterator it;
        t tVar;
        kotlin.jvm.internal.z zVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15055j;
        if (i6 == 0) {
            uh.a.l0(obj);
            it = this.f15056k.iterator();
            tVar = this.f15057l;
            zVar = this.f15058m;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = this.f15054i;
            zVar = this.f15053h;
            tVar = this.f15052e;
            uh.a.l0(obj);
        }
        while (it.hasNext()) {
            PreferenceDataSource preferenceDataSource = (PreferenceDataSource) tVar.f15094m.get(((Number) it.next()).intValue());
            Object obj2 = zVar.f16619e;
            this.f15052e = tVar;
            this.f15053h = zVar;
            this.f15054i = it;
            this.f15055j = 1;
            if (preferenceDataSource.save(PreferenceDataSource.Constants.KEY_FOLDER_GRID, obj2, tVar.f15089h, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}
