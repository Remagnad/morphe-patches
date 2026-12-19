package com.android.systemui.unfold;

import android.content.Context;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import com.android.systemui.unfold.config.UnfoldTransitionConfig;
import com.android.systemui.unfold.dagger.UnfoldMain;
import com.android.systemui.unfold.dagger.UnfoldSingleThreadBg;
import com.android.systemui.unfold.progress.RemoteUnfoldTransitionReceiver;
import com.android.systemui.unfold.updates.RotationChangeProvider;
import com.android.systemui.unfold.util.UnfoldTransitionATracePrefix;
import dagger.BindsInstance;
import dagger.Component;
import java.util.Optional;
import java.util.concurrent.Executor;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes.dex */
@Component(modules = {UnfoldRemoteModule.class})
@Singleton
public interface RemoteUnfoldSharedComponent {

    @Component.Factory
    public interface Factory {
        RemoteUnfoldSharedComponent create(@BindsInstance Context context, @BindsInstance UnfoldTransitionConfig unfoldTransitionConfig, @BindsInstance @UnfoldMain Executor executor, @BindsInstance @UnfoldMain Handler handler, @BindsInstance @UnfoldSingleThreadBg Executor executor2, @BindsInstance DisplayManager displayManager, @BindsInstance @UnfoldTransitionATracePrefix String str);
    }

    Optional<RemoteUnfoldTransitionReceiver> getRemoteTransitionProgress();

    RotationChangeProvider getRotationChangeProvider();
}
