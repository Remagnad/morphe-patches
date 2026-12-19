package md;

import android.os.UserHandle;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public v f17839e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f17840h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public UserHandle f17841i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f17842j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public od.a f17843k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public String f17844l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f17845m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public /* synthetic */ Object f17846n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ v f17847o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f17848p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(v vVar, Continuation continuation) {
        super(continuation);
        this.f17847o = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17846n = obj;
        this.f17848p |= Integer.MIN_VALUE;
        return this.f17847o.c(null, 0, this);
    }
}
