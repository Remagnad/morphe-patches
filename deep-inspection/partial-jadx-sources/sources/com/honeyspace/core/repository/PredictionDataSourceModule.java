package com.honeyspace.core.repository;

import com.honeyspace.sdk.source.PredictionDataSource;
import dagger.Binds;
import dagger.Module;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes.dex */
@Module
public abstract class PredictionDataSourceModule {
    @Singleton
    @Binds
    public abstract PredictionDataSource bindPredictionDataSource(PredictionDataSourceImpl predictionDataSourceImpl);
}
