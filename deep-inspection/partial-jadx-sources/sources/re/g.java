package re;

import android.content.Context;
import android.media.AudioAttributes;
import android.os.Vibrator;
import android.view.HapticFeedbackConstants;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.samsung.android.feature.SemFloatingFeature;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class g {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final boolean f21661g = SemFloatingFeature.getInstance().getBoolean("SEC_FLOATING_FEATURE_AUDIO_SUPPORT_DC_MOTOR_HAPTIC_FEEDBACK");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final SettingsKey f21662h = new SettingsKey(SettingsKey.Type.SYSTEM, "haptic_feedback_enabled", SettingsKey.Data.INT, 0);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final AudioAttributes f21663i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final int f21664j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final int f21665k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final int f21666l;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CoroutineScope f21667a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CoroutineDispatcher f21668b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final GlobalSettingsDataSource f21669c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Vibrator f21670d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f21671e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f21672f;

    static {
        AudioAttributes audioAttributesBuild = new AudioAttributes.Builder().setUsage(13).setContentType(4).build();
        k.l(audioAttributesBuild, "Builder()\n            .s…ION)\n            .build()");
        f21663i = audioAttributesBuild;
        f21664j = HapticFeedbackConstants.semGetVibrationIndex(100);
        f21665k = HapticFeedbackConstants.semGetVibrationIndex(41);
        f21666l = HapticFeedbackConstants.semGetVibrationIndex(27);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x003e  */
    @Inject
    public g(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, GlobalSettingsDataSource globalSettingsDataSource) {
        boolean z2;
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "defaultDispatcher");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.f21667a = coroutineScope;
        this.f21668b = coroutineDispatcher;
        this.f21669c = globalSettingsDataSource;
        Object systemService = context.getSystemService((Class<Object>) Vibrator.class);
        k.l(systemService, "context.getSystemService(Vibrator::class.java)");
        Vibrator vibrator = (Vibrator) systemService;
        this.f21670d = vibrator;
        this.f21671e = vibrator.hasVibrator();
        if (f21661g) {
            z2 = vibrator.semGetSupportedVibrationType() == 1;
        }
        this.f21672f = z2;
    }

    public final void e(int i6) {
        Integer num = (Integer) this.f21669c.get(f21662h).getValue();
        if ((num == null || num.intValue() != 0) && this.f21671e) {
            BuildersKt__Builders_commonKt.launch$default(this.f21667a, this.f21668b, null, new f(this, i6, null), 2, null);
        }
    }
}
