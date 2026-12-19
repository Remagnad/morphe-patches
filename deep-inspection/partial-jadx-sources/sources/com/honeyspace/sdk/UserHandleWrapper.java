package com.honeyspace.sdk;

import android.os.UserHandle;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class UserHandleWrapper {
    public static final UserHandleWrapper INSTANCE = new UserHandleWrapper();

    private UserHandleWrapper() {
    }

    public final int getIdentifier(UserHandle userHandle) {
        k.m(userHandle, "user");
        return userHandle.semGetIdentifier();
    }

    public final int getMyUserId() {
        return UserHandle.semGetMyUserId();
    }

    public final UserHandle getUserHandle(int i6) {
        UserHandle userHandleSemOf = UserHandle.semOf(i6);
        k.l(userHandleSemOf, "semOf(id)");
        return userHandleSemOf;
    }
}
