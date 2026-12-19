package ab;

import com.honeyspace.sdk.database.entity.ItemData;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i f318e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ItemData f319h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f320i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f321j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ i f322k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f323l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(i iVar, Continuation continuation) {
        super(continuation);
        this.f322k = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f321j = obj;
        this.f323l |= Integer.MIN_VALUE;
        return i.i(this.f322k, null, null, this);
    }
}
