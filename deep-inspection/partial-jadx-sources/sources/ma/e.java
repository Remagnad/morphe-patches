package ma;

import com.honeyspace.sdk.source.entity.AddFolderItemEventData;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ApplistViewModel f17583e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AddFolderItemEventData f17584h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ha.e f17585i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f17586j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f17587k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17588l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f17589m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(ApplistViewModel applistViewModel, Continuation continuation) {
        super(continuation);
        this.f17588l = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17587k = obj;
        this.f17589m |= Integer.MIN_VALUE;
        return this.f17588l.l(null, this);
    }
}
