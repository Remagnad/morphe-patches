package com.honeyspace.gesture.repository;

import com.honeyspace.common.utils.UserUnlockSource;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class UserUnlockRepository {
    private final UserUnlockSource userUnlockSource;

    @Inject
    public UserUnlockRepository(UserUnlockSource userUnlockSource) {
        k.m(userUnlockSource, "userUnlockSource");
        this.userUnlockSource = userUnlockSource;
    }

    public final boolean getUserUnlocked() {
        return this.userUnlockSource.getUserUnlocked().getValue().booleanValue();
    }
}
