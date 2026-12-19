package jf;

import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.DisplayType;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public q f15581e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ItemData f15582h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f15583i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ItemGroupData f15584j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public DisplayType f15585k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Object f15586l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Iterator f15587m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ItemData f15588n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f15589o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f15590p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f15591q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public /* synthetic */ Object f15592r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ q f15593s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f15594t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(q qVar, Continuation continuation) {
        super(continuation);
        this.f15593s = qVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15592r = obj;
        this.f15594t |= Integer.MIN_VALUE;
        return q.f(this.f15593s, null, null, null, false, false, null, this);
    }
}
