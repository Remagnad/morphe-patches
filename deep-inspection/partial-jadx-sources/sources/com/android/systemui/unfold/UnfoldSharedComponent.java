package com.android.systemui.unfold;

import android.content.ContentResolver;
import android.content.Context;
import android.hardware.SensorManager;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import com.android.systemui.shared.launcher.ViewCompat;
import com.android.systemui.unfold.config.UnfoldTransitionConfig;
import com.android.systemui.unfold.dagger.UnfoldMain;
import com.android.systemui.unfold.dagger.UnfoldSingleThreadBg;
import com.android.systemui.unfold.updates.FoldProvider;
import com.android.systemui.unfold.updates.RotationChangeProvider;
import com.android.systemui.unfold.updates.hinge.HingeAngleProvider;
import com.android.systemui.unfold.updates.screen.ScreenStatusProvider;
import com.android.systemui.unfold.util.CurrentActivityTypeProvider;
import com.android.systemui.unfold.util.UnfoldTransitionATracePrefix;
import dagger.BindsInstance;
import dagger.Component;
import gi.k;
import java.util.Optional;
import java.util.concurrent.Executor;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes.dex */
@Component(modules = {UnfoldSharedModule.class})
@Singleton
public interface UnfoldSharedComponent {

    @Component.Factory
    public interface Factory {

        public static final class DefaultImpls {
            public static /* synthetic */ UnfoldSharedComponent create$default(Factory factory, Context context, UnfoldTransitionConfig unfoldTransitionConfig, ScreenStatusProvider screenStatusProvider, FoldProvider foldProvider, CurrentActivityTypeProvider currentActivityTypeProvider, SensorManager sensorManager, Handler handler, Executor executor, Executor executor2, String str, DisplayManager displayManager, ContentResolver contentResolver, int i6, Object obj) {
                ContentResolver contentResolver2;
                if (obj != null) {
                    throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: create");
                }
                if ((i6 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0) {
                    ContentResolver contentResolver3 = context.getContentResolver();
                    k.l(contentResolver3, "context.contentResolver");
                    contentResolver2 = contentResolver3;
                } else {
                    contentResolver2 = contentResolver;
                }
                return factory.create(context, unfoldTransitionConfig, screenStatusProvider, foldProvider, currentActivityTypeProvider, sensorManager, handler, executor, executor2, str, displayManager, contentResolver2);
            }
        }

        UnfoldSharedComponent create(@BindsInstance Context context, @BindsInstance UnfoldTransitionConfig unfoldTransitionConfig, @BindsInstance ScreenStatusProvider screenStatusProvider, @BindsInstance FoldProvider foldProvider, @BindsInstance CurrentActivityTypeProvider currentActivityTypeProvider, @BindsInstance SensorManager sensorManager, @BindsInstance @UnfoldMain Handler handler, @BindsInstance @UnfoldMain Executor executor, @BindsInstance @UnfoldSingleThreadBg Executor executor2, @BindsInstance @UnfoldTransitionATracePrefix String str, @BindsInstance DisplayManager displayManager, @BindsInstance ContentResolver contentResolver);
    }

    HingeAngleProvider getHingeAngleProvider();

    RotationChangeProvider getRotationChangeProvider();

    Optional<UnfoldTransitionProgressProvider> getUnfoldTransitionProvider();
}
