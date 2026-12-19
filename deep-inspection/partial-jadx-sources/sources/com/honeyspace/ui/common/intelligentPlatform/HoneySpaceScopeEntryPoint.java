package com.honeyspace.ui.common.intelligentPlatform;

import com.honeyspace.sdk.HoneySharedData;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public interface HoneySpaceScopeEntryPoint {
    HoneySharedData getHoneySharedData();

    CoroutineScope getHoneySpaceScope();
}
