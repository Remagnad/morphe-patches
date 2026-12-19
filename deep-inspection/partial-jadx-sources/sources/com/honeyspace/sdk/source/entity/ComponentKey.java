package com.honeyspace.sdk.source.entity;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.os.UserHandle;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import gi.k;
import java.util.Arrays;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ComponentKey {
    private final ComponentName componentName;
    private final long firstInstallTime;
    private boolean isSuspended;
    private final UserHandle user;

    public ComponentKey(ComponentName componentName, UserHandle userHandle, long j10, boolean z2) {
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        k.m(userHandle, "user");
        this.componentName = componentName;
        this.user = userHandle;
        this.firstInstallTime = j10;
        this.isSuspended = z2;
    }

    public static /* synthetic */ ComponentKey copy$default(ComponentKey componentKey, ComponentName componentName, UserHandle userHandle, long j10, boolean z2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            componentName = componentKey.componentName;
        }
        if ((i6 & 2) != 0) {
            userHandle = componentKey.user;
        }
        UserHandle userHandle2 = userHandle;
        if ((i6 & 4) != 0) {
            j10 = componentKey.firstInstallTime;
        }
        long j11 = j10;
        if ((i6 & 8) != 0) {
            z2 = componentKey.isSuspended;
        }
        return componentKey.copy(componentName, userHandle2, j11, z2);
    }

    public final ComponentName component1() {
        return this.componentName;
    }

    public final UserHandle component2() {
        return this.user;
    }

    public final long component3() {
        return this.firstInstallTime;
    }

    public final boolean component4() {
        return this.isSuspended;
    }

    public final ComponentKey copy(ComponentName componentName, UserHandle userHandle, long j10, boolean z2) {
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        k.m(userHandle, "user");
        return new ComponentKey(componentName, userHandle, j10, z2);
    }

    public boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        ComponentKey componentKey = (ComponentKey) obj;
        return k.d(this.componentName, componentKey.componentName) && k.d(this.user, componentKey.user);
    }

    public final boolean equalsTo(String str, UserHandle userHandle) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        k.m(userHandle, "userHandle");
        return k.d(this.componentName.getPackageName(), str) && k.d(this.user, userHandle);
    }

    public final String getClassName() {
        String className = this.componentName.getClassName();
        k.l(className, "componentName.className");
        return className;
    }

    public final ComponentName getComponentName() {
        return this.componentName;
    }

    public final long getFirstInstallTime() {
        return this.firstInstallTime;
    }

    public final String getPackageName() {
        String packageName = this.componentName.getPackageName();
        k.l(packageName, "componentName.packageName");
        return packageName;
    }

    public final UserHandle getUser() {
        return this.user;
    }

    public final int getUserId() {
        return this.user.semGetIdentifier();
    }

    public int hashCode() {
        return Arrays.hashCode(new Object[]{this.componentName, this.user});
    }

    public final boolean isSuspended() {
        return this.isSuspended;
    }

    public final void setSuspended(boolean z2) {
        this.isSuspended = z2;
    }

    public String toString() {
        return this.componentName.flattenToShortString() + "#" + this.user;
    }

    public final String toStringWithoutUserInfo() {
        String strFlattenToShortString = this.componentName.flattenToShortString();
        k.l(strFlattenToShortString, "componentName.flattenToShortString()");
        return strFlattenToShortString;
    }

    public final void updateSuspendState(Context context) {
        k.m(context, "context");
        try {
            this.isSuspended = (((LauncherApps) context.getSystemService(LauncherApps.class)).getApplicationInfo(this.componentName.getPackageName(), 0, this.user).flags & 1073741824) != 0;
        } catch (PackageManager.NameNotFoundException unused) {
        }
    }

    public final boolean equalsTo(ComponentName componentName, UserHandle userHandle) {
        k.m(userHandle, "userHandle");
        return k.d(this.componentName, componentName) && k.d(this.user, userHandle);
    }

    public final boolean equalsTo(String str, int i6) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        return k.d(this.componentName.getPackageName(), str) && getUserId() == i6;
    }

    public /* synthetic */ ComponentKey(ComponentName componentName, UserHandle userHandle, long j10, boolean z2, int i6, f fVar) {
        this(componentName, userHandle, j10, (i6 & 8) != 0 ? false : z2);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public ComponentKey(String str, int i6) {
        k.m(str, "component");
        ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(str);
        this(componentNameUnflattenFromString == null ? new ComponentName("", "") : componentNameUnflattenFromString, UserHandleWrapper.INSTANCE.getUserHandle(i6));
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public ComponentKey(String str, UserHandle userHandle) {
        k.m(str, "component");
        k.m(userHandle, "user");
        ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(str);
        this(componentNameUnflattenFromString == null ? new ComponentName("", "") : componentNameUnflattenFromString, userHandle);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public ComponentKey(ComponentName componentName, UserHandle userHandle) {
        this(componentName, userHandle, 0L, false, 8, null);
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        k.m(userHandle, "user");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public ComponentKey(ComponentName componentName, int i6) {
        this(componentName, UserHandleWrapper.INSTANCE.getUserHandle(i6));
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
    }
}
