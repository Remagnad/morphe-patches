package com.android.systemui.plugins;

import android.app.PendingIntent;
import android.app.smartspace.SmartspaceAction;
import android.app.smartspace.SmartspaceTarget;
import android.app.smartspace.SmartspaceTargetEvent;
import android.app.smartspace.uitemplatedata.TapAction;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import com.android.systemui.plugins.annotations.ProvidesInterface;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
@ProvidesInterface(action = BcSmartspaceDataPlugin.ACTION, version = 1)
public interface BcSmartspaceDataPlugin extends Plugin {
    public static final String ACTION = "com.android.systemui.action.PLUGIN_BC_SMARTSPACE_DATA";
    public static final String TAG = "BcSmartspaceDataPlugin";
    public static final String UI_SURFACE_DREAM = "dream";
    public static final String UI_SURFACE_HOME_SCREEN = "home";
    public static final String UI_SURFACE_LOCK_SCREEN_AOD = "lockscreen";
    public static final String UI_SURFACE_MEDIA = "media_data_manager";
    public static final int VERSION = 1;

    public interface SmartspaceEventNotifier {
        void notifySmartspaceEvent(SmartspaceTargetEvent smartspaceTargetEvent);
    }

    public interface SmartspaceTargetListener {
        void onSmartspaceTargetsUpdated(List<? extends Parcelable> list);
    }

    public interface SmartspaceView {
        default int getCurrentCardTopPadding() {
            throw new UnsupportedOperationException("Not implemented by " + getClass());
        }

        default int getSelectedPage() {
            throw new UnsupportedOperationException("Not implemented by " + getClass());
        }

        default void registerConfigProvider(BcSmartspaceConfigPlugin bcSmartspaceConfigPlugin) {
            throw new UnsupportedOperationException("Not implemented by " + getClass());
        }

        void registerDataProvider(BcSmartspaceDataPlugin bcSmartspaceDataPlugin);

        default void setDnd(Drawable drawable, String str) {
            throw new UnsupportedOperationException("Not implemented by " + getClass());
        }

        void setDozeAmount(float f10);

        default void setDozing(boolean z2) {
        }

        void setFalsingManager(FalsingManager falsingManager);

        void setIntentStarter(IntentStarter intentStarter);

        default void setKeyguardBypassEnabled(boolean z2) {
        }

        default void setMediaTarget(SmartspaceTarget smartspaceTarget) {
            throw new UnsupportedOperationException("Not implemented by " + getClass());
        }

        default void setNextAlarm(Drawable drawable, String str) {
            throw new UnsupportedOperationException("Not implemented by " + getClass());
        }

        void setPrimaryTextColor(int i6);

        default void setSplitShadeEnabled(boolean z2) {
        }

        void setUiSurface(String str);
    }

    default void addOnAttachStateChangeListener(View.OnAttachStateChangeListener onAttachStateChangeListener) {
        throw new UnsupportedOperationException("Not implemented by " + getClass());
    }

    default SmartspaceView getView(ViewGroup viewGroup) {
        throw new UnsupportedOperationException("Not implemented by " + getClass());
    }

    default void notifySmartspaceEvent(SmartspaceTargetEvent smartspaceTargetEvent) {
        throw new UnsupportedOperationException("Not implemented by " + getClass());
    }

    default void onTargetsAvailable(List<SmartspaceTarget> list) {
        throw new UnsupportedOperationException("Not implemented by " + getClass());
    }

    default void registerListener(SmartspaceTargetListener smartspaceTargetListener) {
        throw new UnsupportedOperationException("Not implemented by " + getClass());
    }

    default void registerSmartspaceEventNotifier(SmartspaceEventNotifier smartspaceEventNotifier) {
        throw new UnsupportedOperationException("Not implemented by " + getClass());
    }

    default void unregisterListener(SmartspaceTargetListener smartspaceTargetListener) {
        throw new UnsupportedOperationException("Not implemented by " + getClass());
    }

    public interface IntentStarter {
        default void startFromAction(SmartspaceAction smartspaceAction, View view, boolean z2) {
            try {
                if (smartspaceAction.getIntent() != null) {
                    startIntent(view, smartspaceAction.getIntent(), z2);
                } else if (smartspaceAction.getPendingIntent() != null) {
                    startPendingIntent(view, smartspaceAction.getPendingIntent(), z2);
                }
            } catch (ActivityNotFoundException e3) {
                Log.w(BcSmartspaceDataPlugin.TAG, "Could not launch intent for action: " + smartspaceAction, e3);
            }
        }

        void startIntent(View view, Intent intent, boolean z2);

        void startPendingIntent(View view, PendingIntent pendingIntent, boolean z2);

        default void startFromAction(TapAction tapAction, View view, boolean z2) {
            try {
                if (tapAction.getIntent() != null) {
                    startIntent(view, tapAction.getIntent(), z2);
                } else if (tapAction.getPendingIntent() != null) {
                    startPendingIntent(view, tapAction.getPendingIntent(), z2);
                }
            } catch (ActivityNotFoundException e3) {
                Log.w(BcSmartspaceDataPlugin.TAG, "Could not launch intent for action: " + tapAction, e3);
            }
        }
    }
}
