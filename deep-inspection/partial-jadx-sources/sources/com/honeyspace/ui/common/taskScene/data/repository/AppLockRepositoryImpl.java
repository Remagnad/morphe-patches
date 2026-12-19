package com.honeyspace.ui.common.taskScene.data.repository;

import android.content.ComponentCallbacks;
import android.content.ComponentName;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import androidx.fragment.app.y;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.taskScene.domain.repository.AppLockRepository;
import com.samsung.android.app.SemAppLockManager;
import dagger.Binds;
import dagger.Module;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@Singleton
public final class AppLockRepositoryImpl implements AppLockRepository {
    private static final int APP_LOCK_TEXT_WEIGHT = 600;
    public static final Companion Companion = new Companion(null);
    private Bitmap appLockBitmap;
    private final CoroutineScope applicationScope;
    private final Context context;
    private boolean hasConfigurationChanged;
    private final SemAppLockManager lockManager;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskScene.data.repository.AppLockRepositoryImpl$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskScene.data.repository.AppLockRepositoryImpl$1", f = "AppLockRepositoryImpl.kt", i = {0}, l = {62}, m = "invokeSuspend", n = {"listener"}, s = {"L$0"})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        Object L$0;
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return AppLockRepositoryImpl.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            ComponentCallbacks componentCallbacks;
            Throwable th2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                final AppLockRepositoryImpl appLockRepositoryImpl = AppLockRepositoryImpl.this;
                ComponentCallbacks componentCallbacks2 = new ComponentCallbacks() { // from class: com.honeyspace.ui.common.taskScene.data.repository.AppLockRepositoryImpl$1$listener$1
                    @Override // android.content.ComponentCallbacks
                    public void onConfigurationChanged(Configuration configuration) {
                        k.m(configuration, "newConfig");
                        appLockRepositoryImpl.hasConfigurationChanged = true;
                    }

                    @Override // android.content.ComponentCallbacks
                    public void onLowMemory() {
                    }
                };
                try {
                    AppLockRepositoryImpl.this.context.registerComponentCallbacks(componentCallbacks2);
                    this.L$0 = componentCallbacks2;
                    this.label = 1;
                    if (DelayKt.awaitCancellation(this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    componentCallbacks = componentCallbacks2;
                } catch (Throwable th3) {
                    componentCallbacks = componentCallbacks2;
                    th2 = th3;
                    AppLockRepositoryImpl.this.context.unregisterComponentCallbacks(componentCallbacks);
                    throw th2;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                componentCallbacks = (AppLockRepositoryImpl$1$listener$1) this.L$0;
                try {
                    a.l0(obj);
                } catch (Throwable th4) {
                    th2 = th4;
                    AppLockRepositoryImpl.this.context.unregisterComponentCallbacks(componentCallbacks);
                    throw th2;
                }
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Module
    public interface AppLockRepositoryModule {
        @Singleton
        @Binds
        AppLockRepository bindAppLockRepository(AppLockRepositoryImpl appLockRepositoryImpl);
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    @Inject
    public AppLockRepositoryImpl(@ApplicationContext Context context, CoroutineScope coroutineScope) {
        k.m(context, "context");
        k.m(coroutineScope, "applicationScope");
        this.context = context;
        this.applicationScope = coroutineScope;
        this.lockManager = new SemAppLockManager(context);
        this.appLockBitmap = createAppLockBitmap();
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(null), 3, null);
    }

    private final Bitmap createAppLockBitmap() {
        Resources resources = this.context.getResources();
        int i6 = R.dimen.task_scene_app_lock_bound_size;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(resources.getDimensionPixelSize(i6), resources.getDimensionPixelSize(i6), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        drawAppLockIcon(canvas, resources);
        drawAppLockText(canvas, resources);
        k.l(bitmapCreateBitmap, "createBitmap(\n          …)\n            }\n        }");
        return bitmapCreateBitmap;
    }

    private final void drawAppLockIcon(Canvas canvas, Resources resources) {
        Drawable drawable = resources.getDrawable(R.drawable.recents_app_lock_icon, null);
        int width = (int) ((canvas.getWidth() - drawable.getIntrinsicWidth()) / 2.0f);
        int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.task_scene_app_lock_bound_padding);
        drawable.setBounds(width, dimensionPixelSize, drawable.getIntrinsicWidth() + width, drawable.getIntrinsicHeight() + dimensionPixelSize);
        drawable.draw(canvas);
    }

    private final void drawAppLockText(Canvas canvas, Resources resources) {
        Paint paint = new Paint(1);
        paint.setColor(resources.getColor(R.color.task_scene_app_lock_text_color, null));
        paint.setTextSize(resources.getDimension(R.dimen.task_scene_app_lock_text_size));
        paint.setTypeface(Typeface.create(paint.getTypeface(), 600, false));
        String string = resources.getString(R.string.task_scene_app_lock);
        Rect rect = new Rect();
        paint.getTextBounds(string, 0, string.length(), rect);
        canvas.drawText(string, (canvas.getWidth() - rect.width()) / 2.0f, canvas.getHeight() - rect.height(), paint);
    }

    @Override // com.honeyspace.ui.common.taskScene.domain.repository.AppLockRepository
    public Bitmap getAppLockBitmap() {
        if (this.hasConfigurationChanged) {
            this.hasConfigurationChanged = false;
            this.appLockBitmap = createAppLockBitmap();
        }
        return this.appLockBitmap;
    }

    @Override // com.honeyspace.ui.common.taskScene.domain.repository.AppLockRepository
    public boolean getAppLockEnabled() {
        return this.lockManager.isAppLockEnabled();
    }

    @Override // com.honeyspace.ui.common.taskScene.domain.repository.AppLockRepository
    public boolean isAppLocked(Task task) {
        k.m(task, "task");
        ComponentName component = task.key.getComponent();
        return this.lockManager.isPackageLocked(component != null ? component.getPackageName() : null);
    }

    @Override // com.honeyspace.ui.common.taskScene.domain.repository.AppLockRepository
    public void setAppLockBitmap(Bitmap bitmap) {
        k.m(bitmap, "<set-?>");
        this.appLockBitmap = bitmap;
    }
}
