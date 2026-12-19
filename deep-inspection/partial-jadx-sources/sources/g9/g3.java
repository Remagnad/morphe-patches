package g9;

import android.content.Context;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class g3 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f9.k2 f11763k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f11764l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g3(f9.k2 k2Var, String str) {
        super("SUGGESTED_TIPCARD", str);
        gi.k.m(k2Var, "tipCardDataManager");
        gi.k.m(str, "keyword");
        this.f11763k = k2Var;
    }

    @Override // g9.f0
    public final Object d(v vVar) {
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new f3(this, null), 3, null);
        return this.f11735j;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0055  */
    /* JADX WARN: Code duplicated, block: B:25:0x0058  */
    /* JADX WARN: Code duplicated, block: B:59:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:61:0x00c9  */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        boolean z2;
        boolean z3;
        boolean z9;
        boolean z10;
        c9.w0 w0Var = new c9.w0("SUGGESTED_TIPCARD", this.f11733h);
        ArrayList arrayList = new ArrayList();
        f9.k2 k2Var = this.f11763k;
        Context context = k2Var.f10608a;
        boolean z11 = false;
        if (context.getSharedPreferences("pref_default", 0).getBoolean("key_search_target_tip_confirmed", false) || context.getSharedPreferences("pref_default", 0).getBoolean("key_search_target_tip_displayed", false) || f9.o.a()) {
            z2 = false;
        } else {
            ClassicDexModeHelper classicDexModeHelper = k2Var.dexModeHelper;
            if (classicDexModeHelper == null) {
                gi.k.Z("dexModeHelper");
                throw null;
            }
            if (classicDexModeHelper.isStandAloneMode()) {
                z10 = true;
            } else {
                ClassicDexModeHelper classicDexModeHelper2 = k2Var.dexModeHelper;
                if (classicDexModeHelper2 == null) {
                    gi.k.Z("dexModeHelper");
                    throw null;
                }
                if (classicDexModeHelper2.isDualMode()) {
                    z10 = true;
                } else {
                    z10 = false;
                }
            }
            if (z10) {
                z2 = false;
            } else {
                z2 = true;
            }
        }
        if (z2) {
            arrayList.add(new c9.z());
        }
        boolean zC = f9.o.c();
        Context context2 = k2Var.f10608a;
        if (!zC || context2.getSharedPreferences("pref_default", 0).getBoolean("branch_key_feature_disabled_state", false) || context2.getSharedPreferences("pref_search_locations", 0).getBoolean("BRANCH", false) || context2.getSharedPreferences("pref_default", 0).getBoolean("key_oem_pregrant_confirmed", false)) {
            z3 = false;
        } else {
            if (context2.getSharedPreferences("pref_default", 0).getInt("no_times_branch_disabled_permission_shown", 0) > k2Var.f10609b) {
                z3 = false;
            } else {
                ClassicDexModeHelper classicDexModeHelper3 = k2Var.dexModeHelper;
                if (classicDexModeHelper3 == null) {
                    gi.k.Z("dexModeHelper");
                    throw null;
                }
                if (classicDexModeHelper3.isStandAloneMode()) {
                    z9 = true;
                } else {
                    ClassicDexModeHelper classicDexModeHelper4 = k2Var.dexModeHelper;
                    if (classicDexModeHelper4 == null) {
                        gi.k.Z("dexModeHelper");
                        throw null;
                    }
                    if (classicDexModeHelper4.isDualMode()) {
                        z9 = true;
                    } else {
                        z9 = false;
                    }
                }
                if (z9) {
                    z3 = false;
                } else {
                    z3 = true;
                }
            }
        }
        if (z3) {
            arrayList.add(new c9.f());
        } else {
            if (!(context2.getSharedPreferences("pref_default", 0).getInt("key_oem_pregrant_visible_count", 0) >= k2Var.f10610c) && !context2.getSharedPreferences("pref_default", 0).getBoolean("key_oem_pregrant_confirmed", false) && !context2.getSharedPreferences("pref_search_locations", 0).getBoolean("BRANCH", false)) {
                z11 = true;
            }
            if (z11) {
                arrayList.add(new c9.c0());
            }
        }
        w0Var.f4272e.addAll(arrayList);
        return uh.a.O(w0Var);
    }
}
