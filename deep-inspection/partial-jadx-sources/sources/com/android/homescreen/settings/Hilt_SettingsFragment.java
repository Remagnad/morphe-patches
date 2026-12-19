package com.android.homescreen.settings;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.os.Bundle;
import android.view.LayoutInflater;
import androidx.lifecycle.ViewModelProvider;
import androidx.preference.PreferenceFragmentCompat;
import com.honeyspace.common.di.CoroutineModule_ProvideIoDispatcherFactory;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import dagger.hilt.android.flags.FragmentGetContextFix;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.FragmentComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import dagger.hilt.internal.Preconditions;
import dagger.hilt.internal.UnsafeCasts;
import gl.l;
import gl.t;
import q4.c1;

/* JADX INFO: loaded from: classes.dex */
public abstract class Hilt_SettingsFragment extends PreferenceFragmentCompat implements GeneratedComponentManagerHolder {
    public final Object A = new Object();
    public boolean B = false;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public ContextWrapper f4781x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f4782y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public volatile FragmentComponentManager f4783z;

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f4783z == null) {
            synchronized (this.A) {
                if (this.f4783z == null) {
                    this.f4783z = new FragmentComponentManager(this);
                }
            }
        }
        return this.f4783z;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f4783z == null) {
            synchronized (this.A) {
                if (this.f4783z == null) {
                    this.f4783z = new FragmentComponentManager(this);
                }
            }
        }
        return this.f4783z.generatedComponent();
    }

    @Override // androidx.fragment.app.Fragment
    public final Context getContext() {
        if (super.getContext() == null && !this.f4782y) {
            return null;
        }
        o();
        return this.f4781x;
    }

    @Override // androidx.fragment.app.Fragment, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getFragmentFactory(this, super.getDefaultViewModelProviderFactory());
    }

    public final void o() {
        if (this.f4781x == null) {
            this.f4781x = FragmentComponentManager.createContextWrapper(super.getContext(), this);
            this.f4782y = FragmentGetContextFix.isFragmentGetContextFixDisabled(super.getContext());
        }
    }

    @Override // androidx.fragment.app.Fragment
    public final void onAttach(Context context) {
        super.onAttach(context);
        o();
        p();
    }

    @Override // androidx.fragment.app.Fragment
    public final LayoutInflater onGetLayoutInflater(Bundle bundle) {
        LayoutInflater layoutInflaterOnGetLayoutInflater = super.onGetLayoutInflater(bundle);
        return layoutInflaterOnGetLayoutInflater.cloneInContext(FragmentComponentManager.createContextWrapper(layoutInflaterOnGetLayoutInflater, this));
    }

    public final void p() {
        if (this.B) {
            return;
        }
        this.B = true;
        c1 c1Var = (c1) generatedComponent();
        SettingsFragment settingsFragment = (SettingsFragment) UnsafeCasts.unsafeCast(this);
        t tVar = ((l) c1Var).f12294a;
        settingsFragment.commonSettingsDataSource = (CommonSettingsDataSource) tVar.f12542x.get();
        settingsFragment.generatedComponentManager = (HoneyGeneratedComponentManager) tVar.f12537v.get();
        settingsFragment.ioDispatcher = CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c);
        settingsFragment.globalSettingsDataSource = (GlobalSettingsDataSource) tVar.f12522r.get();
        settingsFragment.deviceStatusSource = (DeviceStatusSource) tVar.w.get();
        settingsFragment.saLogging = (SALogging) tVar.f12462c0.get();
    }

    @Override // androidx.fragment.app.Fragment
    public final void onAttach(Activity activity) {
        super.onAttach(activity);
        ContextWrapper contextWrapper = this.f4781x;
        Preconditions.checkState(contextWrapper == null || FragmentComponentManager.findActivity(contextWrapper) == activity, "onAttach called multiple times with different Context! Hilt Fragments should not be retained.", new Object[0]);
        o();
        p();
    }
}
