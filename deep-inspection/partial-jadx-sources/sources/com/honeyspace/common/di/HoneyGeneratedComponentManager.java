package com.honeyspace.common.di;

import kotlin.coroutines.Continuation;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public interface HoneyGeneratedComponentManager<T> {

    public static final class DefaultImpls {
        public static /* synthetic */ Object generatedComponent$default(HoneyGeneratedComponentManager honeyGeneratedComponentManager, int i6, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: generatedComponent");
            }
            if ((i10 & 1) != 0) {
                i6 = 0;
            }
            return honeyGeneratedComponentManager.generatedComponent(i6);
        }

        public static /* synthetic */ Object rebuildComponent$default(HoneyGeneratedComponentManager honeyGeneratedComponentManager, int i6, Continuation continuation, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: rebuildComponent");
            }
            if ((i10 & 1) != 0) {
                i6 = 0;
            }
            return honeyGeneratedComponentManager.rebuildComponent(i6, continuation);
        }
    }

    T generatedComponent(int i6);

    StateFlow<HoneySpaceComponentVersion> getVersionState();

    Object rebuildComponent(int i6, Continuation<? super n> continuation);
}
