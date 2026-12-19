package com.honeyspace.ui.common.model;

import android.content.Context;
import com.honeyspace.common.omc.OpenMarketCustomizationOperator;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.DenyIconDataSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.ui.common.InstallSessionHelper;
import com.honeyspace.ui.common.pai.AutoInstallsLayout;
import dagger.MembersInjector;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class AppItemCreator_MembersInjector implements MembersInjector<AppItemCreator> {
    private final Provider<AutoInstallsLayout> autoInstallsLayoutProvider;
    private final Provider<ContainerDataRetriever> containerDataRetrieverProvider;
    private final Provider<Context> contextProvider;
    private final Provider<CoroutineDispatcher> defaultDispatcherProvider;
    private final Provider<DenyIconDataSource> denyIconDataSourceProvider;
    private final Provider<HoneyDataSource> honeyDataSourceProvider;
    private final Provider<HoneySystemSource> honeySystemSourceProvider;
    private final Provider<IconItemDataCreator> iconItemDataCreatorProvider;
    private final Provider<InstallSessionHelper> installSessionHelperProvider;
    private final Provider<OpenMarketCustomizationOperator> omcOperatorProvider;
    private final Provider<CoroutineScope> scopeProvider;

    public AppItemCreator_MembersInjector(Provider<IconItemDataCreator> provider, Provider<OpenMarketCustomizationOperator> provider2, Provider<AutoInstallsLayout> provider3, Provider<HoneySystemSource> provider4, Provider<HoneyDataSource> provider5, Provider<InstallSessionHelper> provider6, Provider<ContainerDataRetriever> provider7, Provider<DenyIconDataSource> provider8, Provider<Context> provider9, Provider<CoroutineScope> provider10, Provider<CoroutineDispatcher> provider11) {
        this.iconItemDataCreatorProvider = provider;
        this.omcOperatorProvider = provider2;
        this.autoInstallsLayoutProvider = provider3;
        this.honeySystemSourceProvider = provider4;
        this.honeyDataSourceProvider = provider5;
        this.installSessionHelperProvider = provider6;
        this.containerDataRetrieverProvider = provider7;
        this.denyIconDataSourceProvider = provider8;
        this.contextProvider = provider9;
        this.scopeProvider = provider10;
        this.defaultDispatcherProvider = provider11;
    }

    public static MembersInjector<AppItemCreator> create(Provider<IconItemDataCreator> provider, Provider<OpenMarketCustomizationOperator> provider2, Provider<AutoInstallsLayout> provider3, Provider<HoneySystemSource> provider4, Provider<HoneyDataSource> provider5, Provider<InstallSessionHelper> provider6, Provider<ContainerDataRetriever> provider7, Provider<DenyIconDataSource> provider8, Provider<Context> provider9, Provider<CoroutineScope> provider10, Provider<CoroutineDispatcher> provider11) {
        return new AppItemCreator_MembersInjector(provider, provider2, provider3, provider4, provider5, provider6, provider7, provider8, provider9, provider10, provider11);
    }

    public static void injectAutoInstallsLayout(AppItemCreator appItemCreator, AutoInstallsLayout autoInstallsLayout) {
        appItemCreator.autoInstallsLayout = autoInstallsLayout;
    }

    public static void injectContainerDataRetriever(AppItemCreator appItemCreator, ContainerDataRetriever containerDataRetriever) {
        appItemCreator.containerDataRetriever = containerDataRetriever;
    }

    public static void injectContext(AppItemCreator appItemCreator, Context context) {
        appItemCreator.context = context;
    }

    public static void injectDefaultDispatcher(AppItemCreator appItemCreator, CoroutineDispatcher coroutineDispatcher) {
        appItemCreator.defaultDispatcher = coroutineDispatcher;
    }

    public static void injectDenyIconDataSource(AppItemCreator appItemCreator, DenyIconDataSource denyIconDataSource) {
        appItemCreator.denyIconDataSource = denyIconDataSource;
    }

    public static void injectHoneyDataSource(AppItemCreator appItemCreator, HoneyDataSource honeyDataSource) {
        appItemCreator.honeyDataSource = honeyDataSource;
    }

    public static void injectHoneySystemSource(AppItemCreator appItemCreator, HoneySystemSource honeySystemSource) {
        appItemCreator.honeySystemSource = honeySystemSource;
    }

    public static void injectIconItemDataCreator(AppItemCreator appItemCreator, IconItemDataCreator iconItemDataCreator) {
        appItemCreator.iconItemDataCreator = iconItemDataCreator;
    }

    public static void injectInstallSessionHelper(AppItemCreator appItemCreator, InstallSessionHelper installSessionHelper) {
        appItemCreator.installSessionHelper = installSessionHelper;
    }

    public static void injectOmcOperator(AppItemCreator appItemCreator, OpenMarketCustomizationOperator openMarketCustomizationOperator) {
        appItemCreator.omcOperator = openMarketCustomizationOperator;
    }

    public static void injectScope(AppItemCreator appItemCreator, CoroutineScope coroutineScope) {
        appItemCreator.scope = coroutineScope;
    }

    @Override // dagger.MembersInjector
    public void injectMembers(AppItemCreator appItemCreator) {
        injectIconItemDataCreator(appItemCreator, this.iconItemDataCreatorProvider.get());
        injectOmcOperator(appItemCreator, this.omcOperatorProvider.get());
        injectAutoInstallsLayout(appItemCreator, this.autoInstallsLayoutProvider.get());
        injectHoneySystemSource(appItemCreator, this.honeySystemSourceProvider.get());
        injectHoneyDataSource(appItemCreator, this.honeyDataSourceProvider.get());
        injectInstallSessionHelper(appItemCreator, this.installSessionHelperProvider.get());
        injectContainerDataRetriever(appItemCreator, this.containerDataRetrieverProvider.get());
        injectDenyIconDataSource(appItemCreator, this.denyIconDataSourceProvider.get());
        injectContext(appItemCreator, this.contextProvider.get());
        injectScope(appItemCreator, this.scopeProvider.get());
        injectDefaultDispatcher(appItemCreator, this.defaultDispatcherProvider.get());
    }
}
