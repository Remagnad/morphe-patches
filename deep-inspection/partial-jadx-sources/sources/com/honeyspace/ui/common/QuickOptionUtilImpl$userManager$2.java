package com.honeyspace.ui.common;

import android.os.UserManager;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionUtilImpl$userManager$2 extends k implements um.a {
    final /* synthetic */ QuickOptionUtilImpl this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public QuickOptionUtilImpl$userManager$2(QuickOptionUtilImpl quickOptionUtilImpl) {
        super(0);
        this.this$0 = quickOptionUtilImpl;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final UserManager mo181invoke() {
        return (UserManager) this.this$0.context.getSystemService(UserManager.class);
    }
}
