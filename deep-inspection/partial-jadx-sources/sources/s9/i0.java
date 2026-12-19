package s9;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.text.format.DateFormat;
import android.view.ContextThemeWrapper;
import android.view.View;
import androidx.appcompat.widget.f2;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import f9.p1;
import f9.y1;
import g9.w2;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.WeakHashMap;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;

/* JADX INFO: loaded from: classes.dex */
public final class i0 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f22180e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final g f22181h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final e f22182i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final p1 f22183j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final w9.d f22184k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ShortcutDataSource f22185l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public List f22186m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public t0 f22187n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public o9.f f22188o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f22189p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f22190q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final boolean f22191r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final i f22192s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final i f22193t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final h0 f22194u;

    @Inject
    public i0(@ApplicationContext Context context, g gVar, e eVar, p1 p1Var, w9.d dVar, ShortcutDataSource shortcutDataSource) {
        gi.k.m(context, "context");
        gi.k.m(gVar, "cardBuildContext");
        gi.k.m(eVar, "cardActionContext");
        gi.k.m(p1Var, "searchableManager");
        gi.k.m(dVar, "iconMaker");
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        this.f22180e = context;
        this.f22181h = gVar;
        this.f22182i = eVar;
        this.f22183j = p1Var;
        this.f22184k = dVar;
        this.f22185l = shortcutDataSource;
        this.f22186m = new ArrayList();
        this.f22189p = 3;
        this.f22190q = -1;
        boolean z2 = e9.c.f9250a;
        this.f22191r = e9.c.f9251b;
        this.f22192s = new i(this, 1);
        this.f22193t = new i(this, 0);
        this.f22194u = new h0(this);
    }

    public static final Intent a(i0 i0Var, ShortcutInfo shortcutInfo) {
        String id2 = shortcutInfo.getId();
        gi.k.l(id2, "shortcutInfo.id");
        String str = shortcutInfo.getPackage();
        gi.k.l(str, "shortcutInfo.getPackage()");
        return new Intent("android.intent.action.MAIN").addCategory(ShortcutKey.INTENT_CATEGORY).setPackage(str).setFlags(270532608).putExtra("shortcut_id", id2).setComponent(shortcutInfo.getActivity());
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v7, types: [boolean, int] */
    public static final void b(i0 i0Var, c9.w0 w0Var, int i6) {
        String str;
        List list = i0Var.f22186m;
        e eVar = i0Var.f22182i;
        eVar.getClass();
        gi.k.m(w0Var, "result");
        gi.k.m(list, "logCardList");
        f9.u0 u0Var = eVar.f22142q;
        u0Var.getClass();
        u0Var.b();
        HashMap map = new HashMap();
        map.put(u0Var.f10733p, w0Var.f4269b);
        String str2 = u0Var.B;
        if (str2 != null) {
        }
        String str3 = u0Var.C;
        if (str3 != null) {
        }
        String str4 = u0Var.D;
        if (str4 != null) {
        }
        map.put(u0Var.f10738u, u0Var.w);
        String str5 = w0Var.f4268a;
        int iIndexOf = list.indexOf(str5);
        if (iIndexOf != u0Var.f10740x) {
            map.put(u0Var.f10735r, String.valueOf(iIndexOf));
        }
        if (gi.k.d(str5, "AppTask")) {
            ArrayList arrayList = w0Var.f4272e;
            if (i6 < arrayList.size()) {
                Object obj = arrayList.get(i6);
                gi.k.k(obj, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppContent");
                map.put(u0Var.f10736s, ((c9.b) obj).f4176m);
            }
            map.put(u0Var.f10737t, String.valueOf(i6));
        }
        if (!gi.k.d(str5, "com.samsung.android.app.galaxyfinder/moreoptions") || i6 <= 0) {
            str = str5;
        } else {
            str = str5 + i6;
        }
        map.put(u0Var.f10734q, str);
        u0Var.E.sendLog(u0Var.f10729l, map);
        ?? Contains = i0Var.f22186m.contains("com.android.settings.intelligence");
        int i10 = Contains;
        if (i0Var.f22186m.contains("AppTask")) {
            i10 = Contains + 1;
        }
        int iIndexOf2 = (dn.n.k0("com.android.settings.intelligence", str5, true) || dn.n.k0("AppTask", str5, true)) ? i0Var.f22186m.indexOf(str5) + 1 : 0;
        HashMap map2 = new HashMap();
        map2.put("card", i10 + " - " + iIndexOf2);
        i9.c.f14208e.b("115", map2);
    }

    public static final void c(i0 i0Var, View view, String str) {
        i0Var.getClass();
        androidx.picker.widget.g gVar = new androidx.picker.widget.g(3, i0Var, str);
        Context context = view.getContext();
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(context, 2132018057);
        f2 f2Var = new f2(contextThemeWrapper, view, 8388611);
        new j.k(contextThemeWrapper).inflate(R.menu.title_long_click_pop_up_menu, f2Var.f1027a);
        f2Var.c(context.getResources().getDimensionPixelSize(R.dimen.popup_menu_hide_result_x_offset), context.getResources().getDimensionPixelSize(R.dimen.popup_menu_hide_result_y_offset));
        f2Var.f1030d = gVar;
        f2Var.d();
        WeakHashMap weakHashMap = y0.y0.f25901a;
        if (y0.n0.b(view)) {
            view.addOnAttachStateChangeListener(new g0(view, f2Var, 0));
        } else {
            f2Var.a();
        }
    }

    /* JADX WARN: Code duplicated, block: B:33:0x00f2  */
    /* JADX WARN: Code duplicated, block: B:36:0x0108  */
    /* JADX WARN: Code duplicated, block: B:37:0x010a  */
    /* JADX WARN: Code duplicated, block: B:40:0x0126  */
    /* JADX WARN: Code duplicated, block: B:41:0x0129  */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    /* JADX WARN: Multi-variable type inference failed */
    public final Object d(c9.w0 w0Var, Continuation continuation) {
        p pVar;
        String str;
        String str2;
        String string;
        String string2;
        e eVar;
        boolean zD;
        int i6;
        int i10;
        int i11;
        i0 i0Var = this;
        c9.w0 w0Var2 = w0Var;
        if (continuation instanceof p) {
            pVar = (p) continuation;
            int i12 = pVar.f22241k;
            if ((i12 & Integer.MIN_VALUE) != 0) {
                pVar.f22241k = i12 - Integer.MIN_VALUE;
            } else {
                pVar = new p(i0Var, continuation);
            }
        } else {
            pVar = new p(i0Var, continuation);
        }
        Object objC = pVar.f22239i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i13 = pVar.f22241k;
        int i14 = 1;
        if (i13 == 0) {
            uh.a.l0(objC);
            boolean zD2 = i0Var.f22182i.d();
            pVar.f22237e = i0Var;
            pVar.f22238h = w0Var2;
            pVar.f22241k = 1;
            objC = i0Var.f22181h.c(i0Var.f22180e, w0Var2, zD2, pVar);
            if (objC == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i13 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            c9.w0 w0Var3 = pVar.f22238h;
            i0 i0Var2 = pVar.f22237e;
            uh.a.l0(objC);
            w0Var2 = w0Var3;
            i0Var = i0Var2;
        }
        IconAndLabel iconAndLabel = (IconAndLabel) objC;
        List listA = uh.a.a(w0Var2.f4272e, new o(w0Var2, i0Var, 0 == true ? 1 : 0, i14));
        String strValueOf = w0Var2.f4275h;
        if (strValueOf == null) {
            strValueOf = String.valueOf(iconAndLabel != null ? iconAndLabel.getLabel() : null);
        }
        String str3 = strValueOf;
        kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
        zVar.f16619e = y1.f10794p;
        Intent intent = w0Var2.f4278k;
        int i15 = 0;
        if (intent == null) {
            intent = w0Var2.f4279l;
            if (intent != null) {
                string = i0Var.f22180e.getString(R.string.search_card_header_action_go_to_app);
                gi.k.l(string, "context.getString(R.stri…_header_action_go_to_app)");
                zVar.f16619e = new s(w0Var2, i14);
                string2 = i0Var.f22180e.getString(R.string.search_tts_result_footer_btn_go_to_app, str3);
                gi.k.l(string2, "context.getString(R.stri…ter_btn_go_to_app, title)");
            } else {
                intent = null;
                str = "";
                str2 = str;
            }
            String str4 = w0Var2.f4268a;
            String str5 = w0Var2.f4269b;
            ArrayList arrayListX0 = nm.m.X0(listA);
            Bitmap icon = iconAndLabel != null ? iconAndLabel.getIcon() : null;
            int iK = i0Var.k(R.integer.result_view_grid_span_count);
            eVar = i0Var.f22182i;
            zD = eVar.d();
            i6 = i0Var.f22190q;
            if (zD) {
                i10 = i6;
            } else {
                i10 = R.integer.result_view_grid_span_count;
            }
            q qVar = new q(zVar, intent, i0Var, i15);
            r rVar = new r(i0Var, w0Var2, i15);
            int iK2 = i0Var.k(R.integer.defualt_item_count_for_gird_content_card);
            if (eVar.d()) {
                i11 = i6;
            } else {
                i11 = R.integer.defualt_item_count_for_gird_content_card;
            }
            return new t9.a(str4, str5, str3, arrayListX0, icon, iK, i10, 3, str, qVar, str2, rVar, 0, 0, iK2, i11, null, null, w0Var2.f(), 208896);
        }
        string = i0Var.f22180e.getString(R.string.search_card_header_action_search_in_app);
        gi.k.l(string, "context.getString(R.stri…der_action_search_in_app)");
        zVar.f16619e = new s(w0Var2, i15);
        string2 = i0Var.f22180e.getString(R.string.search_tts_result_footer_btn_search_in_app, str3);
        gi.k.l(string2, "context.getString(R.stri…btn_search_in_app, title)");
        str2 = string2;
        str = string;
        String str6 = w0Var2.f4268a;
        String str7 = w0Var2.f4269b;
        ArrayList arrayListX1 = nm.m.X0(listA);
        Bitmap icon2 = iconAndLabel != null ? iconAndLabel.getIcon() : null;
        int iK3 = i0Var.k(R.integer.result_view_grid_span_count);
        eVar = i0Var.f22182i;
        zD = eVar.d();
        i6 = i0Var.f22190q;
        if (zD) {
            i10 = i6;
        } else {
            i10 = R.integer.result_view_grid_span_count;
        }
        q qVar2 = new q(zVar, intent, i0Var, i15);
        r rVar2 = new r(i0Var, w0Var2, i15);
        int iK4 = i0Var.k(R.integer.defualt_item_count_for_gird_content_card);
        if (eVar.d()) {
            i11 = i6;
        } else {
            i11 = R.integer.defualt_item_count_for_gird_content_card;
        }
        return new t9.a(str6, str7, str3, arrayListX1, icon2, iK3, i10, 3, str, qVar2, str2, rVar2, 0, 0, iK4, i11, null, null, w0Var2.f(), 208896);
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:37:0x0104  */
    /* JADX WARN: Code duplicated, block: B:38:0x0106 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:39:0x0108  */
    /* JADX WARN: Code duplicated, block: B:43:0x0121  */
    /* JADX WARN: Code duplicated, block: B:45:0x0124  */
    /* JADX WARN: Code duplicated, block: B:46:0x0126  */
    /* JADX WARN: Code duplicated, block: B:49:0x0139  */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public final Object e(Context context, c9.w0 w0Var, Continuation continuation) {
        t tVar;
        Object obj;
        c9.w0 w0Var2;
        Context context2;
        String str;
        String str2;
        String string;
        String string2;
        Drawable drawable;
        Bitmap icon;
        int i6;
        int i10;
        Bitmap bitmapC;
        i0 i0Var = this;
        if (continuation instanceof t) {
            tVar = (t) continuation;
            int i11 = tVar.f22282l;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                tVar.f22282l = i11 - Integer.MIN_VALUE;
            } else {
                tVar = new t(i0Var, continuation);
            }
        } else {
            tVar = new t(i0Var, continuation);
        }
        Object obj2 = tVar.f22280j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = tVar.f22282l;
        int i13 = 1;
        if (i12 == 0) {
            uh.a.l0(obj2);
            boolean zD = i0Var.f22182i.d();
            tVar.f22277e = i0Var;
            tVar.f22278h = context;
            tVar.f22279i = w0Var;
            tVar.f22282l = 1;
            Object objC = i0Var.f22181h.c(i0Var.f22180e, w0Var, zD, tVar);
            if (objC == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = objC;
            w0Var2 = w0Var;
            context2 = context;
        } else {
            if (i12 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            c9.w0 w0Var3 = tVar.f22279i;
            context2 = tVar.f22278h;
            i0 i0Var2 = tVar.f22277e;
            uh.a.l0(obj2);
            w0Var2 = w0Var3;
            i0Var = i0Var2;
            obj = obj2;
        }
        IconAndLabel iconAndLabel = (IconAndLabel) obj;
        List listA = uh.a.a(w0Var2.f4272e, new v(context2, w0Var2, i0Var, null));
        String strValueOf = w0Var2.f4275h;
        if (strValueOf == null) {
            strValueOf = String.valueOf(iconAndLabel != null ? iconAndLabel.getLabel() : null);
        }
        String str3 = strValueOf;
        kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
        zVar.f16619e = y1.f10795q;
        Intent intent = w0Var2.f4278k;
        int i14 = 3;
        if (intent == null) {
            intent = w0Var2.f4279l;
            if (intent != null) {
                string = i0Var.f22180e.getString(R.string.search_card_header_action_go_to_app);
                gi.k.l(string, "context.getString(R.stri…_header_action_go_to_app)");
                zVar.f16619e = new s(w0Var2, i14);
                string2 = i0Var.f22180e.getString(R.string.search_tts_result_footer_btn_go_to_app, str3);
                gi.k.l(string2, "context.getString(R.stri…ter_btn_go_to_app, title)");
            } else {
                str = "";
                str2 = str;
                intent = null;
            }
            drawable = w0Var2.f4276i;
            if (drawable != null) {
                i0Var.f22181h.f22166d.getClass();
                bitmapC = w9.i.c(drawable);
                if (bitmapC == null) {
                    icon = iconAndLabel != null ? iconAndLabel.getIcon() : null;
                } else {
                    icon = bitmapC;
                }
            } else {
                icon = iconAndLabel != null ? iconAndLabel.getIcon() : null;
            }
            String str4 = w0Var2.f4268a;
            String str5 = w0Var2.f4269b;
            ArrayList arrayListX0 = nm.m.X0(listA);
            int iB = i0Var.f22181h.b();
            if (i0Var.f22181h.f22169g == 3) {
                i6 = -1;
            } else {
                i6 = R.integer.column_count_for_list_card;
            }
            int i15 = i6;
            i10 = R.integer.default_count_for_list_card;
            int iK = i0Var.k(R.integer.default_count_for_list_card);
            if (i0Var.f22182i.d()) {
                i10 = i0Var.f22190q;
            }
            return new t9.a(str4, str5, str3, arrayListX0, icon, iB, i15, 0, str, new q(zVar, intent, i0Var, i13), str2, new r(i0Var, w0Var2, i13), 0, 0, iK, i10, null, null, w0Var2.f(), 209024);
        }
        string = i0Var.f22180e.getString(R.string.search_card_header_action_search_in_app);
        gi.k.l(string, "context.getString(R.stri…der_action_search_in_app)");
        zVar.f16619e = new s(w0Var2, 2);
        string2 = i0Var.f22180e.getString(R.string.search_tts_result_footer_btn_search_in_app, str3);
        gi.k.l(string2, "context.getString(R.stri…btn_search_in_app, title)");
        str = string;
        str2 = string2;
        drawable = w0Var2.f4276i;
        if (drawable != null) {
            i0Var.f22181h.f22166d.getClass();
            bitmapC = w9.i.c(drawable);
            if (bitmapC == null) {
                icon = iconAndLabel != null ? iconAndLabel.getIcon() : null;
            } else {
                icon = bitmapC;
            }
        } else {
            icon = iconAndLabel != null ? iconAndLabel.getIcon() : null;
        }
        String str6 = w0Var2.f4268a;
        String str7 = w0Var2.f4269b;
        ArrayList arrayListX1 = nm.m.X0(listA);
        int iB2 = i0Var.f22181h.b();
        if (i0Var.f22181h.f22169g == 3) {
            i6 = -1;
        } else {
            i6 = R.integer.column_count_for_list_card;
        }
        int i16 = i6;
        i10 = R.integer.default_count_for_list_card;
        int iK2 = i0Var.k(R.integer.default_count_for_list_card);
        if (i0Var.f22182i.d()) {
            i10 = i0Var.f22190q;
        }
        return new t9.a(str6, str7, str3, arrayListX1, icon, iB2, i16, 0, str, new q(zVar, intent, i0Var, i13), str2, new r(i0Var, w0Var2, i13), 0, 0, iK2, i10, null, null, w0Var2.f(), 209024);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    /* JADX WARN: Multi-variable type inference failed */
    public final Object f(c9.w0 w0Var, Continuation continuation) {
        w wVar;
        i0 i0Var = this;
        c9.w0 w0Var2 = w0Var;
        if (continuation instanceof w) {
            wVar = (w) continuation;
            int i6 = wVar.f22317k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                wVar.f22317k = i6 - Integer.MIN_VALUE;
            } else {
                wVar = new w(i0Var, continuation);
            }
        } else {
            wVar = new w(i0Var, continuation);
        }
        Object objC = wVar.f22315i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = wVar.f22317k;
        int i11 = 1;
        if (i10 == 0) {
            uh.a.l0(objC);
            boolean zD = i0Var.f22182i.d();
            wVar.f22313e = i0Var;
            wVar.f22314h = w0Var2;
            wVar.f22317k = 1;
            objC = i0Var.f22181h.c(i0Var.f22180e, w0Var2, zD, wVar);
            if (objC == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            c9.w0 w0Var3 = wVar.f22314h;
            i0 i0Var2 = wVar.f22313e;
            uh.a.l0(objC);
            w0Var2 = w0Var3;
            i0Var = i0Var2;
        }
        IconAndLabel iconAndLabel = (IconAndLabel) objC;
        int i12 = 2;
        List listA = uh.a.a(w0Var2.f4272e, new o(w0Var2, i0Var, 0 == true ? 1 : 0, i12));
        String str = w0Var2.f4268a;
        String str2 = w0Var2.f4269b;
        String strValueOf = String.valueOf(iconAndLabel != null ? iconAndLabel.getLabel() : null);
        ArrayList arrayListX0 = nm.m.X0(listA);
        Bitmap icon = iconAndLabel != null ? iconAndLabel.getIcon() : null;
        String string = i0Var.f22180e.getResources().getString(R.string.search_card_header_action_go_to_app);
        gi.k.l(string, "context.resources.getStr…n_go_to_app\n            )");
        w2 w2Var = new w2(w0Var2, i11);
        Object[] objArr = new Object[1];
        objArr[0] = String.valueOf(iconAndLabel != null ? iconAndLabel.getLabel() : null);
        return new t9.a(str, str2, strValueOf, arrayListX0, icon, 0, 0, 0, string, w2Var, i0Var.f22180e.getString(R.string.search_tts_result_footer_btn_go_to_app, objArr), new r(i0Var, w0Var2, i12), 0, 0, 0, 0, null, null, w0Var2.f(), 258272);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0072  */
    /* JADX WARN: Code duplicated, block: B:19:0x007a  */
    /* JADX WARN: Code duplicated, block: B:21:0x00ab A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:22:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:25:0x00d0  */
    /* JADX WARN: Code duplicated, block: B:26:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:22:0x00ac -> B:23:0x00b5). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object g(c9.w0 r38, kotlin.coroutines.Continuation r39) {
        /*
            Method dump skipped, instruction units count: 411
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: s9.i0.g(c9.w0, kotlin.coroutines.Continuation):java.lang.Object");
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "CardFactory";
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public final Object h(c9.w0 w0Var, Continuation continuation) {
        c0 c0Var;
        Bitmap bitmap;
        Object objA;
        ArrayList arrayList;
        String str;
        String str2;
        ArrayList arrayList2;
        String str3;
        c9.w0 w0Var2 = w0Var;
        if (continuation instanceof c0) {
            c0Var = (c0) continuation;
            int i6 = c0Var.f22123o;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c0Var.f22123o = i6 - Integer.MIN_VALUE;
            } else {
                c0Var = new c0(this, continuation);
            }
        } else {
            c0Var = new c0(this, continuation);
        }
        Object obj = c0Var.f22121m;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c0Var.f22123o;
        int i11 = 1;
        if (i10 == 0) {
            uh.a.l0(obj);
            ArrayList arrayList3 = w0Var2.f4272e;
            ArrayList arrayList4 = new ArrayList(cn.n.u0(arrayList3, 10));
            int i12 = 0;
            int i13 = 0;
            for (Object obj2 : arrayList3) {
                int i14 = i13 + 1;
                if (i13 < 0) {
                    uh.a.k0();
                    throw null;
                }
                c9.i0 i0Var = (c9.i0) obj2;
                gi.k.k(i0Var, "null cannot be cast to non-null type com.honeyspace.search.data.Content.SettingSuggestionContent");
                String str4 = w0Var2.f4268a;
                int i15 = ((c9.a0) i0Var).f4175m;
                arrayList4.add(new u9.c(3, str4, i13, (i15 == i11 || i15 == 2) ? android.support.v4.media.e.q("#", i0Var.d()) : i0Var.d(), i0Var.f4205b, null, null, null, null, null, null, null, null, 0, 0, null, false, null, null, 0, new d0(i0Var, this, i12, w0Var2), 8388576));
                i11 = 1;
                i12 = 0;
                i13 = i14;
            }
            bitmap = null;
            String str5 = w0Var2.f4269b;
            String string = this.f22180e.getString(R.string.search_card_settings_suggestions_title);
            ArrayList arrayListX0 = nm.m.X0(arrayList4);
            ComponentName componentName = new ComponentName("com.android.settings", "com.android.settings.Settings");
            boolean zD = this.f22182i.d();
            c0Var.f22115e = w0Var2;
            c0Var.f22116h = arrayList4;
            String str6 = w0Var2.f4268a;
            c0Var.f22117i = str6;
            c0Var.f22118j = str5;
            c0Var.f22119k = string;
            c0Var.f22120l = arrayListX0;
            c0Var.f22123o = 1;
            objA = this.f22181h.a(componentName, 0, zD, c0Var);
            if (objA == coroutine_suspended) {
                return coroutine_suspended;
            }
            arrayList = arrayList4;
            str = str5;
            str2 = string;
            arrayList2 = arrayListX0;
            str3 = str6;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ArrayList arrayList5 = c0Var.f22120l;
            String str7 = c0Var.f22119k;
            String str8 = c0Var.f22118j;
            String str9 = c0Var.f22117i;
            ArrayList arrayList6 = c0Var.f22116h;
            c9.w0 w0Var3 = c0Var.f22115e;
            uh.a.l0(obj);
            str2 = str7;
            w0Var2 = w0Var3;
            arrayList = arrayList6;
            arrayList2 = arrayList5;
            objA = obj;
            bitmap = null;
            str = str8;
            str3 = str9;
        }
        IconAndLabel iconAndLabel = (IconAndLabel) objA;
        Bitmap icon = iconAndLabel != null ? iconAndLabel.getIcon() : bitmap;
        int size = arrayList.size();
        String strF = w0Var2.f();
        gi.k.l(str2, "getString(R.string.searc…ttings_suggestions_title)");
        return new t9.a(str3, str, str2, arrayList2, icon, 0, 0, 2, null, null, null, null, 0, 5, size, 0, null, null, strF, 237408);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public final Object i(c9.w0 w0Var, Continuation continuation) {
        e0 e0Var;
        boolean z2;
        ArrayList arrayList;
        String str;
        String str2;
        String str3;
        c9.w0 w0Var2;
        i0 i0Var = this;
        if (continuation instanceof e0) {
            e0Var = (e0) continuation;
            int i6 = e0Var.f22154o;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                e0Var.f22154o = i6 - Integer.MIN_VALUE;
            } else {
                e0Var = new e0(i0Var, continuation);
            }
        } else {
            e0Var = new e0(i0Var, continuation);
        }
        e0 e0Var2 = e0Var;
        Object objA = e0Var2.f22152m;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = e0Var2.f22154o;
        if (i10 == 0) {
            uh.a.l0(objA);
            ArrayList arrayList2 = w0Var.f4272e;
            ArrayList arrayList3 = new ArrayList(cn.n.u0(arrayList2, 10));
            int i11 = 0;
            for (Object obj : arrayList2) {
                int i12 = i11 + 1;
                if (i11 < 0) {
                    uh.a.k0();
                    throw null;
                }
                c9.i0 i0Var2 = (c9.i0) obj;
                gi.k.k(i0Var2, "null cannot be cast to non-null type com.honeyspace.search.data.Content.PredictionKeywordContent");
                arrayList3.add(new u9.c(9, w0Var.f4268a, i11, i0Var2.d(), i0Var2.f4205b, null, null, null, null, w0Var.f4269b, null, null, null, 0, 0, null, false, null, null, 0, new n(i0Var2, this, w0Var, i11, 5), 8388064));
                i11 = i12;
            }
            String str4 = w0Var.f4269b;
            String string = i0Var.f22180e.getString(R.string.search_card_web_search_suggestions_title);
            gi.k.l(string, "context.getString(R.stri…search_suggestions_title)");
            ArrayList arrayListX0 = nm.m.X0(arrayList3);
            ComponentName componentName = new ComponentName("com.google.android.googlequicksearchbox", "com.google.android.googlequicksearchbox.SearchActivity");
            boolean zD = i0Var.f22182i.d();
            e0Var2.f22146e = i0Var;
            e0Var2.f22147h = w0Var;
            String str5 = w0Var.f4268a;
            e0Var2.f22148i = str5;
            e0Var2.f22149j = str4;
            e0Var2.f22150k = string;
            e0Var2.f22151l = arrayListX0;
            e0Var2.f22154o = 1;
            z2 = false;
            objA = i0Var.f22181h.a(componentName, 0, zD, e0Var2);
            if (objA == coroutine_suspended) {
                return coroutine_suspended;
            }
            arrayList = arrayListX0;
            str = string;
            str2 = str4;
            str3 = str5;
            w0Var2 = w0Var;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ArrayList arrayList4 = e0Var2.f22151l;
            String str6 = e0Var2.f22150k;
            String str7 = e0Var2.f22149j;
            String str8 = e0Var2.f22148i;
            w0Var2 = e0Var2.f22147h;
            i0Var = e0Var2.f22146e;
            uh.a.l0(objA);
            arrayList = arrayList4;
            str = str6;
            str2 = str7;
            str3 = str8;
            z2 = false;
        }
        IconAndLabel iconAndLabel = (IconAndLabel) objA;
        return new t9.a(str3, str2, str, arrayList, iconAndLabel != null ? iconAndLabel.getIcon() : null, i0Var.f22181h.b(), i0Var.f22181h.f22169g == 3 ? true : z2 ? -1 : R.integer.column_count_for_list_card, 0, null, null, null, null, 0, 0, 5, 0, null, null, w0Var2.f(), 245632);
    }

    public final String j(Context context, String str) {
        String str2;
        gi.k.m(str, "date");
        long jL = l(str);
        if (jL <= 0) {
            return str;
        }
        Date date = new Date(jL);
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(jL);
        Date time = calendar.getTime();
        calendar.setTimeInMillis(System.currentTimeMillis());
        calendar.set(11, 0);
        calendar.set(12, 0);
        calendar.set(13, 0);
        if (time.compareTo(calendar.getTime()) > 0) {
            str2 = DateFormat.getTimeFormat(context).format(date);
            gi.k.l(str2, "{\n                DateFo…resultTime)\n            }");
        } else {
            str2 = DateFormat.getDateFormat(context).format(date);
            gi.k.l(str2, "{\n                DateFo…resultTime)\n            }");
        }
        return str2;
    }

    public final int k(int i6) {
        return this.f22182i.d() ? this.f22189p : this.f22180e.getResources().getInteger(i6);
    }

    public final long l(String str) {
        if (str != null) {
            try {
                if (!dn.n.k0(str, "0", true)) {
                    return Long.parseLong(str);
                }
            } catch (NumberFormatException e3) {
                LogTagBuildersKt.info(this, "getTimeMillisec : " + e3.getMessage());
                return System.currentTimeMillis();
            }
        }
        return 0L;
    }
}
