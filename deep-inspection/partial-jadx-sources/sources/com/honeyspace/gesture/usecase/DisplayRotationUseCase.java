package com.honeyspace.gesture.usecase;

import android.content.Context;
import android.view.Display;
import android.view.View;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.common.utils.UserUnlockSource;
import com.honeyspace.gesture.entity.DisplayInfo;
import com.honeyspace.gesture.repository.display.DisplayRepository;
import com.honeyspace.sdk.HoneySystemController;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class DisplayRotationUseCase implements LogTag {
    private int _displayRotation;
    private final Context context;
    private final DisplayRepository displayRepository;
    private final String tag;
    private final UserUnlockSource userUnlockSource;

    /* JADX INFO: renamed from: com.honeyspace.gesture.usecase.DisplayRotationUseCase$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.usecase.DisplayRotationUseCase$1", f = "DisplayRotationUseCase.kt", i = {}, l = {50}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DisplayRotationUseCase.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Flow<DisplayInfo> info = DisplayRotationUseCase.this.displayRepository.getInfo();
                final DisplayRotationUseCase displayRotationUseCase = DisplayRotationUseCase.this;
                FlowCollector<? super DisplayInfo> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.usecase.DisplayRotationUseCase.1.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((DisplayInfo) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(DisplayInfo displayInfo, Continuation<? super n> continuation) {
                        displayRotationUseCase._displayRotation = displayInfo.getRotation();
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (info.collect(flowCollector, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public DisplayRotationUseCase(@ApplicationContext Context context, CoroutineScope coroutineScope, UserUnlockSource userUnlockSource, DisplayRepository displayRepository) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(userUnlockSource, "userUnlockSource");
        k.m(displayRepository, "displayRepository");
        this.context = context;
        this.userUnlockSource = userUnlockSource;
        this.displayRepository = displayRepository;
        this.tag = "DisplayRotationUseCase";
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(null), 3, null);
    }

    private final HoneySystemController getSystemController() {
        return HoneySpaceUtility.DefaultImpls.getHoneySystemController$default(((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.context), SingletonEntryPoint.class)).getHoneySpaceUtility(), 0, 1, null);
    }

    public final int getDisplayRotation() {
        return this._displayRotation;
    }

    public final int getHomeRotation() {
        View currentRootTarget;
        Context context;
        Display display;
        if (!this.userUnlockSource.getUserUnlocked().getValue().booleanValue() || (currentRootTarget = getSystemController().getCurrentRootTarget()) == null || (context = currentRootTarget.getContext()) == null || (display = context.getDisplay()) == null) {
            return 0;
        }
        return display.getRotation();
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean rotationSame() {
        return getHomeRotation() == getDisplayRotation();
    }
}
