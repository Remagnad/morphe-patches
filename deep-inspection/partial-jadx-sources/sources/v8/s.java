package v8;

import android.content.pm.LauncherActivityInfo;
import android.os.UserHandle;
import java.util.Iterator;
import java.util.Set;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class s extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i0 f24344e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f24345h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Set f24346i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f24347j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public UserHandle f24348k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Iterator f24349l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public LauncherActivityInfo f24350m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public /* synthetic */ Object f24351n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ i0 f24352o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f24353p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(i0 i0Var, Continuation continuation) {
        super(continuation);
        this.f24352o = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f24351n = obj;
        this.f24353p |= Integer.MIN_VALUE;
        return i0.b(this.f24352o, this);
    }
}
