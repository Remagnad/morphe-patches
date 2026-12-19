package ma;

import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class t0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ApplistViewModel f17679e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ha.r f17680h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f17681i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ha.e f17682j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f17683k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17684l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f17685m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t0(ApplistViewModel applistViewModel, Continuation continuation) {
        super(continuation);
        this.f17684l = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17683k = obj;
        this.f17685m |= Integer.MIN_VALUE;
        return this.f17684l.e0(null, null, this);
    }
}
