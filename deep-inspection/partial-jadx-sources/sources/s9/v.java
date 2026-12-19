package s9;

import android.content.Context;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class v extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f22296e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public kotlin.jvm.internal.z f22297h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public u9.c f22298i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public i0 f22299j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Context f22300k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public u9.c f22301l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public u9.c f22302m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f22303n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public /* synthetic */ int f22304o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public /* synthetic */ c9.i0 f22305p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ i0 f22306q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ c9.w0 f22307r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ Context f22308s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(Context context, c9.w0 w0Var, i0 i0Var, Continuation continuation) {
        super(3, continuation);
        this.f22306q = i0Var;
        this.f22307r = w0Var;
        this.f22308s = context;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        int iIntValue = ((Number) obj).intValue();
        i0 i0Var = this.f22306q;
        c9.w0 w0Var = this.f22307r;
        v vVar = new v(this.f22308s, w0Var, i0Var, (Continuation) obj3);
        vVar.f22304o = iIntValue;
        vVar.f22305p = (c9.i0) obj2;
        return vVar.invokeSuspend(mm.n.f17980a);
    }

    /*  JADX ERROR: Type inference failed
        jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached with updateSeq = 16021. Try increasing type updates limit count.
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:79)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r39) {
        /*
            Method dump skipped, instruction units count: 1602
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: s9.v.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
