package ma;

import com.honeyspace.sdk.source.entity.AddFolderItemEventData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class v0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ApplistViewModel f17699e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ha.d f17700h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public AddFolderItemEventData f17701i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f17702j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public AppItem f17703k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f17704l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17705m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f17706n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v0(ApplistViewModel applistViewModel, Continuation continuation) {
        super(continuation);
        this.f17705m = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17704l = obj;
        this.f17706n |= Integer.MIN_VALUE;
        return this.f17705m.h0(null, null, null, this);
    }
}
