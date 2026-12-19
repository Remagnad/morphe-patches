package com.honeyspace.common.di;

import kotlinx.coroutines.CoroutineDispatcher;

/* JADX INFO: loaded from: classes.dex */
public interface DispatcherEntryPoint {
    CoroutineDispatcher getDefaultDispatcher();

    CoroutineDispatcher getIoDispatcher();

    CoroutineDispatcher getMainDispatcher();
}
