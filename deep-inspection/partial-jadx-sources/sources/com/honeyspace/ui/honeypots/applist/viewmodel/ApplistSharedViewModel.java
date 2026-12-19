package com.honeyspace.ui.honeypots.applist.viewmodel;

import androidx.lifecycle.ViewModel;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.DeviceStatusSource;
import java.util.ArrayList;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class ApplistSharedViewModel extends ViewModel {

    @Inject
    public DeviceStatusSource deviceStatusSource;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f6628h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f6629i;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f6639s;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Integer[] f6627e = {-1, -1};

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f6630j = "Personal";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public HoneyState f6631k = AppScreen.Normal.INSTANCE;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f6632l = -1;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f6633m = 4;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f6634n = 5;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList f6635o = new ArrayList();

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList f6636p = new ArrayList();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ArrayList f6637q = new ArrayList();

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f6638r = true;

    @Inject
    public ApplistSharedViewModel() {
    }

    public final void clear() {
        this.f6635o.clear();
        this.f6636p.clear();
        this.f6637q.clear();
        this.f6629i = false;
        this.f6630j = "Personal";
    }
}
