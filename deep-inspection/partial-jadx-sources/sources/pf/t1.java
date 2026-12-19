package pf;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class t1 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20263e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t1(WorkspaceViewModel workspaceViewModel) {
        super(0);
        this.f20263e = workspaceViewModel;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        return Boolean.valueOf(gi.k.d(this.f20263e.N(), HomeScreen.Edit.INSTANCE));
    }
}
