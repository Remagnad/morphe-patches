package com.honeyspace.gesture.utils;

import android.content.Context;
import android.media.AudioAttributes;
import android.os.VibrationEffect;
import android.view.HapticFeedbackConstants;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.samsung.android.feature.SemFloatingFeature;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class Vibrator {
    private static final AudioAttributes VIBRATION_ATTRS;
    private static final int VIBRATION_COMMON_V;
    private static final int VIBRATION_COMMON_W;
    private static final int VIBRATION_DC_MOTOR;
    private final Context context;
    private final GlobalSettingsDataSource globalSettingsDataSource;
    private final boolean hasVibrator;
    private final CoroutineScope scope;
    private final boolean supportDCMotorHaptic;
    private final android.os.Vibrator vibrator;
    public static final Companion Companion = new Companion(null);
    private static final boolean SUPPORT_DC_MOTOR_HAPTIC = SemFloatingFeature.getInstance().getBoolean("SEC_FLOATING_FEATURE_AUDIO_SUPPORT_DC_MOTOR_HAPTIC_FEEDBACK");
    private static final String SYSTEM_NAVIGATION_GESTURE_VIBRATE = "navigation_gestures_vibrate";
    private static final SettingsKey<Integer> KEY_HAPTIC_FEEDBACK_ENABLED = new SettingsKey<>(SettingsKey.Type.SYSTEM, SYSTEM_NAVIGATION_GESTURE_VIBRATE, SettingsKey.Data.INT, 0);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final boolean getSUPPORT_DC_MOTOR_HAPTIC() {
            return Vibrator.SUPPORT_DC_MOTOR_HAPTIC;
        }

        public final AudioAttributes getVIBRATION_ATTRS() {
            return Vibrator.VIBRATION_ATTRS;
        }

        public final int getVIBRATION_COMMON_V() {
            return Vibrator.VIBRATION_COMMON_V;
        }

        public final int getVIBRATION_COMMON_W() {
            return Vibrator.VIBRATION_COMMON_W;
        }

        public final int getVIBRATION_DC_MOTOR() {
            return Vibrator.VIBRATION_DC_MOTOR;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.utils.Vibrator$vibrate$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.utils.Vibrator$vibrate$1", f = "Vibrator.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ int $type;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(int i6, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$type = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return Vibrator.this.new AnonymousClass1(this.$type, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            Vibrator.this.vibrator.vibrate(VibrationEffect.semCreateWaveform(Vibrator.this.supportDCMotorHaptic ? Vibrator.Companion.getVIBRATION_DC_MOTOR() : this.$type, -1, VibrationEffect.SemMagnitudeType.TYPE_TOUCH), Vibrator.Companion.getVIBRATION_ATTRS());
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    static {
        AudioAttributes audioAttributesBuild = new AudioAttributes.Builder().setUsage(13).setContentType(4).build();
        k.l(audioAttributesBuild, "Builder()\n            .s…ION)\n            .build()");
        VIBRATION_ATTRS = audioAttributesBuild;
        VIBRATION_COMMON_V = HapticFeedbackConstants.semGetVibrationIndex(22);
        VIBRATION_COMMON_W = HapticFeedbackConstants.semGetVibrationIndex(23);
        VIBRATION_DC_MOTOR = HapticFeedbackConstants.semGetVibrationIndex(100);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0039  */
    @Inject
    public Vibrator(@ApplicationContext Context context, CoroutineScope coroutineScope, GlobalSettingsDataSource globalSettingsDataSource) {
        boolean z2;
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.context = context;
        this.scope = coroutineScope;
        this.globalSettingsDataSource = globalSettingsDataSource;
        Object systemService = context.getSystemService((Class<Object>) android.os.Vibrator.class);
        k.l(systemService, "context.getSystemService(Vibrator::class.java)");
        android.os.Vibrator vibrator = (android.os.Vibrator) systemService;
        this.vibrator = vibrator;
        this.hasVibrator = vibrator.hasVibrator();
        if (SUPPORT_DC_MOTOR_HAPTIC) {
            z2 = vibrator.semGetSupportedVibrationType() == 1;
        }
        this.supportDCMotorHaptic = z2;
    }

    private final boolean getHapticFeedbackEnabled() {
        Integer num = (Integer) this.globalSettingsDataSource.get(KEY_HAPTIC_FEEDBACK_ENABLED).getValue();
        return num == null || num.intValue() != 0;
    }

    public final Context getContext() {
        return this.context;
    }

    public final CoroutineScope getScope() {
        return this.scope;
    }

    public final void vibrate(int i6) {
        if (getHapticFeedbackEnabled() && this.hasVibrator) {
            BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new AnonymousClass1(i6, null), 3, null);
        }
    }
}
