package com.samsung.android.rubin.sdk.module.state;

import android.content.Context;
import cn.n;
import com.samsung.android.rubin.sdk.common.AppVersion;
import com.samsung.android.rubin.sdk.common.AppVersionKt;
import com.samsung.android.rubin.sdk.common.RunestoneModule;
import com.samsung.android.rubin.sdk.module.state.provider.RunestoneStateModule;
import com.samsung.android.rubin.sdk.module.state.provider.RunestoneStateModuleKt;
import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.k;
import nm.j;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneStateApi$runestoneStateModule$2 extends k implements a {
    final /* synthetic */ RunestoneStateApi this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneStateApi$runestoneStateModule$2(RunestoneStateApi runestoneStateApi) {
        super(0);
        this.this$0 = runestoneStateApi;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final RunestoneStateModule mo181invoke() {
        Object next;
        Constructor<?>[] constructors;
        Constructor constructor;
        List<Class<? extends RunestoneStateModule>> runestoneStateModules = RunestoneStateModuleKt.getRunestoneStateModules();
        String strI = com.honeyspace.ui.common.parser.a.i((Context) this.this$0.getInjectCtx().mo181invoke());
        Object[] objArrCopyOf = Arrays.copyOf(new Object[0], 0);
        AppVersion appVersion = new AppVersion(strI);
        ArrayList arrayList = new ArrayList(n.u0(runestoneStateModules, 10));
        Iterator<T> it = runestoneStateModules.iterator();
        while (it.hasNext()) {
            Class cls = (Class) it.next();
            AppVersion runestoneVersion = AppVersionKt.getRunestoneVersion(cls);
            if (runestoneVersion == null) {
                runestoneVersion = AppVersionKt.getUNKNOWN_VERSION();
            }
            arrayList.add(new RunestoneModule(cls, runestoneVersion));
        }
        ArrayList arrayList2 = new ArrayList();
        Iterator it2 = arrayList.iterator();
        while (true) {
            if (!it2.hasNext()) {
                break;
            }
            Object next2 = it2.next();
            if (((RunestoneModule) next2).getVersion().compareTo(appVersion) <= 0) {
                arrayList2.add(next2);
            }
        }
        Iterator it3 = arrayList2.iterator();
        if (it3.hasNext()) {
            next = it3.next();
            if (it3.hasNext()) {
                AppVersion version = ((RunestoneModule) next).getVersion();
                do {
                    Object next3 = it3.next();
                    AppVersion version2 = ((RunestoneModule) next3).getVersion();
                    if (version.compareTo(version2) < 0) {
                        next = next3;
                        version = version2;
                    }
                } while (it3.hasNext());
            }
        } else {
            next = null;
        }
        RunestoneModule runestoneModule = (RunestoneModule) next;
        Class<?> clazz = runestoneModule != null ? runestoneModule.getClazz() : null;
        Object objNewInstance = (clazz == null || (constructors = clazz.getConstructors()) == null || (constructor = (Constructor) j.f1(constructors)) == null) ? null : constructor.newInstance(Arrays.copyOf(objArrCopyOf, objArrCopyOf.length));
        return (RunestoneStateModule) (objNewInstance != null ? objNewInstance instanceof RunestoneStateModule : true ? objNewInstance : null);
    }
}
