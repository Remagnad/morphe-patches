package com.honeyspace.common.di;

import com.honeyspace.sdk.source.PreferenceDataSource;
import dagger.BindsInstance;

/* JADX INFO: loaded from: classes.dex */
@HoneySpaceScoped
public interface HoneySpaceComponent {

    public interface Builder {
        HoneySpaceComponent build();

        Builder setSpaceInfo(@BindsInstance HoneySpaceInfo honeySpaceInfo);

        Builder setSpacePreferences(@BindsInstance PreferenceDataSource preferenceDataSource);
    }
}
