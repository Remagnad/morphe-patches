package com.samsung.app.honeyspace.edge.appsedge.app.viewmodel;

import android.content.Context;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import pi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class AppsEdgeSettingViewModel extends ViewModel {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final MutableLiveData f7731e;

    @Inject
    public AppsEdgeSettingViewModel(@ApplicationContext Context context, k kVar) {
        gi.k.m(context, "context");
        gi.k.m(kVar, "settingUtils");
        this.f7731e = new MutableLiveData(Integer.valueOf(kVar.d(context, true)));
    }
}
