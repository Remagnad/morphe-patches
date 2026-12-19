package com.honeyspace.transition.data;

import android.R;
import android.view.animation.Interpolator;
import android.view.animation.PathInterpolator;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class LowEndFastTransitionParams extends AppTransitionParams.TransitionParams {
    private static final float APP_ENTER_EXIT_RADIUS_MAX_VALUE = 590.0f;
    private static final float APP_ENTER_EXIT_RADIUS_MID_VALUE = 156.0f;
    private static final float APP_EXIT_WINDOW_SCALE_WITHOUT_ICON_VALUE = 0.7f;
    private static final int DURATION_108_MS = 108;
    private static final int DURATION_180_MS = 180;
    private static final int DURATION_53_MS = 53;
    private static final int DURATION_84_MS = 84;
    private static final int DURATION_DELAY_144_MS = 144;
    private static final int DURATION_DELAY_36_MS = 36;
    private static final int DURATION_DELAY_44_MS = 44;
    private static final int DURATION_DELAY_72_MS = 72;
    private static final float HOME_SCALED_VALUE = 0.9f;
    private static final float MAX_VALUE = 1.0f;
    private static final float MIN_VALUE = 0.0f;
    private static final int NO_DURATION_DELAY_MS = 0;
    private static final float UPPER_BOUND_FOR_WIDGET_BACKGROUND = 0.9f;
    private static final float UPPER_BOUND_FOR_WIDGET_WINDOW = 0.6f;
    private static final float WALLPAPER_SCALED_MIN_VALUE = 1.0f;
    private static final float WALLPAPER_SCALE_MAX_VALUE = 1.1f;
    private static final float WIDGET_WINDOW_FROM_RADIUS = 20.0f;
    private static final float WIDGET_WINDOW_TO_RADIUS = 26.0f;
    public static final Companion Companion = new Companion(null);
    private static final PathInterpolator ENTER_WIDGET_SCALE_INTERPOLATOR = new PathInterpolator(0.33f, 0.0f, 0.0f, 1.0f);
    private static final PathInterpolator ENTER_WALLPAPER_SCALE_INTERPOLATOR = new PathInterpolator(0.33f, 0.0f, 0.0f, 1.0f);
    private static final PathInterpolator ENTER_WINDOW_SCALE_INTERPOLATOR = new PathInterpolator(0.33f, 0.0f, 0.0f, 1.0f);
    private static final PathInterpolator EXIT_WINDOW_INTERPOLATOR = new PathInterpolator(0.33f, 0.0f, 0.1f, 1.0f);
    private static final PathInterpolator EXIT_WINDOW_SCALE_INTERPOLATOR = new PathInterpolator(0.33f, 0.0f, 0.2f, 1.0f);
    private static final PathInterpolator ENTER_RADIUS_INTERPOLATOR = new PathInterpolator(0.22f, 0.28f, 0.0f, 1.0f);
    private static final PathInterpolator EXIT_ADAPTIVE_WINDOW_ALPHA_INTERPOLATOR = new PathInterpolator(0.17f, 0.17f, 0.2f, 1.0f);
    private static final PathInterpolator ENTER_HOME_SCALE_INTERPOLATOR = new PathInterpolator(0.33f, 0.0f, 0.67f, 1.0f);
    private static final PathInterpolator EXIT_HOME_SCALE_INTERPOLATOR = new PathInterpolator(0.33f, 0.0f, 0.4f, 1.0f);
    private static final PathInterpolator EXIT_WALLPAPER_SCALE_INTERPOLATOR = new PathInterpolator(0.33f, 0.0f, 0.1f, 1.0f);
    private static final PathInterpolator EXIT_WIDGET_SCALE_INTERPOLATOR = new PathInterpolator(0.33f, 0.0f, 0.1f, 1.0f);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public LowEndFastTransitionParams() {
        initAnimationPropertyMap();
        initValue();
        initAnimationOptions(this);
    }

    private final void initAnimationPropertyMap() {
        AppTransitionParams.TransitionParams.Companion companion = AppTransitionParams.TransitionParams.Companion;
        initAnimationPropertyMap(8321, -1.0f, -1.0f, 36, 0, companion.getLINEAR());
        initAnimationPropertyMap(1153, APP_ENTER_EXIT_RADIUS_MAX_VALUE, APP_ENTER_EXIT_RADIUS_MID_VALUE, 108, 0, ENTER_RADIUS_INTERPOLATOR);
        PathInterpolator pathInterpolator = ENTER_WINDOW_SCALE_INTERPOLATOR;
        initAnimationPropertyMap(4225, -1.0f, -1.0f, 180, 0, pathInterpolator);
        initAnimationPropertyMap(641, 0.0f, 1.0f, 36, 0, companion.getLINEAR());
        initAnimationPropertyMap(8201, -1.0f, -1.0f, 36, 0, companion.getLINEAR());
        initAnimationPropertyMap(1033, APP_ENTER_EXIT_RADIUS_MAX_VALUE, APP_ENTER_EXIT_RADIUS_MID_VALUE, 144, 36, pathInterpolator);
        initAnimationPropertyMap(4105, -1.0f, -1.0f, 180, 0, pathInterpolator);
        initAnimationPropertyMap(521, 0.0f, 1.0f, 36, 0, companion.getLINEAR());
        initAnimationPropertyMap(517, 1.0f, 0.0f, 36, 0, companion.getLINEAR());
        initAnimationPropertyMap(4113, 1.0f, 0.9f, 180, 0, ENTER_HOME_SCALE_INTERPOLATOR);
        initAnimationPropertyMap(529, 1.0f, 0.0f, 144, 0, companion.getLINEAR());
        initAnimationPropertyMap(4353, 1.0f, WALLPAPER_SCALE_MAX_VALUE, 180, 0, ENTER_WALLPAPER_SCALE_INTERPOLATOR);
        initAnimationPropertyMap(32769, -1.0f, -1.0f, 180, 0, companion.getLINEAR());
        initAnimationPropertyMap(66049, 1.0f, -1.0f, 44, 44, companion.getLINEAR());
        initAnimationPropertyMap(131585, 1.0f, -1.0f, 53, 0, companion.getLINEAR());
        PathInterpolator pathInterpolator2 = ENTER_WIDGET_SCALE_INTERPOLATOR;
        initAnimationPropertyMap(132097, 1.0f, -1.0f, 180, 0, pathInterpolator2);
        initAnimationPropertyMap(393217, -1.0f, -1.0f, 180, 0, pathInterpolator2);
        initAnimationPropertyMap(655361, -1.0f, -1.0f, 180, 0, pathInterpolator2);
        initAnimationPropertyMap(1179649, -1.0f, -1.0f, 180, 0, pathInterpolator2);
        initAnimationPropertyMap(2228225, -1.0f, -1.0f, 180, 0, pathInterpolator2);
        initAnimationPropertyMap(4194817, -1.0f, 1.0f, 44, 44, companion.getLINEAR());
        initAnimationPropertyMap(4195329, WIDGET_WINDOW_FROM_RADIUS, WIDGET_WINDOW_TO_RADIUS, 180, 0, pathInterpolator2);
        initAnimationPropertyMap(577, -1.0f, -1.0f, 72, 0, companion.getLINEAR());
        PathInterpolator pathInterpolator3 = EXIT_WINDOW_INTERPOLATOR;
        initAnimationPropertyMap(8322, -1.0f, -1.0f, 180, 0, pathInterpolator3);
        initAnimationPropertyMap(1154, 0.0f, APP_ENTER_EXIT_RADIUS_MAX_VALUE, 180, 0, pathInterpolator3);
        PathInterpolator pathInterpolator4 = EXIT_WINDOW_SCALE_INTERPOLATOR;
        initAnimationPropertyMap(4226, -1.0f, -1.0f, 180, 0, pathInterpolator4);
        initAnimationPropertyMap(642, 1.0f, 0.0f, 108, 36, EXIT_ADAPTIVE_WINDOW_ALPHA_INTERPOLATOR);
        initAnimationPropertyMap(8202, -1.0f, -1.0f, 72, 0, companion.getLINEAR());
        initAnimationPropertyMap(1034, 0.0f, APP_ENTER_EXIT_RADIUS_MAX_VALUE, 72, 0, companion.getLINEAR());
        initAnimationPropertyMap(4106, -1.0f, -1.0f, 180, 0, pathInterpolator4);
        initAnimationPropertyMap(20490, -1.0f, 0.7f, 180, 0, pathInterpolator4);
        initAnimationPropertyMap(522, 1.0f, 0.0f, 84, 72, companion.getLINEAR());
        initAnimationPropertyMap(518, 0.0f, 1.0f, 0, 0, companion.getLINEAR());
        initAnimationPropertyMap(4114, 0.9f, 1.0f, 180, 0, EXIT_HOME_SCALE_INTERPOLATOR);
        initAnimationPropertyMap(4354, WALLPAPER_SCALE_MAX_VALUE, 1.0f, 180, 0, EXIT_WALLPAPER_SCALE_INTERPOLATOR);
        initAnimationPropertyMap(16809986, -1.0f, -1.0f, 180, 0, companion.getLINEAR());
        initAnimationPropertyMap(R.attr.targetActivity, 0.0f, 1.0f, 0, 0, companion.getLINEAR());
        PathInterpolator pathInterpolator5 = EXIT_WIDGET_SCALE_INTERPOLATOR;
        initAnimationPropertyMap(R.id.alerted_icon, 1.0f, 0.0f, 144, 0, pathInterpolator5);
        initAnimationPropertyMap(8520194, 0.0f, 0.9f, 0, 0, companion.getLINEAR());
        initAnimationPropertyMap(20972034, 1.0f, 0.0f, 144, 0, pathInterpolator5);
        initAnimationPropertyMap(12583426, 0.0f, 0.6f, 0, 0, companion.getLINEAR());
        initAnimationPropertyMap(R.color.primary_text_dark_nodisable, -1.0f, -1.0f, 180, 0, pathInterpolator5);
        initAnimationPropertyMap(R.anim.slide_in_left, -1.0f, -1.0f, 180, 0, pathInterpolator5);
        initAnimationPropertyMap(R.^attr-private.__removed2, -1.0f, -1.0f, 180, 0, pathInterpolator5);
        initAnimationPropertyMap(19005442, -1.0f, -1.0f, 180, 0, pathInterpolator5);
        initAnimationPropertyMap(578, -1.0f, -1.0f, 180, 0, pathInterpolator5);
    }

    public final String getType() {
        return "LowEndFast";
    }

    private final void initAnimationPropertyMap(int i6, float f10, float f11, int i10, int i11, Interpolator interpolator) {
        if (!(f10 == -1.0f)) {
            AppTransitionParams.TransitionParams.Companion.getFromMap().put(i6, Float.valueOf(f10));
        }
        if (!(f11 == -1.0f)) {
            AppTransitionParams.TransitionParams.Companion.getToMap().put(i6, Float.valueOf(f11));
        }
        if (i10 != -1) {
            AppTransitionParams.TransitionParams.Companion.getDurationMap().put(i6, i10);
        }
        if (i11 != -1) {
            AppTransitionParams.TransitionParams.Companion.getDelayMap().put(i6, i11);
        }
        if (interpolator != null) {
            AppTransitionParams.TransitionParams.Companion.getInterpolatorMap().put(i6, interpolator);
        }
    }
}
