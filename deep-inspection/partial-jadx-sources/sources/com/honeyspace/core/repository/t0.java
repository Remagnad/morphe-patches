package com.honeyspace.core.repository;

import android.content.ComponentName;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.os.CancellationSignal;
import android.os.UserHandle;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import java.io.PrintWriter;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.SharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class t0 implements IconSource {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final v8.i0 f6142a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SharedFlow f6143b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final SharedFlow f6144c;

    @Inject
    public t0(v8.i0 i0Var) {
        gi.k.m(i0Var, "iconCache");
        this.f6142a = i0Var;
        this.f6143b = i0Var.f24312s;
        this.f6144c = i0Var.f24314u;
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final void addLiveIconClearCallBack(um.a aVar) {
        this.f6142a.f24317y = aVar;
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final Object clearIconCacheAndDB(String str, Continuation continuation) {
        Object objP = this.f6142a.p(str, continuation);
        return objP == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objP : mm.n.f17980a;
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final void clearPackageIcons() {
        v8.i0 i0Var = this.f6142a;
        synchronized (i0Var.f24308o) {
            i0Var.f24308o.entrySet().removeIf(new u4.o0(15, j8.j0.f15015l));
        }
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final void dump(PrintWriter printWriter) {
        List listW0;
        gi.k.m(printWriter, "writer");
        v8.i0 i0Var = this.f6142a;
        i0Var.getClass();
        synchronized (i0Var.f24308o) {
            listW0 = nm.m.W0(i0Var.f24308o.keySet());
        }
        printWriter.println();
        printWriter.println("Icon Cache");
        Iterator it = listW0.iterator();
        while (it.hasNext()) {
            printWriter.println("    " + ((ComponentKey) it.next()));
        }
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final Object getAppIconAndLabel(ComponentKey componentKey, Continuation continuation) {
        return getAppIconAndLabel(componentKey, false, continuation);
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final Bitmap getDefaultIcon() {
        return (Bitmap) this.f6142a.w.getValue();
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final SharedFlow getIconCacheReset() {
        return this.f6143b;
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final SharedFlow getIconCacheResetForTaskbar() {
        return this.f6144c;
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final ComponentKey getPackageKey(String str, UserHandle userHandle) {
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        gi.k.m(userHandle, "userHandle");
        return new ComponentKey(new ComponentName(str, str.concat(".")), userHandle);
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final Object getRecentlyInstalledItem(long j10, int i6, Continuation continuation) {
        w8.o oVarS = this.f6142a.f24301h.s();
        oVarS.getClass();
        f3.l0 l0VarY = f3.l0.Y(2, "SELECT * FROM Icon WHERE last_Updated > ? ORDER BY last_Updated DESC LIMIT ?");
        l0VarY.x(1, j10);
        l0VarY.x(2, i6);
        return gi.k.v(oVarS.f24877a, new CancellationSignal(), new w8.l(oVarS, l0VarY, 1), continuation);
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final boolean needToClearIconCache(boolean z2) {
        v8.i0 i0Var = this.f6142a;
        boolean z3 = i0Var.u().getBoolean("minimal_battery_changed_history", false);
        boolean z9 = true;
        boolean z10 = i0Var.r() == i0Var.u().getBoolean("dark_mode_icon_enabled", i0Var.r());
        boolean z11 = i0Var.u().getBoolean("color_theme_changed_history", false);
        if (!z3 && z10 && !z11) {
            z9 = false;
        }
        SharedPreferences.Editor editorEdit = i0Var.u().edit();
        if (z2) {
            editorEdit.putBoolean("minimal_battery_changed_history", false);
        }
        editorEdit.putBoolean("dark_mode_icon_enabled", i0Var.r());
        editorEdit.putBoolean("color_theme_changed_history", false);
        editorEdit.apply();
        LogTagBuildersKt.info(i0Var, "needToClearIconCache[isCreated: " + z2 + "]: " + z3 + " | " + z10 + " | " + z11);
        return z9;
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final void reload(String str) {
        gi.k.m(str, "reason");
        v8.i0 i0Var = this.f6142a;
        i0Var.getClass();
        BuildersKt__Builders_commonKt.launch$default(i0Var.f24302i, null, null, new v8.z(i0Var, str, null), 3, null);
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final void runValidation() {
        v8.i0 i0Var = this.f6142a;
        Job job = i0Var.f24316x;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        i0Var.f24316x = BuildersKt__Builders_commonKt.launch$default(i0Var.f24302i, i0Var.f24303j, null, new v8.f0(i0Var, null), 2, null);
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final Object getAppIconAndLabel(ComponentKey componentKey, boolean z2, boolean z3, Continuation continuation) {
        return this.f6142a.s(componentKey, z2, z3, continuation);
    }

    @Override // com.honeyspace.sdk.source.IconSource
    public final Object getAppIconAndLabel(ComponentKey componentKey, boolean z2, Continuation continuation) {
        return this.f6142a.s(componentKey, z2, false, continuation);
    }
}
