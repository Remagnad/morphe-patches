package fa;

import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.DisplayType;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public q f10898e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ItemData f10899h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f10900i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public DisplayType f10901j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Map f10902k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Iterator f10903l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ItemData f10904m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f10905n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f10906o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f10907p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public /* synthetic */ Object f10908q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ q f10909r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f10910s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(q qVar, Continuation continuation) {
        super(continuation);
        this.f10909r = qVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f10908q = obj;
        this.f10910s |= Integer.MIN_VALUE;
        return this.f10909r.q(null, null, 0, null, false, this);
    }
}
