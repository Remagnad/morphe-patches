package g9;

import android.content.pm.ShortcutInfo;
import android.os.UserHandle;
import android.text.TextUtils;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.UserHandleWrapper;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class t2 extends f0 implements LogTag {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f9.t0 f11988k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneySystemSource f11989l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f11990m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t2(String str, f9.t0 t0Var, HoneySystemSource honeySystemSource) {
        super("PREDICT_APP_OPTIONS", str);
        gi.k.m(t0Var, "preferenceManager");
        gi.k.m(honeySystemSource, "honeySystemSource");
        this.f11988k = t0Var;
        this.f11989l = honeySystemSource;
    }

    @Override // g9.f0
    public final Object d(v vVar) {
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new s2(this, null), 3, null);
        return this.f11735j;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0075  */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        c9.w0 v0Var;
        CharSequence longLabel;
        if (this.f11988k.a()) {
            c9.w0 w0Var = new c9.w0("PREDICT_APP_OPTIONS", this.f11733h);
            ArrayList arrayList = null;
            try {
                ArrayList arrayList2 = new ArrayList();
                f9.s1 s1Var = new f9.s1(vVar.b());
                androidx.recyclerview.widget.y0 y0Var = new androidx.recyclerview.widget.y0();
                y0Var.e();
                List<ShortcutInfo> listA = s1Var.a(y0Var, UserHandleWrapper.INSTANCE.getUserHandle(UserHandle.semGetMyUserId()));
                if (listA != null) {
                    for (ShortcutInfo shortcutInfo : listA) {
                        if (TextUtils.isEmpty(shortcutInfo != null ? shortcutInfo.getShortLabel() : null)) {
                            if (shortcutInfo != null) {
                                longLabel = shortcutInfo.getLongLabel();
                            } else {
                                longLabel = null;
                            }
                        } else if (shortcutInfo != null) {
                            longLabel = shortcutInfo.getShortLabel();
                        } else {
                            longLabel = null;
                        }
                        if (!TextUtils.isEmpty(b()) && !TextUtils.isEmpty(String.valueOf(longLabel))) {
                            String strY0 = dn.n.y0(String.valueOf(longLabel), " ", "");
                            Locale locale = Locale.getDefault();
                            gi.k.l(locale, "getDefault()");
                            String lowerCase = strY0.toLowerCase(locale);
                            gi.k.l(lowerCase, "this as java.lang.String).toLowerCase(locale)");
                            String lowerCase2 = dn.n.y0(dn.n.K0(b()).toString(), " ", "").toLowerCase();
                            gi.k.l(lowerCase2, "this as java.lang.String).toLowerCase()");
                            int iQ0 = dn.n.q0(lowerCase, lowerCase2, 0, false, 6);
                            if (iQ0 != -1) {
                                c9.c cVar = new c9.c();
                                gi.k.k(longLabel, "null cannot be cast to non-null type kotlin.String");
                                cVar.i((String) longLabel);
                                cVar.l(shortcutInfo);
                                cVar.k(iQ0);
                                arrayList2.add(cVar);
                                if (arrayList2.size() >= 20) {
                                    break;
                                }
                            }
                        }
                    }
                    Collections.sort(arrayList2, new e0.g(5, this));
                    arrayList = arrayList2;
                }
            } catch (Exception e3) {
                LogTagBuildersKt.info(this, "error: " + e3);
            }
            if (arrayList != null) {
                w0Var.k(vVar.b().getResources().getString(R.string.search_card_app_options_title));
                w0Var.b().addAll(arrayList);
            }
            v0Var = w0Var;
        } else {
            v0Var = new c9.v0("PREDICT_APP_OPTIONS", b());
        }
        return uh.a.O(v0Var);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "SearchEnginePredictionAppOptions";
    }
}
