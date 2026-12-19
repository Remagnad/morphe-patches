package dj;

import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.common.util.GroupTask;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public GroupTask f8990e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f8991h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ComponentKey f8992i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f8993j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ y f8994k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f8995l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(y yVar, Continuation continuation) {
        super(continuation);
        this.f8994k = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8993j = obj;
        this.f8995l |= Integer.MIN_VALUE;
        return this.f8994k.g(null, null, null, null, null, false, this);
    }
}
