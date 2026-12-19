package dc;

import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.DisplayType;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public m f8692e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ItemData f8693h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f8694i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public DisplayType f8695j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Map f8696k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Iterator f8697l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ItemData f8698m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f8699n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f8700o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f8701p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public /* synthetic */ Object f8702q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ m f8703r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f8704s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(m mVar, Continuation continuation) {
        super(continuation);
        this.f8703r = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8702q = obj;
        this.f8704s |= Integer.MIN_VALUE;
        return this.f8703r.l(null, null, 0, false, false, null, this);
    }
}
