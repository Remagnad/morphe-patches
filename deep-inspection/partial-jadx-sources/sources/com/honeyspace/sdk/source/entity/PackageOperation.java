package com.honeyspace.sdk.source.entity;

import android.content.pm.LauncherActivityInfo;
import android.content.pm.ShortcutInfo;
import android.os.UserHandle;
import com.honeyspace.common.constants.ParserConstants;
import gi.k;
import java.util.List;
import kotlin.jvm.internal.f;
import nm.o;

/* JADX INFO: loaded from: classes.dex */
public abstract class PackageOperation {

    public static final class Added extends PackageOperation {
        private List<? extends LauncherActivityInfo> infoList;
        private final String packageName;
        private final UserHandle user;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Added(String str, UserHandle userHandle, List<? extends LauncherActivityInfo> list) {
            super(null);
            k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
            k.m(userHandle, "user");
            k.m(list, "infoList");
            this.packageName = str;
            this.user = userHandle;
            this.infoList = list;
        }

        public final List<LauncherActivityInfo> getInfoList() {
            return this.infoList;
        }

        public final String getPackageName() {
            return this.packageName;
        }

        @Override // com.honeyspace.sdk.source.entity.PackageOperation
        public UserHandle getUser() {
            return this.user;
        }

        public final void setInfoList(List<? extends LauncherActivityInfo> list) {
            k.m(list, "<set-?>");
            this.infoList = list;
        }
    }

    public static final class Changed extends PackageOperation {
        private List<? extends LauncherActivityInfo> infoList;
        private final String packageName;
        private final UserHandle user;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Changed(String str, UserHandle userHandle, List<? extends LauncherActivityInfo> list) {
            super(null);
            k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
            k.m(userHandle, "user");
            k.m(list, "infoList");
            this.packageName = str;
            this.user = userHandle;
            this.infoList = list;
        }

        public final List<LauncherActivityInfo> getInfoList() {
            return this.infoList;
        }

        public final String getPackageName() {
            return this.packageName;
        }

        @Override // com.honeyspace.sdk.source.entity.PackageOperation
        public UserHandle getUser() {
            return this.user;
        }

        public final void setInfoList(List<? extends LauncherActivityInfo> list) {
            k.m(list, "<set-?>");
            this.infoList = list;
        }
    }

    public static final class Removed extends PackageOperation {
        private final String packageName;
        private final UserHandle user;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Removed(String str, UserHandle userHandle) {
            super(null);
            k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
            k.m(userHandle, "user");
            this.packageName = str;
            this.user = userHandle;
        }

        public final String getPackageName() {
            return this.packageName;
        }

        @Override // com.honeyspace.sdk.source.entity.PackageOperation
        public UserHandle getUser() {
            return this.user;
        }
    }

    public static final class ShortcutChanged extends PackageOperation {
        private final String packageName;
        private final List<ShortcutInfo> shortcuts;
        private final UserHandle user;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public ShortcutChanged(String str, List<ShortcutInfo> list, UserHandle userHandle) {
            super(null);
            k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
            k.m(list, "shortcuts");
            k.m(userHandle, "user");
            this.packageName = str;
            this.shortcuts = list;
            this.user = userHandle;
        }

        public final String getPackageName() {
            return this.packageName;
        }

        public final List<ShortcutInfo> getShortcuts() {
            return this.shortcuts;
        }

        @Override // com.honeyspace.sdk.source.entity.PackageOperation
        public UserHandle getUser() {
            return this.user;
        }
    }

    public static final class Suspended extends PackageOperation {
        private final boolean isSuspend;
        private final String[] packageNames;
        private final UserHandle user;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Suspended(String[] strArr, UserHandle userHandle, boolean z2) {
            super(null);
            k.m(strArr, "packageNames");
            k.m(userHandle, "user");
            this.packageNames = strArr;
            this.user = userHandle;
            this.isSuspend = z2;
        }

        public final String[] getPackageNames() {
            return this.packageNames;
        }

        @Override // com.honeyspace.sdk.source.entity.PackageOperation
        public UserHandle getUser() {
            return this.user;
        }

        public final boolean isSuspend() {
            return this.isSuspend;
        }
    }

    public static final class Unavailable extends PackageOperation {
        private final String[] packageNames;
        private final String reason;
        private final boolean replacing;
        private final UserHandle user;

        public /* synthetic */ Unavailable(String[] strArr, UserHandle userHandle, boolean z2, String str, int i6, f fVar) {
            this(strArr, userHandle, z2, (i6 & 8) != 0 ? "" : str);
        }

        public final String[] getPackageNames() {
            return this.packageNames;
        }

        public final String getReason() {
            return this.reason;
        }

        public final boolean getReplacing() {
            return this.replacing;
        }

        @Override // com.honeyspace.sdk.source.entity.PackageOperation
        public UserHandle getUser() {
            return this.user;
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Unavailable(String[] strArr, UserHandle userHandle, boolean z2, String str) {
            super(null);
            k.m(str, "reason");
            this.packageNames = strArr;
            this.user = userHandle;
            this.replacing = z2;
            this.reason = str;
        }
    }

    private PackageOperation() {
    }

    public /* synthetic */ PackageOperation(f fVar) {
        this();
    }

    public abstract UserHandle getUser();

    public static final class Available extends PackageOperation {
        private List<? extends LauncherActivityInfo> infoList;
        private final String[] packageNames;
        private final String reason;
        private final boolean replacing;
        private final UserHandle user;

        public /* synthetic */ Available(String[] strArr, UserHandle userHandle, boolean z2, String str, List list, int i6, f fVar) {
            this(strArr, userHandle, z2, (i6 & 8) != 0 ? "" : str, (i6 & 16) != 0 ? o.f18313e : list);
        }

        public final List<LauncherActivityInfo> getInfoList() {
            return this.infoList;
        }

        public final String[] getPackageNames() {
            return this.packageNames;
        }

        public final String getReason() {
            return this.reason;
        }

        public final boolean getReplacing() {
            return this.replacing;
        }

        @Override // com.honeyspace.sdk.source.entity.PackageOperation
        public UserHandle getUser() {
            return this.user;
        }

        public final void setInfoList(List<? extends LauncherActivityInfo> list) {
            k.m(list, "<set-?>");
            this.infoList = list;
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Available(String[] strArr, UserHandle userHandle, boolean z2, String str, List<? extends LauncherActivityInfo> list) {
            super(null);
            k.m(str, "reason");
            k.m(list, "infoList");
            this.packageNames = strArr;
            this.user = userHandle;
            this.replacing = z2;
            this.reason = str;
            this.infoList = list;
        }
    }
}
