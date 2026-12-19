package com.honeyspace.search.ui.setting;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.os.Bundle;
import android.view.LayoutInflater;
import androidx.lifecycle.ViewModelProvider;
import androidx.preference.PreferenceFragmentCompat;
import ca.g;
import ca.m;
import com.honeyspace.sdk.HoneySystemSource;
import dagger.hilt.android.flags.FragmentGetContextFix;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.FragmentComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import dagger.hilt.internal.Preconditions;
import dagger.hilt.internal.UnsafeCasts;
import f9.k2;
import f9.p1;
import gl.l;
import gl.t;

/* JADX INFO: loaded from: classes.dex */
public abstract class Hilt_CategoryPreferenceFragment extends PreferenceFragmentCompat implements GeneratedComponentManagerHolder {
    public final Object A = new Object();
    public boolean B = false;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public ContextWrapper f6366x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f6367y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public volatile FragmentComponentManager f6368z;

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f6368z == null) {
            synchronized (this.A) {
                if (this.f6368z == null) {
                    this.f6368z = new FragmentComponentManager(this);
                }
            }
        }
        return this.f6368z;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f6368z == null) {
            synchronized (this.A) {
                if (this.f6368z == null) {
                    this.f6368z = new FragmentComponentManager(this);
                }
            }
        }
        return this.f6368z.generatedComponent();
    }

    @Override // androidx.fragment.app.Fragment
    public final Context getContext() {
        if (super.getContext() == null && !this.f6367y) {
            return null;
        }
        o();
        return this.f6366x;
    }

    @Override // androidx.fragment.app.Fragment, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getFragmentFactory(this, super.getDefaultViewModelProviderFactory());
    }

    public final void o() {
        if (this.f6366x == null) {
            this.f6366x = FragmentComponentManager.createContextWrapper(super.getContext(), this);
            this.f6367y = FragmentGetContextFix.isFragmentGetContextFixDisabled(super.getContext());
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
        g gVar = (g) generatedComponent();
        CategoryPreferenceFragment categoryPreferenceFragment = (CategoryPreferenceFragment) UnsafeCasts.unsafeCast(this);
        t tVar = ((l) gVar).f12294a;
        categoryPreferenceFragment.searchableManager = (p1) tVar.f12535u0.get();
        categoryPreferenceFragment.honeySystemSource = (HoneySystemSource) tVar.E.get();
        categoryPreferenceFragment.sharedPreferenceManager = (k2) tVar.f12491j0.get();
        categoryPreferenceFragment.searchBranchManager = (m) tVar.I2.get();
    }

    @Override // androidx.fragment.app.Fragment
    public final void onAttach(Activity activity) {
        super.onAttach(activity);
        ContextWrapper contextWrapper = this.f6366x;
        Preconditions.checkState(contextWrapper == null || FragmentComponentManager.findActivity(contextWrapper) == activity, "onAttach called multiple times with different Context! Hilt Fragments should not be retained.", new Object[0]);
        o();
        p();
    }
}
