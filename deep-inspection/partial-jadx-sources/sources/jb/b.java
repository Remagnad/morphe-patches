package jb;

import com.honeyspace.ui.common.util.GroupTask;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public d f15167e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f15168h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f15169i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f15170j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public GroupTask f15171k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f15172l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ d f15173m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f15174n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(d dVar, Continuation continuation) {
        super(continuation);
        this.f15173m = dVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15172l = obj;
        this.f15174n |= Integer.MIN_VALUE;
        return this.f15173m.e(this);
    }
}
