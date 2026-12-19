package com.honeyspace.common.utils;

import android.content.Context;
import android.net.Uri;
import android.os.Trace;
import com.android.systemui.shared.system.WindowManagerWrapper;
import com.samsung.android.desktopmode.SemDesktopModeManager;
import com.samsung.android.desktopmode.SemDesktopModeState;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.SharingStarted;
import kotlinx.coroutines.flow.StateFlow;
import mm.d;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class ClassicDexModeHelper {
    private static final String AUTHORITY = "com.sec.android.app.dexonpc.contentprovider.multipreference.DOPProvider";
    private static final String COLUMN_VALUE = "value";
    public static final Companion Companion = new Companion(null);
    private static final Uri OS_TYPE_CONTENT_URI;
    private static final int SETTING_SOURCE_CONNECT_DEXONPC = 3;
    public static final String SINK_MAC_OS_TYPE = "MAC";
    private static int volumeButtonPosition;
    private final Context context;
    private final d desktopModeManager$delegate;
    private final StateFlow<Mode> dexModeState;
    private final DisplayHelper displayHelper;
    private final CoroutineScope scope;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public static abstract class Mode {

        public static final class DUAL extends Mode {
            public static final DUAL INSTANCE = new DUAL();

            private DUAL() {
                super(null);
            }
        }

        public static final class ENTERING extends Mode {
            private final Mode targetMode;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public ENTERING(Mode mode) {
                super(null);
                k.m(mode, "targetMode");
                this.targetMode = mode;
            }

            public static /* synthetic */ ENTERING copy$default(ENTERING entering, Mode mode, int i6, Object obj) {
                if ((i6 & 1) != 0) {
                    mode = entering.targetMode;
                }
                return entering.copy(mode);
            }

            public final Mode component1() {
                return this.targetMode;
            }

            public final ENTERING copy(Mode mode) {
                k.m(mode, "targetMode");
                return new ENTERING(mode);
            }

            public boolean equals(Object obj) {
                if (this == obj) {
                    return true;
                }
                return (obj instanceof ENTERING) && k.d(this.targetMode, ((ENTERING) obj).targetMode);
            }

            public final Mode getTargetMode() {
                return this.targetMode;
            }

            public int hashCode() {
                return this.targetMode.hashCode();
            }

            public String toString() {
                return "ENTERING(targetMode=" + this.targetMode + ")";
            }
        }

        public static final class EXITING extends Mode {
            private final Mode originMode;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public EXITING(Mode mode) {
                super(null);
                k.m(mode, "originMode");
                this.originMode = mode;
            }

            public static /* synthetic */ EXITING copy$default(EXITING exiting, Mode mode, int i6, Object obj) {
                if ((i6 & 1) != 0) {
                    mode = exiting.originMode;
                }
                return exiting.copy(mode);
            }

            public final Mode component1() {
                return this.originMode;
            }

            public final EXITING copy(Mode mode) {
                k.m(mode, "originMode");
                return new EXITING(mode);
            }

            public boolean equals(Object obj) {
                if (this == obj) {
                    return true;
                }
                return (obj instanceof EXITING) && k.d(this.originMode, ((EXITING) obj).originMode);
            }

            public final Mode getOriginMode() {
                return this.originMode;
            }

            public int hashCode() {
                return this.originMode.hashCode();
            }

            public String toString() {
                return "EXITING(originMode=" + this.originMode + ")";
            }
        }

        public static final class NONE extends Mode {
            public static final NONE INSTANCE = new NONE();

            private NONE() {
                super(null);
            }
        }

        public static final class STANDALONE extends Mode {
            public static final STANDALONE INSTANCE = new STANDALONE();

            private STANDALONE() {
                super(null);
            }
        }

        private Mode() {
        }

        public /* synthetic */ Mode(f fVar) {
            this();
        }
    }

    static {
        Uri uri = Uri.parse("content://com.sec.android.app.dexonpc.contentprovider.multipreference.DOPProvider/string//DEXLIVE_PREFERENCE/SINK_OS_TYPE");
        k.l(uri, "parse(\"content://$AUTHOR…PREFERENCE/SINK_OS_TYPE\")");
        OS_TYPE_CONTENT_URI = uri;
    }

    @Inject
    public ClassicDexModeHelper(@ApplicationContext Context context, CoroutineScope coroutineScope, DisplayHelper displayHelper) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(displayHelper, "displayHelper");
        this.context = context;
        this.scope = coroutineScope;
        this.displayHelper = displayHelper;
        this.desktopModeManager$delegate = k.G(new ClassicDexModeHelper$desktopModeManager$2(this));
        this.dexModeState = FlowKt.stateIn(FlowKt.callbackFlow(new ClassicDexModeHelper$dexModeState$1(this, null)), coroutineScope, SharingStarted.Companion.WhileSubscribed$default(SharingStarted.Companion, 0L, 0L, 3, null), getCurrentMode());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final SemDesktopModeManager getDesktopModeManager() {
        return (SemDesktopModeManager) this.desktopModeManager$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Mode toDeXMode(int i6) {
        if (i6 != 101) {
            return i6 != 102 ? Mode.NONE.INSTANCE : Mode.DUAL.INSTANCE;
        }
        return Mode.STANDALONE.INSTANCE;
    }

    public final Mode getCurrentMode() {
        SemDesktopModeManager desktopModeManager = getDesktopModeManager();
        if (desktopModeManager != null) {
            SemDesktopModeState desktopModeState = desktopModeManager.getDesktopModeState();
            if (desktopModeState == null) {
                throw new IllegalStateException("State is null".toString());
            }
            int i6 = desktopModeState.enabled;
            Mode deXMode = i6 == 4 || i6 == 3 ? toDeXMode(desktopModeState.getDisplayType()) : Mode.NONE.INSTANCE;
            if (deXMode != null) {
                return deXMode;
            }
        }
        return Mode.NONE.INSTANCE;
    }

    public final StateFlow<Mode> getDexModeState() {
        return this.dexModeState;
    }

    public final boolean isDualMode() {
        return getCurrentMode() instanceof Mode.DUAL;
    }

    public final boolean isExternalDexDisplayFocused() {
        try {
            Trace.beginSection("TaskSwitcherEventHandler isClassicDeXDisplayId");
            return k.d(this.dexModeState.getValue(), Mode.DUAL.INSTANCE) && this.displayHelper.isClassicDeXDisplayId(WindowManagerWrapper.getInstance().getFocusedDisplayId());
        } finally {
            Trace.endSection();
        }
    }

    public final boolean isStandAloneMode() {
        return getCurrentMode() instanceof Mode.STANDALONE;
    }
}
