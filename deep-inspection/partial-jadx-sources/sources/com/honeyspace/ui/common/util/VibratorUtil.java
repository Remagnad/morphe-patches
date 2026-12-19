package com.honeyspace.ui.common.util;

import android.content.Context;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.view.HapticFeedbackConstants;
import android.view.View;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class VibratorUtil implements LogTag {
    public static final int SUPPORTED_VIBRATION_TYPE_A = 1;
    private final AudioManagerUtil audioManagerUtil;
    private final Context context;
    private final GlobalSettingsDataSource globalSettingsDataSource;
    private final String tag;
    private final Vibrator vibrator;
    public static final Companion Companion = new Companion(null);
    private static final VibrationEffect.SemMagnitudeType TYPE_TOUCH = VibrationEffect.SemMagnitudeType.TYPE_TOUCH;
    private static final int VIBRATION_DRAG_AND_DROP = HapticFeedbackConstants.semGetVibrationIndex(108);
    private static final int VIBRATION_DELETE_PAGE = HapticFeedbackConstants.semGetVibrationIndex(27);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }

        public final VibrationEffect.SemMagnitudeType getTYPE_TOUCH() {
            return VibratorUtil.TYPE_TOUCH;
        }

        public final int getVIBRATION_DELETE_PAGE() {
            return VibratorUtil.VIBRATION_DELETE_PAGE;
        }

        public final int getVIBRATION_DRAG_AND_DROP() {
            return VibratorUtil.VIBRATION_DRAG_AND_DROP;
        }
    }

    @Inject
    public VibratorUtil(@ApplicationContext Context context, GlobalSettingsDataSource globalSettingsDataSource, AudioManagerUtil audioManagerUtil) {
        k.m(context, "context");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(audioManagerUtil, "audioManagerUtil");
        this.context = context;
        this.globalSettingsDataSource = globalSettingsDataSource;
        this.audioManagerUtil = audioManagerUtil;
        this.tag = "VibratorUtil";
        Object systemService = context.getSystemService("vibrator");
        k.k(systemService, "null cannot be cast to non-null type android.os.Vibrator");
        this.vibrator = (Vibrator) systemService;
    }

    private final boolean isHapticFeedbackEnabled() {
        Integer num = (Integer) this.globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getHAPTIC_FEEDBACK_ENABLED()).getValue();
        return num == null || num.intValue() != 0;
    }

    public static /* synthetic */ void performHapticFeedback$default(VibratorUtil vibratorUtil, View view, int i6, int i10, Object obj) {
        if ((i10 & 2) != 0) {
            i6 = 0;
        }
        vibratorUtil.performHapticFeedback(view, i6);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean isSupportDCMotorHaptic() {
        return this.vibrator.semGetSupportedVibrationType() == 1;
    }

    public final void performHapticFeedback(View view, int i6) {
        k.m(view, "view");
        if (!Rune.Companion.getSUPPORT_HAPTIC_FEEDBACK_ON_DC_MOTOR() || !isSupportDCMotorHaptic()) {
            view.performHapticFeedback(i6);
        } else if (isHapticFeedbackEnabled()) {
            VibrationEffect vibrationEffectSemCreateWaveform = VibrationEffect.semCreateWaveform(HapticFeedbackConstants.semGetVibrationIndex(100), -1, TYPE_TOUCH);
            k.l(vibrationEffectSemCreateWaveform, "semCreateWaveform(\n     …E_TOUCH\n                )");
            this.vibrator.vibrate(vibrationEffectSemCreateWaveform);
        }
        if (i6 == VIBRATION_DRAG_AND_DROP) {
            this.audioManagerUtil.playSoundEffectForDragAndDrop();
        }
    }
}
