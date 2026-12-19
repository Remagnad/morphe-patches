package com.honeyspace.sdk.source.entity;

import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.transition.data.AppTransitionParams;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public enum IconState {
    NONE(0),
    AUTOINSTALL(2),
    OMC_RESTORED(32),
    SMARTSWITCH_RESTORED(64),
    SCLOUD_RESTORED(128),
    SMARTSWITCH_DENYLIST_ICON_NONE_STORE(256),
    SMARTSWITCH_DENYLIST_ICON_GALAXY_STORE(AppTransitionParams.TransitionParams.FLAG_ALPHA),
    SMARTSWITCH_DENYLIST_ICON_PLAY_STORE(1024),
    APP_TIMER_ENABLED(ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION),
    APP_TIMER_SUSPENDED(AppTransitionParams.TransitionParams.FLAG_SCALE),
    APP_SUSPENDED(AppTransitionParams.TransitionParams.FLAG_SCALE),
    DISABLED(AppTransitionParams.TransitionParams.FLAG_CROP),
    SD_CARD_UNMOUNTED(AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON),
    USER_LOCKED(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);

    public static final Companion Companion = new Companion(null);
    private final int state;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final boolean isDenyIconState(int i6) {
            IconState iconStateStateOf = stateOf(i6);
            if (iconStateStateOf == null) {
                iconStateStateOf = IconState.NONE;
            }
            return isDenyIconState(iconStateStateOf);
        }

        public final boolean isPromisedState(int i6) {
            IconState iconStateStateOf = stateOf(i6);
            if (iconStateStateOf == null) {
                iconStateStateOf = IconState.NONE;
            }
            return isPromisedState(iconStateStateOf) || isDenyIconState(i6);
        }

        public final IconState stateOf(int i6) {
            for (IconState iconState : IconState.values()) {
                if (iconState.getState() == i6) {
                    return iconState;
                }
            }
            return null;
        }

        public final boolean isDenyIconState(IconState iconState) {
            return iconState == IconState.SMARTSWITCH_DENYLIST_ICON_NONE_STORE || iconState == IconState.SMARTSWITCH_DENYLIST_ICON_GALAXY_STORE || iconState == IconState.SMARTSWITCH_DENYLIST_ICON_PLAY_STORE;
        }

        public final boolean isPromisedState(IconState iconState) {
            return iconState == IconState.OMC_RESTORED || iconState == IconState.AUTOINSTALL || iconState == IconState.SMARTSWITCH_RESTORED || iconState == IconState.SMARTSWITCH_DENYLIST_ICON_NONE_STORE || iconState == IconState.SMARTSWITCH_DENYLIST_ICON_GALAXY_STORE || iconState == IconState.SMARTSWITCH_DENYLIST_ICON_PLAY_STORE;
        }
    }

    IconState(int i6) {
        this.state = i6;
    }

    public final int getState() {
        return this.state;
    }

    public final boolean isGrayOrDimState() {
        return needToShowGrayIcon() || needToShowRestoredIcon();
    }

    public final boolean needToShowGrayIcon() {
        int i6 = this.state;
        return (i6 <= 0 || i6 == APP_TIMER_ENABLED.state || i6 == SMARTSWITCH_RESTORED.state || Companion.isDenyIconState(i6)) ? false : true;
    }

    public final boolean needToShowRestoredIcon() {
        int i6 = this.state;
        return i6 == SMARTSWITCH_RESTORED.state || Companion.isDenyIconState(i6);
    }
}
