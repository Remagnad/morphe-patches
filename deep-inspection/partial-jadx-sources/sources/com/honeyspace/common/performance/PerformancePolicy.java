package com.honeyspace.common.performance;

import android.os.SemSystemProperties;
import com.honeyspace.common.utils.DeviceType;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class PerformancePolicy {
    public static final Companion Companion = new Companion(null);
    private static final int DEFAULT_FRAME_COUNT_THRESHOLD = 60;
    public static final String DISABLED = "disable";
    public static final String ENABLED = "enable";
    private static final String KEY_BINDER_OPTION = "debug.honeyspace.performance.binder_option";
    private static final String KEY_FRAME_THRESHOLD = "debug.honeyspace.performance.frame_threshold";
    private static final String KEY_LEVEL = "debug.honeyspace.performance.level";
    public static final String TRACE_ALL = "all";
    public static final String TRACE_SUMMARY = "summary";
    private String binderOption;
    private int frameThreshold;
    private Level level;
    private StateFlow<String> settingEnabled;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    @Inject
    public PerformancePolicy(GlobalSettingsDataSource globalSettingsDataSource) {
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.level = Level.LOG;
        this.frameThreshold = 60;
        this.settingEnabled = globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getHONEY_SPACE_PERFORMANCE());
        this.binderOption = TRACE_SUMMARY;
    }

    public final String getBinderOption$common_release() {
        return this.binderOption;
    }

    public final int getFrameThreshold$common_release() {
        return this.frameThreshold;
    }

    public final Level getLevel$common_release() {
        return this.level;
    }

    public final StateFlow<String> getSettingEnabled$common_release() {
        return this.settingEnabled;
    }

    public final boolean isEnabled() {
        DeviceType.Companion companion = DeviceType.Companion;
        return companion.getIS_DEBUG_DEVICE() && companion.getDebugLevel() == 1 && k.d(this.settingEnabled.getValue(), ENABLED);
    }

    public final void setBinderOption$common_release(String str) {
        k.m(str, "<set-?>");
        this.binderOption = str;
    }

    public final void setFrameThreshold$common_release(int i6) {
        this.frameThreshold = i6;
    }

    public final void setLevel$common_release(Level level) {
        k.m(level, "<set-?>");
        this.level = level;
    }

    public final void setSettingEnabled$common_release(StateFlow<String> stateFlow) {
        k.m(stateFlow, "<set-?>");
        this.settingEnabled = stateFlow;
    }

    public final void updateProperties() {
        this.frameThreshold = SemSystemProperties.getInt(KEY_FRAME_THRESHOLD, 60);
        String str = SemSystemProperties.get(KEY_BINDER_OPTION, TRACE_SUMMARY);
        k.l(str, "get(KEY_BINDER_OPTION, TRACE_SUMMARY)");
        this.binderOption = str;
        Level level = Level.LOG;
        String str2 = SemSystemProperties.get(KEY_LEVEL, level.getType());
        Level level2 = Level.EXCEPTION;
        if (k.d(str2, level2.getType())) {
            level = level2;
        }
        this.level = level;
    }
}
