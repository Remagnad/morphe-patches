package cc;

import android.content.Context;
import android.view.View;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneySharedData;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HoneySharedData f4495a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SALogging f4496b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Context f4497c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CoroutineScope f4498d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Job f4499e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Job f4500f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f4501g;

    @Inject
    public c(HoneySharedData honeySharedData, SALogging sALogging, @ApplicationContext Context context, CoroutineScope coroutineScope) {
        k.m(honeySharedData, "honeySharedData");
        k.m(sALogging, "saLogging");
        k.m(context, "context");
        k.m(coroutineScope, "honeySpaceScope");
        this.f4495a = honeySharedData;
        this.f4496b = sALogging;
        this.f4497c = context;
        this.f4498d = coroutineScope;
    }

    public final Job a(View view, long j10) {
        return BuildersKt__Builders_commonKt.launch$default(this.f4498d, null, null, new a(j10, this, view, null), 3, null);
    }

    public final Job b(View view, PanelState panelState) {
        k.m(panelState, "state");
        return BuildersKt__Builders_commonKt.launch$default(this.f4498d, null, null, new b(0L, this, view, panelState, null), 3, null);
    }
}
