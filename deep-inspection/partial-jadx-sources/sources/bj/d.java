package bj;

import com.samsung.app.honeyspace.edge.appsedge.ui.folder.viewmodel.AppsEdgeFolderViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AppsEdgeFolderViewModel f3861e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f3862h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeFolderViewModel f3863i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f3864j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(AppsEdgeFolderViewModel appsEdgeFolderViewModel, Continuation continuation) {
        super(continuation);
        this.f3863i = appsEdgeFolderViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f3862h = obj;
        this.f3864j |= Integer.MIN_VALUE;
        return this.f3863i.y0(null, this);
    }
}
