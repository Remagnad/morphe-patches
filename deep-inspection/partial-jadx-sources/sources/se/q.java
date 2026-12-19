package se;

import android.content.Context;
import android.view.Display;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStylerEntryPoint;
import com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepositoryEntryPoint;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22524e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ViewDataBinding f22525h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ q(ViewDataBinding viewDataBinding, int i6) {
        super(0);
        this.f22524e = i6;
        this.f22525h = viewDataBinding;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f22524e;
        ViewDataBinding viewDataBinding = this.f22525h;
        switch (i6) {
            case 0:
                Context context = viewDataBinding.getRoot().getContext();
                gi.k.l(context, "viewDataBinding.root.context");
                HoneyGeneratedComponentManager<HoneySpaceComponent> honeySpaceComponent = ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
                Display display = viewDataBinding.getRoot().getContext().getDisplay();
                return ((HoneySpaceComponentEntryPoint) EntryPoints.get(honeySpaceComponent.generatedComponent(display != null ? display.getDisplayId() : 0), HoneySpaceComponentEntryPoint.class)).getHoneySharedData();
            case 1:
                Context context2 = viewDataBinding.getRoot().getContext();
                gi.k.l(context2, "viewDataBinding.root.context");
                return ((RecentStylerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context2), RecentStylerEntryPoint.class)).getRecentStyler();
            default:
                Context context3 = viewDataBinding.getRoot().getContext();
                gi.k.l(context3, "viewDataBinding.root.context");
                return ((TaskChangerRepositoryEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context3), TaskChangerRepositoryEntryPoint.class)).getTaskChangerRepository();
        }
    }
}
