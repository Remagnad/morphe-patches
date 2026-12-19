package com.honeyspace.ui.common.quickoption;

import com.honeyspace.sdk.quickoption.DeepShortcut;
import dagger.Binds;
import dagger.Module;

/* JADX INFO: loaded from: classes2.dex */
@Module
public abstract class DeepShortcutModule {
    @Binds
    public abstract DeepShortcut binds(DeepShortcutImpl deepShortcutImpl);
}
