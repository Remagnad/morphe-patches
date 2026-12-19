package com.honeyspace.sdk;

import android.os.Bundle;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.transition.ContentsAnimation;
import gi.k;
import um.f;
import um.g;

/* JADX INFO: loaded from: classes.dex */
public interface HoneyScreen extends BackgroundEffectOperator, ConfigurationHandler {

    public static final class DefaultImpls {
        public static void cancelState(HoneyScreen honeyScreen) {
        }

        public static /* synthetic */ void changeState$default(HoneyScreen honeyScreen, HoneyState honeyState, boolean z2, float f10, boolean z3, f fVar, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: changeState");
            }
            if ((i6 & 2) != 0) {
                z2 = true;
            }
            boolean z9 = z2;
            if ((i6 & 4) != 0) {
                f10 = 0.0f;
            }
            float f11 = f10;
            if ((i6 & 8) != 0) {
                z3 = false;
            }
            boolean z10 = z3;
            if ((i6 & 16) != 0) {
                fVar = null;
            }
            honeyScreen.changeState(honeyState, z9, f11, z10, fVar);
        }

        public static void checkAndUpdateBackgroundEffect(HoneyScreen honeyScreen, boolean z2) {
            BackgroundEffectOperator.DefaultImpls.checkAndUpdateBackgroundEffect(honeyScreen, z2);
        }

        public static boolean isStandAlone(HoneyScreen honeyScreen) {
            return false;
        }

        public static void onActivityResult(HoneyScreen honeyScreen, ActivityResultInfo activityResultInfo) {
            k.m(activityResultInfo, "activityResultInfo");
        }

        public static void onCancelScreenAnimation(HoneyScreen honeyScreen) {
        }

        public static void onPlayStarted(HoneyScreen honeyScreen, HoneyState honeyState, long j10) {
            k.m(honeyState, "honeyState");
        }

        public static void onSaveInstanceState(HoneyScreen honeyScreen, Bundle bundle) {
            k.m(bundle, "outState");
        }

        public static void onShown(HoneyScreen honeyScreen) {
        }

        public static void play(HoneyScreen honeyScreen, HoneyState honeyState, float f10, boolean z2, boolean z3, g gVar) {
            k.m(honeyState, "honeyState");
        }

        public static /* synthetic */ void play$default(HoneyScreen honeyScreen, HoneyState honeyState, float f10, boolean z2, boolean z3, g gVar, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: play");
            }
            boolean z9 = (i6 & 4) != 0 ? true : z2;
            boolean z10 = (i6 & 8) != 0 ? true : z3;
            if ((i6 & 16) != 0) {
                gVar = null;
            }
            honeyScreen.play(honeyState, f10, z9, z10, gVar);
        }

        public static void playContentAnimator(HoneyScreen honeyScreen, ContentsAnimation.Type type, float f10, boolean z2, boolean z3) {
            k.m(type, SALogging.Constants.Detail.KEY_TYPE);
        }

        public static /* synthetic */ void playContentAnimator$default(HoneyScreen honeyScreen, ContentsAnimation.Type type, float f10, boolean z2, boolean z3, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: playContentAnimator");
            }
            if ((i6 & 8) != 0) {
                z3 = false;
            }
            honeyScreen.playContentAnimator(type, f10, z2, z3);
        }

        public static void preHide(HoneyScreen honeyScreen) {
        }

        public static void preShown(HoneyScreen honeyScreen, boolean z2) {
        }

        public static /* synthetic */ void show$default(HoneyScreen honeyScreen, HoneyState honeyState, boolean z2, f fVar, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: show");
            }
            if ((i6 & 2) != 0) {
                z2 = true;
            }
            if ((i6 & 4) != 0) {
                fVar = null;
            }
            honeyScreen.show(honeyState, z2, fVar);
        }
    }

    public enum Name {
        HOME,
        APPS,
        RECENTS,
        FINDER
    }

    void cancelState();

    void changeState(HoneyState honeyState, boolean z2, float f10, boolean z3, f fVar);

    int getContextHash();

    HoneyState getCurrentChangeState();

    HoneyState getCurrentHoneyState();

    Name getName();

    void hide();

    boolean isStandAlone();

    void onActivityResult(ActivityResultInfo activityResultInfo);

    void onCancelScreenAnimation();

    void onPlayStarted(HoneyState honeyState, long j10);

    void onSaveInstanceState(Bundle bundle);

    void onShown();

    void play(HoneyState honeyState, float f10, boolean z2, boolean z3, g gVar);

    void playContentAnimator(ContentsAnimation.Type type, float f10, boolean z2, boolean z3);

    void preHide();

    void preShown(boolean z2);

    void setCurrentHoneyState(HoneyState honeyState);

    void show(HoneyState honeyState, boolean z2, f fVar);
}
