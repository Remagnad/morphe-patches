package com.honeyspace.sdk.source;

import com.honeyspace.sdk.source.entity.PackageKey;
import java.util.List;
import kotlinx.coroutines.flow.Flow;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public interface GamePackageSource {
    public static final Companion Companion = Companion.$$INSTANCE;
    public static final int HIDDEN_OFF = 2;
    public static final int HIDDEN_ON = 1;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();
        public static final int HIDDEN_OFF = 2;
        public static final int HIDDEN_ON = 1;

        private Companion() {
        }
    }

    List<PackageKey> getGameAppList();

    Flow<n> getGamePackageEvent();

    void initGameObserver();
}
