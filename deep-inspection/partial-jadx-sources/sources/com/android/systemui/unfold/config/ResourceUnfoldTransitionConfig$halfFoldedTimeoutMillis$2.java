package com.android.systemui.unfold.config;

import android.content.res.Resources;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class ResourceUnfoldTransitionConfig$halfFoldedTimeoutMillis$2 extends k implements a {
    public static final ResourceUnfoldTransitionConfig$halfFoldedTimeoutMillis$2 INSTANCE = new ResourceUnfoldTransitionConfig$halfFoldedTimeoutMillis$2();

    public ResourceUnfoldTransitionConfig$halfFoldedTimeoutMillis$2() {
        super(0);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        return Integer.valueOf(Resources.getSystem().getInteger(Resources.getSystem().getIdentifier("config_unfoldTransitionHalfFoldedTimeout", "integer", "android")));
    }
}
