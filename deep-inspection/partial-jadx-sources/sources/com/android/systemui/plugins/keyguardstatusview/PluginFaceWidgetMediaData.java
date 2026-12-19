package com.android.systemui.plugins.keyguardstatusview;

import android.app.PendingIntent;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.Icon;
import android.media.session.MediaSession;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PluginFaceWidgetMediaData {
    List<PluginFaceWidgetMediaAction> actions;
    List<Integer> actionsToShowInCompact;
    boolean active;
    String app;
    Drawable appIcon;
    CharSequence artist;
    Icon artwork;
    int backgroundColor;
    PendingIntent clickIntent;
    PluginFaceWidgetMediaDeviceData device;
    int foregroundColor;
    boolean hasCheckedForResume;
    boolean initialized;
    String notificationKey;
    String packageName;
    Runnable resumeAction;
    boolean resumption;
    CharSequence song;
    MediaSession.Token token;
    int userId;

    public static class PluginFaceWidgetMediaAction {
        Runnable action;
        CharSequence contentDescription;
        Drawable drawable;

        public PluginFaceWidgetMediaAction(Drawable drawable, Runnable runnable, CharSequence charSequence) {
            this.drawable = drawable;
            this.action = runnable;
            this.contentDescription = charSequence;
        }

        public Runnable getAction() {
            return this.action;
        }

        public CharSequence getContentDescription() {
            return this.contentDescription;
        }

        public Drawable getDrawable() {
            return this.drawable;
        }

        public void setAction(Runnable runnable) {
            this.action = runnable;
        }

        public void setContentDescription(CharSequence charSequence) {
            this.contentDescription = charSequence;
        }

        public void setDrawable(Drawable drawable) {
            this.drawable = drawable;
        }
    }

    public static class PluginFaceWidgetMediaDeviceData {
        int deviceType;
        boolean enabled;
        Drawable icon;
        String name;

        public PluginFaceWidgetMediaDeviceData(boolean z2, Drawable drawable, String str, int i6) {
            this.enabled = z2;
            this.icon = drawable;
            this.name = str;
            this.deviceType = i6;
        }

        public int getDeviceType() {
            return this.deviceType;
        }

        public Drawable getIcon() {
            return this.icon;
        }

        public String getName() {
            return this.name;
        }

        public boolean isEnabled() {
            return this.enabled;
        }

        public void setDeviceType(int i6) {
            this.deviceType = i6;
        }

        public void setEnabled(boolean z2) {
            this.enabled = z2;
        }

        public void setIcon(Drawable drawable) {
            this.icon = drawable;
        }

        public void setName(String str) {
            this.name = str;
        }
    }

    public PluginFaceWidgetMediaData(int i6, boolean z2, int i10, int i11, String str, Drawable drawable, CharSequence charSequence, CharSequence charSequence2, Icon icon, List<PluginFaceWidgetMediaAction> list, List<Integer> list2, String str2, MediaSession.Token token, PendingIntent pendingIntent, PluginFaceWidgetMediaDeviceData pluginFaceWidgetMediaDeviceData, boolean z3, Runnable runnable, boolean z9, String str3, boolean z10) {
        this.userId = i6;
        this.initialized = z2;
        this.backgroundColor = i10;
        this.foregroundColor = i11;
        this.app = str;
        this.appIcon = drawable;
        this.artist = charSequence;
        this.song = charSequence2;
        this.artwork = icon;
        this.actions = list;
        this.actionsToShowInCompact = list2;
        this.packageName = str2;
        this.token = token;
        this.clickIntent = pendingIntent;
        this.device = pluginFaceWidgetMediaDeviceData;
        this.active = z3;
        this.resumeAction = runnable;
        this.resumption = z9;
        this.notificationKey = str3;
        this.hasCheckedForResume = z10;
    }

    public List<PluginFaceWidgetMediaAction> getActions() {
        return this.actions;
    }

    public List<Integer> getActionsToShowInCompact() {
        return this.actionsToShowInCompact;
    }

    public String getApp() {
        return this.app;
    }

    public Drawable getAppIcon() {
        return this.appIcon;
    }

    public CharSequence getArtist() {
        return this.artist;
    }

    public Icon getArtwork() {
        return this.artwork;
    }

    public int getBackgroundColor() {
        return this.backgroundColor;
    }

    public PendingIntent getClickIntent() {
        return this.clickIntent;
    }

    public PluginFaceWidgetMediaDeviceData getDevice() {
        return this.device;
    }

    public int getForegroundColor() {
        return this.foregroundColor;
    }

    public String getNotificationKey() {
        return this.notificationKey;
    }

    public String getPackageName() {
        return this.packageName;
    }

    public Runnable getResumeAction() {
        return this.resumeAction;
    }

    public CharSequence getSong() {
        return this.song;
    }

    public MediaSession.Token getToken() {
        return this.token;
    }

    public int getUserId() {
        return this.userId;
    }

    public boolean isActive() {
        return this.active;
    }

    public boolean isHasCheckedForResume() {
        return this.hasCheckedForResume;
    }

    public boolean isInitialized() {
        return this.initialized;
    }

    public boolean isResumption() {
        return this.resumption;
    }

    public void setActions(List<PluginFaceWidgetMediaAction> list) {
        this.actions = list;
    }

    public void setActionsToShowInCompact(List<Integer> list) {
        this.actionsToShowInCompact = list;
    }

    public void setActive(boolean z2) {
        this.active = z2;
    }

    public void setApp(String str) {
        this.app = str;
    }

    public void setAppIcon(Drawable drawable) {
        this.appIcon = drawable;
    }

    public void setArtist(CharSequence charSequence) {
        this.artist = charSequence;
    }

    public void setArtwork(Icon icon) {
        this.artwork = icon;
    }

    public void setBackgroundColor(int i6) {
        this.backgroundColor = i6;
    }

    public void setClickIntent(PendingIntent pendingIntent) {
        this.clickIntent = pendingIntent;
    }

    public void setDevice(PluginFaceWidgetMediaDeviceData pluginFaceWidgetMediaDeviceData) {
        this.device = pluginFaceWidgetMediaDeviceData;
    }

    public void setForegroundColor(int i6) {
        this.foregroundColor = i6;
    }

    public void setHasCheckedForResume(boolean z2) {
        this.hasCheckedForResume = z2;
    }

    public void setInitialized(boolean z2) {
        this.initialized = z2;
    }

    public void setNotificationKey(String str) {
        this.notificationKey = str;
    }

    public void setPackageName(String str) {
        this.packageName = str;
    }

    public void setResumeAction(Runnable runnable) {
        this.resumeAction = runnable;
    }

    public void setResumption(boolean z2) {
        this.resumption = z2;
    }

    public void setSong(CharSequence charSequence) {
        this.song = charSequence;
    }

    public void setToken(MediaSession.Token token) {
        this.token = token;
    }

    public void setUserId(int i6) {
        this.userId = i6;
    }
}
