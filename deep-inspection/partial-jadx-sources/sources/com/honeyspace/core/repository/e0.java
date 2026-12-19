package com.honeyspace.core.repository;

import android.util.Log;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.search.ui.setting.CategoryPreferenceFragment;
import java.util.Collections;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class e0 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f5913e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f5914h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f5915i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f5916j;

    public /* synthetic */ e0(Object obj, Object obj2, int i6, Object obj3) {
        this.f5913e = i6;
        this.f5914h = obj;
        this.f5915i = obj2;
        this.f5916j = obj3;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0021  */
    /* JADX WARN: Code duplicated, block: B:21:0x005a  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        d0 d0Var;
        Object def;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f5913e;
        Object obj2 = this.f5915i;
        Object obj3 = this.f5916j;
        Object obj4 = this.f5914h;
        switch (i6) {
            case 0:
                if (continuation instanceof d0) {
                    d0Var = (d0) continuation;
                    int i10 = d0Var.f5879h;
                    if ((i10 & Integer.MIN_VALUE) != 0) {
                        d0Var.f5879h = i10 - Integer.MIN_VALUE;
                    } else {
                        d0Var = new d0(this, continuation);
                    }
                } else {
                    d0Var = new d0(this, continuation);
                }
                Object obj5 = d0Var.f5878e;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i11 = d0Var.f5879h;
                if (i11 != 0) {
                    if (i11 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj5);
                    return nVar;
                }
                uh.a.l0(obj5);
                FlowCollector flowCollector = (FlowCollector) obj4;
                String str = (String) obj;
                if (str != null) {
                    SettingsKey.Data dataType = ((SettingsKey) obj3).getDataType();
                    ((g0) obj2).getClass();
                    def = g0.b(str, dataType);
                    if (def == null) {
                        def = ((SettingsKey) obj3).getDef();
                    }
                } else {
                    def = ((SettingsKey) obj3).getDef();
                }
                d0Var.f5879h = 1;
                return flowCollector.emit(def, d0Var) == coroutine_suspended ? coroutine_suspended : nVar;
            default:
                List<f9.c1> list = (List) obj;
                CategoryPreferenceFragment categoryPreferenceFragment = (CategoryPreferenceFragment) obj4;
                kotlin.jvm.internal.z zVar = (kotlin.jvm.internal.z) obj2;
                List list2 = (List) obj3;
                long jA = en.d.a();
                Collections.sort(list, categoryPreferenceFragment.F);
                for (f9.c1 c1Var : list) {
                    if (gi.k.d(c1Var.f10464a, "BRANCH")) {
                        zVar.f16619e = c1Var;
                    } else {
                        list2.add(c1Var);
                    }
                }
                long jA2 = en.e.a(jA);
                Log.i(categoryPreferenceFragment.C, "onCreatePreferences: getActiveSearchableList size=" + list.size() + " takes " + en.a.f(jA2));
                return nVar;
        }
    }
}
