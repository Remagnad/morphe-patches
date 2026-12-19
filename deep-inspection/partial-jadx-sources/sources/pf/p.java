package pf;

import com.honeyspace.sdk.source.entity.AddFolderItemEventData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WorkspaceViewModel f20211e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AddFolderItemEventData f20212h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public kotlin.jvm.internal.v f20213i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f20214j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public lf.i0 f20215k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Iterator f20216l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public AppItem f20217m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public /* synthetic */ Object f20218n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20219o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f20220p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(continuation);
        this.f20219o = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f20218n = obj;
        this.f20220p |= Integer.MIN_VALUE;
        return this.f20219o.r(null, this);
    }
}
