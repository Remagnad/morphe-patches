package g1;

import java.io.File;
import java.io.FileOutputStream;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class j0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k0 f11489e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public File f11490h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public FileOutputStream f11491i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public FileOutputStream f11492j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f11493k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ k0 f11494l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f11495m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j0(k0 k0Var, Continuation continuation) {
        super(continuation);
        this.f11494l = k0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11493k = obj;
        this.f11495m |= Integer.MIN_VALUE;
        return this.f11494l.j(null, this);
    }
}
