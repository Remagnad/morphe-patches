package hb;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class w0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public FolderViewModel f13170e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AppItem f13171h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f13172i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ FolderViewModel f13173j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f13174k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w0(FolderViewModel folderViewModel, Continuation continuation) {
        super(continuation);
        this.f13173j = folderViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f13172i = obj;
        this.f13174k |= Integer.MIN_VALUE;
        return FolderViewModel.y1(this.f13173j, null, this);
    }
}
