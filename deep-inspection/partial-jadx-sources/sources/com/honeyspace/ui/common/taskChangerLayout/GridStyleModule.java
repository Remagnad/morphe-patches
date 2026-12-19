package com.honeyspace.ui.common.taskChangerLayout;

import dagger.Binds;
import dagger.Module;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes2.dex */
@Module
public abstract class GridStyleModule {
    @Singleton
    @Binds
    public abstract LayoutStyle bindGridStyle(GridStyle gridStyle);
}
