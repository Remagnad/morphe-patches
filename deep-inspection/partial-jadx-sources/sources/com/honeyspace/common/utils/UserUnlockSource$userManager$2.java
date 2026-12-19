package com.honeyspace.common.utils;

import android.os.UserManager;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class UserUnlockSource$userManager$2 extends k implements um.a {
    final /* synthetic */ UserUnlockSource this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public UserUnlockSource$userManager$2(UserUnlockSource userUnlockSource) {
        super(0);
        this.this$0 = userUnlockSource;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final UserManager mo181invoke() {
        return (UserManager) this.this$0.context.getSystemService(UserManager.class);
    }
}
