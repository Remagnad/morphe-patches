package com.honeyspace.sdk.source.entity;

import android.os.UserHandle;
import com.honeyspace.common.constants.ParserConstants;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class PackageKey {
    private final String packageName;
    private final UserHandle user;

    public PackageKey(String str, UserHandle userHandle) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        k.m(userHandle, "user");
        this.packageName = str;
        this.user = userHandle;
    }

    public static /* synthetic */ PackageKey copy$default(PackageKey packageKey, String str, UserHandle userHandle, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = packageKey.packageName;
        }
        if ((i6 & 2) != 0) {
            userHandle = packageKey.user;
        }
        return packageKey.copy(str, userHandle);
    }

    public final String component1() {
        return this.packageName;
    }

    public final UserHandle component2() {
        return this.user;
    }

    public final PackageKey copy(String str, UserHandle userHandle) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        k.m(userHandle, "user");
        return new PackageKey(str, userHandle);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof PackageKey)) {
            return false;
        }
        PackageKey packageKey = (PackageKey) obj;
        return k.d(this.packageName, packageKey.packageName) && k.d(this.user, packageKey.user);
    }

    public final String getPackageName() {
        return this.packageName;
    }

    public final UserHandle getUser() {
        return this.user;
    }

    public int hashCode() {
        return this.user.hashCode() + (this.packageName.hashCode() * 31);
    }

    public String toString() {
        return "PackageKey(packageName=" + this.packageName + ", user=" + this.user + ")";
    }
}
