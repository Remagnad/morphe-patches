package j9;

import com.honeyspace.search.datamodel.provider.ApplicationProvider;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class b extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ApplicationProvider f15144e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f15145h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f15146i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f15147j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ ApplicationProvider f15148k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f15149l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(ApplicationProvider applicationProvider, Continuation continuation) {
        super(continuation);
        this.f15148k = applicationProvider;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15147j = obj;
        this.f15149l |= Integer.MIN_VALUE;
        return ApplicationProvider.a(this.f15148k, null, 0L, false, null, this);
    }
}
