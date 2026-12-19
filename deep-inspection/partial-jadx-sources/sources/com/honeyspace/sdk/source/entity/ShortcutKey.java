package com.honeyspace.sdk.source.entity;

import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.os.UserHandle;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ShortcutKey {
    public static final Companion Companion = new Companion(null);
    public static final String EXTRA_SHORTCUT_ID = "shortcut_id";
    public static final String EXTRA_SHORTCUT_USER_ID = "userid";
    public static final String INTENT_CATEGORY = "com.android.launcher3.DEEP_SHORTCUT";
    private final ComponentName componentName;
    private final UserHandle user;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final Intent getIntent(ShortcutInfo shortcutInfo) {
            k.m(shortcutInfo, "shortcutInfo");
            String id2 = shortcutInfo.getId();
            k.l(id2, "shortcutInfo.id");
            String str = shortcutInfo.getPackage();
            k.l(str, "shortcutInfo.getPackage()");
            return getIntent(id2, str).setComponent(shortcutInfo.getActivity());
        }

        public final ShortcutKey getShortcutKey(ShortcutInfo shortcutInfo) {
            k.m(shortcutInfo, "shortcutInfo");
            String str = shortcutInfo.getPackage();
            k.l(str, "shortcutInfo.`package`");
            UserHandle userHandle = shortcutInfo.getUserHandle();
            k.l(userHandle, "shortcutInfo.userHandle");
            String id2 = shortcutInfo.getId();
            k.l(id2, "shortcutInfo.id");
            return new ShortcutKey(str, userHandle, id2);
        }

        public final ShortcutKey getShortcutKey(Intent intent, UserHandle userHandle) {
            k.m(intent, "intent");
            k.m(userHandle, "user");
            String stringExtra = intent.getStringExtra("shortcut_id");
            if (intent.getPackage() == null || stringExtra == null) {
                return null;
            }
            String str = intent.getPackage();
            k.j(str);
            return new ShortcutKey(str, userHandle, stringExtra);
        }

        public final Intent getIntent(String str, String str2) {
            k.m(str, ExternalMethodEvent.SHORTCUT_ID);
            k.m(str2, ParserConstants.ATTR_PACKAGE_NAME);
            return new Intent("android.intent.action.MAIN").addCategory(ShortcutKey.INTENT_CATEGORY).setPackage(str2).setFlags(270532608).putExtra("shortcut_id", str);
        }
    }

    public ShortcutKey(ComponentName componentName, UserHandle userHandle) {
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        k.m(userHandle, "user");
        this.componentName = componentName;
        this.user = userHandle;
    }

    public static /* synthetic */ ShortcutKey copy$default(ShortcutKey shortcutKey, ComponentName componentName, UserHandle userHandle, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            componentName = shortcutKey.componentName;
        }
        if ((i6 & 2) != 0) {
            userHandle = shortcutKey.user;
        }
        return shortcutKey.copy(componentName, userHandle);
    }

    public final ComponentName component1() {
        return this.componentName;
    }

    public final UserHandle component2() {
        return this.user;
    }

    public final ShortcutKey copy(ComponentName componentName, UserHandle userHandle) {
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        k.m(userHandle, "user");
        return new ShortcutKey(componentName, userHandle);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ShortcutKey)) {
            return false;
        }
        ShortcutKey shortcutKey = (ShortcutKey) obj;
        return k.d(this.componentName, shortcutKey.componentName) && k.d(this.user, shortcutKey.user);
    }

    public final ComponentName getComponentName() {
        return this.componentName;
    }

    public final UserHandle getUser() {
        return this.user;
    }

    public int hashCode() {
        return this.user.hashCode() + (this.componentName.hashCode() * 31);
    }

    public String toString() {
        return "ShortcutKey(componentName=" + this.componentName + ", user=" + this.user + ")";
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public ShortcutKey(String str, UserHandle userHandle, String str2) {
        this(new ComponentName(str, str2), userHandle);
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        k.m(userHandle, "user");
        k.m(str2, "id");
    }
}
