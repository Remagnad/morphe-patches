package com.honeyspace.sdk;

import android.content.Intent;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ActivityResultInfo {
    public static final Companion Companion = new Companion(null);
    public static final int DEFAULT_REQUEST_CODE = -1;
    public static final int REQUEST_APP_LOCK = 125;
    public static final int REQUEST_BIND_APPWIDGET = 11;
    public static final int REQUEST_BIND_PENDING_APPWIDGET = 12;
    public static final int REQUEST_CREATE_APPWIDGET = 5;
    public static final int REQUEST_CREATE_SHORTCUT_HOTSEAT = 3;
    public static final int REQUEST_CREATE_SHORTCUT_OPEN_FOLDER = 2;
    public static final int REQUEST_CREATE_SHORTCUT_WORKSPACE = 1;
    public static final int REQUEST_CREATE_STACKED_WIDGET = 15;
    public static final int REQUEST_DELETE_FOLDER = 126;
    public static final int REQUEST_FOLDER_LOCK = 122;
    public static final int REQUEST_FOLDER_UNLOCK = 123;
    public static final int REQUEST_OPEN_LOCKED_FOLDER = 124;
    public static final int REQUEST_PICK_WALLPAPER = 10;
    public static final int REQUEST_RECONFIGURE_APPWIDGET = 13;
    private final Intent data;
    private final int requestCode;
    private final int resultCode;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final boolean isFolderLockCode(int i6) {
            switch (i6) {
                case 122:
                case 123:
                case 124:
                case 125:
                case 126:
                    return true;
                default:
                    return false;
            }
        }
    }

    public ActivityResultInfo(int i6, int i10, Intent intent) {
        this.requestCode = i6;
        this.resultCode = i10;
        this.data = intent;
    }

    public static /* synthetic */ ActivityResultInfo copy$default(ActivityResultInfo activityResultInfo, int i6, int i10, Intent intent, int i11, Object obj) {
        if ((i11 & 1) != 0) {
            i6 = activityResultInfo.requestCode;
        }
        if ((i11 & 2) != 0) {
            i10 = activityResultInfo.resultCode;
        }
        if ((i11 & 4) != 0) {
            intent = activityResultInfo.data;
        }
        return activityResultInfo.copy(i6, i10, intent);
    }

    public final int component1() {
        return this.requestCode;
    }

    public final int component2() {
        return this.resultCode;
    }

    public final Intent component3() {
        return this.data;
    }

    public final ActivityResultInfo copy(int i6, int i10, Intent intent) {
        return new ActivityResultInfo(i6, i10, intent);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ActivityResultInfo)) {
            return false;
        }
        ActivityResultInfo activityResultInfo = (ActivityResultInfo) obj;
        return this.requestCode == activityResultInfo.requestCode && this.resultCode == activityResultInfo.resultCode && k.d(this.data, activityResultInfo.data);
    }

    public final Intent getData() {
        return this.data;
    }

    public final int getRequestCode() {
        return this.requestCode;
    }

    public final int getResultCode() {
        return this.resultCode;
    }

    public int hashCode() {
        int iE = e.e(this.resultCode, Integer.hashCode(this.requestCode) * 31, 31);
        Intent intent = this.data;
        return iE + (intent == null ? 0 : intent.hashCode());
    }

    public String toString() {
        int i6 = this.requestCode;
        int i10 = this.resultCode;
        Intent intent = this.data;
        StringBuilder sbS = android.support.v4.media.e.s("ActivityResultInfo(requestCode=", i6, ", resultCode=", i10, ", data=");
        sbS.append(intent);
        sbS.append(")");
        return sbS.toString();
    }
}
