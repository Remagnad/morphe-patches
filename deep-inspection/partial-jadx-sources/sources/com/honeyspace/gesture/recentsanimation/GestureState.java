package com.honeyspace.gesture.recentsanimation;

import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class GestureState {
    public static final Companion Companion;
    private static final int STATE_APPEAR_TASKLISTVIEW;
    private static final int STATE_GESTURE_END;
    private static final int STATE_GESTURE_START;
    private static final int STATE_GESTURE_START_BYKEY;
    private static final int STATE_GESTURE_START_HOME_SCREEN;
    private static final int STATE_GESTURE_START_RECENTS_SCREEN;
    private static final int STATE_GESTURE_START_TASK_SCREEN;
    private static final int STATE_HANDLER_INVALIDATED;
    private static final int STATE_HOME_ANIMATION_END;
    private static final int STATE_HOME_ANIMATION_START;
    private static final int STATE_HOME_PIP_ANIMATION_END;
    private static final String[] STATE_NAMES;
    private static final int STATE_RECENTS_ANIMATION_CANCELED;
    private static final int STATE_RECENTS_ANIMATION_FINISHED;
    private static final int STATE_RECENTS_ANIMATION_STARTED;
    private static final int STATE_RECENTS_APPEARED;
    private static final int STATE_SETTLED_ON_TARGET;
    private static final int STATE_START_RECENTS_ACTIVITY;
    private static final int STATE_START_RECENTS_TRANSITION;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final int getFlagForIndex(int i6, String str) {
            getSTATE_NAMES()[i6] = str;
            return 1 << i6;
        }

        public final int getSTATE_APPEAR_TASKLISTVIEW() {
            return GestureState.STATE_APPEAR_TASKLISTVIEW;
        }

        public final int getSTATE_GESTURE_END() {
            return GestureState.STATE_GESTURE_END;
        }

        public final int getSTATE_GESTURE_START() {
            return GestureState.STATE_GESTURE_START;
        }

        public final int getSTATE_GESTURE_START_BYKEY() {
            return GestureState.STATE_GESTURE_START_BYKEY;
        }

        public final int getSTATE_GESTURE_START_HOME_SCREEN() {
            return GestureState.STATE_GESTURE_START_HOME_SCREEN;
        }

        public final int getSTATE_GESTURE_START_RECENTS_SCREEN() {
            return GestureState.STATE_GESTURE_START_RECENTS_SCREEN;
        }

        public final int getSTATE_GESTURE_START_TASK_SCREEN() {
            return GestureState.STATE_GESTURE_START_TASK_SCREEN;
        }

        public final int getSTATE_HANDLER_INVALIDATED() {
            return GestureState.STATE_HANDLER_INVALIDATED;
        }

        public final int getSTATE_HOME_ANIMATION_END() {
            return GestureState.STATE_HOME_ANIMATION_END;
        }

        public final int getSTATE_HOME_ANIMATION_START() {
            return GestureState.STATE_HOME_ANIMATION_START;
        }

        public final int getSTATE_HOME_PIP_ANIMATION_END() {
            return GestureState.STATE_HOME_PIP_ANIMATION_END;
        }

        public final String[] getSTATE_NAMES() {
            return GestureState.STATE_NAMES;
        }

        public final int getSTATE_RECENTS_ANIMATION_CANCELED() {
            return GestureState.STATE_RECENTS_ANIMATION_CANCELED;
        }

        public final int getSTATE_RECENTS_ANIMATION_FINISHED() {
            return GestureState.STATE_RECENTS_ANIMATION_FINISHED;
        }

        public final int getSTATE_RECENTS_ANIMATION_STARTED() {
            return GestureState.STATE_RECENTS_ANIMATION_STARTED;
        }

        public final int getSTATE_RECENTS_APPEARED() {
            return GestureState.STATE_RECENTS_APPEARED;
        }

        public final int getSTATE_SETTLED_ON_TARGET() {
            return GestureState.STATE_SETTLED_ON_TARGET;
        }

        public final int getSTATE_START_RECENTS_ACTIVITY() {
            return GestureState.STATE_START_RECENTS_ACTIVITY;
        }

        public final int getSTATE_START_RECENTS_TRANSITION() {
            return GestureState.STATE_START_RECENTS_TRANSITION;
        }
    }

    static {
        Companion companion = new Companion(null);
        Companion = companion;
        STATE_NAMES = new String[18];
        STATE_GESTURE_START = companion.getFlagForIndex(0, "STATE_GESTURE_START");
        STATE_GESTURE_END = companion.getFlagForIndex(1, "STATE_GESTURE_END");
        STATE_START_RECENTS_TRANSITION = companion.getFlagForIndex(2, "STATE_START_RECENTS_TRANSITION");
        STATE_START_RECENTS_ACTIVITY = companion.getFlagForIndex(3, "STATE_START_RECENTS_ACTIVITY");
        STATE_RECENTS_ANIMATION_STARTED = companion.getFlagForIndex(4, "STATE_RECENTS_ANIMATION_STARTED");
        STATE_RECENTS_ANIMATION_CANCELED = companion.getFlagForIndex(5, "STATE_RECENTS_ANIMATION_CANCELED");
        STATE_RECENTS_ANIMATION_FINISHED = companion.getFlagForIndex(6, "STATE_RECENTS_ANIMATION_FINISHED");
        STATE_GESTURE_START_HOME_SCREEN = companion.getFlagForIndex(7, "STATE_GESTURE_START_HOME_SCREEN");
        STATE_GESTURE_START_RECENTS_SCREEN = companion.getFlagForIndex(8, "STATE_GESTURE_START_RECENTS_SCREEN");
        STATE_GESTURE_START_TASK_SCREEN = companion.getFlagForIndex(9, "STATE_GESTURE_START_TASK_SCREEN");
        STATE_HOME_ANIMATION_START = companion.getFlagForIndex(10, "STATE_HOME_ANIMATION_START");
        STATE_HOME_ANIMATION_END = companion.getFlagForIndex(11, "STATE_HOME_ANIMATION_END");
        STATE_HOME_PIP_ANIMATION_END = companion.getFlagForIndex(12, "STATE_HOME_PIP_ANIMATION_END");
        STATE_SETTLED_ON_TARGET = companion.getFlagForIndex(13, "STATE_SETTLED_ON_TARGET");
        STATE_GESTURE_START_BYKEY = companion.getFlagForIndex(14, "STATE_GESTURE_START_BYKEY");
        STATE_RECENTS_APPEARED = companion.getFlagForIndex(15, "STATE_RECENT_APPEARED");
        STATE_HANDLER_INVALIDATED = companion.getFlagForIndex(16, "STATE_HANDLER_INVALIDATED");
        STATE_APPEAR_TASKLISTVIEW = companion.getFlagForIndex(17, "STATE_APPEAR_TASKLISTVIEW");
    }
}
