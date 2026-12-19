package com.honeyspace.common.utils;

import android.os.Process;
import android.os.UserHandle;
import com.honeyspace.sdk.UserHandleWrapper;
import com.samsung.android.knox.SemPersonaManager;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class PersonUtils {
    public static final PersonUtils INSTANCE = new PersonUtils();
    private static final int MAX_BBC_ID = 199;
    private static final int MIN_BBC_ID = 195;

    private PersonUtils() {
    }

    private final boolean isBBCContainer(int i6) {
        return MIN_BBC_ID <= i6 && i6 < 200;
    }

    private final boolean isSecureFolderId(int i6) {
        return SemPersonaManager.isSecureFolderId(i6);
    }

    public final boolean isWorkspaceUserId(UserHandle userHandle) {
        k.m(userHandle, "<this>");
        int identifier = UserHandleWrapper.INSTANCE.getIdentifier(userHandle);
        return (k.d(Process.myUserHandle(), userHandle) || isSecureFolderId(identifier) || isBBCContainer(identifier) || SemWrapper.INSTANCE.isDualAppId(identifier)) ? false : true;
    }
}
