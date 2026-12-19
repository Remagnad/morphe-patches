package s9;

import android.content.Context;
import android.graphics.BitmapFactory;
import android.net.Uri;
import com.honeyspace.search.ui.honeypot.presentation.content.ContentsViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class v0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22309e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ContentsViewModel f22310h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Context f22311i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ c9.w0 f22312j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v0(ContentsViewModel contentsViewModel, Context context, c9.w0 w0Var, Continuation continuation) {
        super(2, continuation);
        this.f22310h = contentsViewModel;
        this.f22311i = context;
        this.f22312j = w0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new v0(this.f22310h, this.f22311i, this.f22312j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((v0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:201:0x0835  */
    /* JADX WARN: Code duplicated, block: B:202:0x088a  */
    /* JADX WARN: Code duplicated, block: B:205:0x0897  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objE;
        t9.a aVar;
        u9.c cVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22309e;
        int i10 = 1;
        if (i6 != 0) {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            return obj;
        }
        uh.a.l0(obj);
        ContentsViewModel contentsViewModel = this.f22310h;
        i0 i0Var = contentsViewModel.f6323h;
        int i11 = contentsViewModel.f6333r;
        this.f22309e = 1;
        e eVar = i0Var.f22182i;
        eVar.getClass();
        com.honeyspace.ui.common.parser.a.u(i11, "<set-?>");
        eVar.f22144s = i11;
        c9.w0 w0Var = this.f22312j;
        t9.a aVar2 = null;
        if (!(w0Var.f4272e.size() == 0)) {
            String str = w0Var.f4268a;
            ArrayList<c9.i0> arrayList = w0Var.f4272e;
            int i12 = 3;
            int i13 = 4;
            g gVar = i0Var.f22181h;
            Context context = i0Var.f22180e;
            switch (str) {
                case "SUGGESTED_APPS":
                    List listA = uh.a.a(arrayList, new o(w0Var, i0Var, null, 0));
                    String str2 = w0Var.f4268a;
                    String str3 = w0Var.f4269b;
                    ArrayList arrayListX0 = nm.m.X0(listA);
                    int i14 = gVar.f22165c.f10518q;
                    aVar2 = new t9.a(str2, str3, null, arrayListX0, null, i14, 0, 1, null, null, null, null, 0, 0, i14, 0, new k(w0Var, i0Var), null, w0Var.f(), 180052);
                    aVar2.f22898v = new l(i0Var, 0);
                    IntrinsicsKt.getCOROUTINE_SUSPENDED();
                case "PREDICT_APP_OPTIONS":
                    List listA2 = uh.a.a(arrayList, new j(w0Var, i0Var, null));
                    String str4 = w0Var.f4268a;
                    String str5 = w0Var.f4269b;
                    String str6 = w0Var.f4275h;
                    String str7 = str6 == null ? "" : str6;
                    int iB = gVar.b();
                    int i15 = (gVar.f22169g != 3 ? 0 : 1) != 0 ? -1 : R.integer.column_count_for_list_card;
                    int i16 = R.integer.default_count_for_list_card;
                    int iK = i0Var.k(R.integer.default_count_for_list_card);
                    if (i0Var.f22182i.d()) {
                        i16 = i0Var.f22190q;
                    }
                    aVar2 = new t9.a(str4, str5, str7, nm.m.X0(listA2), null, iB, i15, 0, null, null, null, null, 0, 0, iK, i16, null, null, w0Var.f(), 212880);
                    IntrinsicsKt.getCOROUTINE_SUSPENDED();
                case "SEARCH_PROGRESS":
                    ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
                    int i17 = 0;
                    for (Object obj2 : arrayList) {
                        int i18 = i17 + 1;
                        if (i17 < 0) {
                            uh.a.k0();
                            throw null;
                        }
                        arrayList2.add(new u9.c(0, w0Var.f4268a, 0, null, null, null, null, null, null, null, null, null, null, 0, 0, null, false, null, null, 0, null, 16777208));
                        i17 = i18;
                    }
                    aVar = new t9.a(w0Var.f4268a, w0Var.f4269b, null, nm.m.X0(arrayList2), null, 0, 0, 0, null, null, null, null, 4, 0, 0, 0, null, null, w0Var.f(), 258036);
                    aVar2 = aVar;
                    objE = aVar2;
                    break;
                case "HOT_WORDS":
                    ArrayList arrayList3 = new ArrayList(cn.n.u0(arrayList, 10));
                    int i19 = 0;
                    for (Object obj3 : arrayList) {
                        int i20 = i19 + 1;
                        if (i19 < 0) {
                            uh.a.k0();
                            throw null;
                        }
                        c9.i0 i0Var2 = (c9.i0) obj3;
                        u9.c cVar2 = new u9.c(15, w0Var.f4268a, i19, i0Var2.d(), i0Var2.f4205b, null, null, null, null, null, null, null, null, 0, 0, null, false, null, null, 0, new m(i10, i0Var2, i0Var), 8388576);
                        cVar2.w = new i1.a(8, i0Var, i0Var2);
                        arrayList3.add(cVar2);
                        i19 = i20;
                    }
                    String str8 = w0Var.f4268a;
                    String str9 = w0Var.f4269b;
                    String string = context.getString(R.string.search_card_hot_word_title);
                    gi.k.l(string, "context.getString(R.stri…arch_card_hot_word_title)");
                    ArrayList arrayListX1 = nm.m.X0(arrayList3);
                    String string2 = context.getResources().getString(R.string.search_card_hot_word_update);
                    gi.k.l(string2, "context.resources.getStr…word_update\n            )");
                    aVar2 = new t9.a(str8, str9, string, arrayListX1, null, 0, 0, 4, string2, j8.j0.F, null, null, 5, 0, arrayList3.size(), 0, null, new k(w0Var, i0Var), w0Var.f(), 109680);
                case "HISTORY_KEYWORD":
                    ArrayList arrayList4 = new ArrayList(cn.n.u0(arrayList, 10));
                    int i21 = 0;
                    for (Object obj4 : arrayList) {
                        int i22 = i21 + 1;
                        if (i21 < 0) {
                            uh.a.k0();
                            throw null;
                        }
                        c9.i0 i0Var3 = (c9.i0) obj4;
                        u9.c cVar3 = new u9.c(3, w0Var.f4268a, i21, i0Var3.d(), i0Var3.f4205b, null, null, null, null, null, null, null, null, 0, 0, null, false, null, null, 0, new a0(i21, i0Var, i0Var3, 0), 8388576);
                        cVar3.w = new z(i21, i0Var3, i0Var);
                        arrayList4.add(cVar3);
                        i21 = i22;
                    }
                    String string3 = context.getResources().getString(R.string.search_card_recent_searches_title);
                    String string4 = context.getResources().getString(R.string.search_card_recent_searches_clear_all_title);
                    String str10 = w0Var.f4268a;
                    String str11 = w0Var.f4269b;
                    ArrayList arrayListX2 = nm.m.X0(arrayList4);
                    String strK = com.honeyspace.ui.common.parser.a.k(string4, " ", string3);
                    int size = arrayList4.size();
                    String strF = w0Var.f();
                    gi.k.l(string3, "title");
                    gi.k.l(string4, "headerActionTitle");
                    aVar2 = new t9.a(str10, str11, string3, arrayListX2, null, 0, 0, 2, string4, new y(i0Var, 0), strK, null, 0, 5, size, 0, null, null, strF, 235632);
                case "SUGGESTED_TIPCARD":
                    ArrayList arrayList5 = new ArrayList(cn.n.u0(arrayList, 10));
                    int i23 = 0;
                    for (Object obj5 : arrayList) {
                        int i24 = i23 + 1;
                        if (i23 < 0) {
                            uh.a.k0();
                            throw null;
                        }
                        c9.i0 i0Var4 = (c9.i0) obj5;
                        String str12 = w0Var.f4268a;
                        if (i0Var4 instanceof c9.z) {
                            cVar = new u9.c(4, str12, i23, com.honeyspace.ui.common.parser.a.k(context.getString(R.string.search_permission_card_detail_desc_choose_app_search_1), " ", context.getString(R.string.search_permission_card_detail_desc_choose_app_search_2)), context.getString(R.string.search_permission_card_btn_go_to_settings), context.getString(R.string.search_permission_card_btn_not_now), null, null, null, null, null, null, null, 0, 0, null, false, null, null, 0, null, 16777152);
                            ArrayList arrayList6 = cVar.f23731z;
                            arrayList6.add(new y(i0Var, i10));
                            arrayList6.add(new y(i0Var, 2));
                        } else if (i0Var4 instanceof c9.c0) {
                            cVar = new u9.c(4, str12, i23, context.getString(R.string.search_permission_card_normal_desc), null, context.getString(R.string.search_permission_card_btn_close), null, null, null, null, null, null, null, 0, 0, null, false, null, null, 0, null, 16777168);
                            cVar.f23731z.add(new y(i0Var, i12));
                            cVar.A = new l(i0Var, 1);
                        } else if (i0Var4 instanceof c9.f) {
                            cVar = new u9.c(4, str12, i23, context.getString(R.string.search_permission_card_detail_desc), context.getString(R.string.search_permission_card_btn_next), context.getString(R.string.search_permission_card_btn_close), null, null, null, null, null, null, null, 0, 0, null, false, null, null, 0, null, 16777152);
                            ArrayList arrayList7 = cVar.f23731z;
                            arrayList7.add(new y(i0Var, i13));
                            arrayList7.add(new y(i0Var, 6));
                        } else {
                            cVar = new u9.c(4, str12, i23, null, null, null, null, null, null, null, null, null, null, 0, 0, null, false, null, null, 0, null, 16777208);
                        }
                        arrayList5.add(cVar);
                        i23 = i24;
                    }
                    aVar = new t9.a(w0Var.f4268a, w0Var.f4269b, null, nm.m.X0(arrayList5), null, 0, 0, 0, null, null, null, null, 2, 0, arrayList5.size(), 0, null, null, w0Var.f(), 241652);
                    aVar2 = aVar;
                    objE = aVar2;
                    break;
                case "PREDICT_CONTENTS":
                    kotlin.jvm.internal.x xVar = new kotlin.jvm.internal.x();
                    xVar.f16617e = 0;
                    List listA3 = uh.a.a(arrayList, new b0(xVar, w0Var, i0Var, null));
                    String str13 = w0Var.f4268a;
                    String str14 = w0Var.f4269b;
                    String str15 = w0Var.f4275h;
                    aVar2 = new t9.a(str13, str14, str15 == null ? "" : str15, nm.m.X0(listA3), null, 0, 0, xVar.f16617e, null, null, null, null, 0, 0, listA3.size(), 0, null, null, w0Var.f(), 245616);
                case "com.sec.android.gallery3d":
                    objE = i0Var.d(w0Var, this);
                    if (objE != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        aVar2 = (t9.a) objE;
                        objE = aVar2;
                    }
                    break;
                case "WEB_SEARCH":
                    ArrayList arrayList8 = new ArrayList(cn.n.u0(arrayList, 10));
                    for (c9.i0 i0Var5 : arrayList) {
                        gi.k.k(i0Var5, "null cannot be cast to non-null type com.honeyspace.search.data.Content.WebSearchContent");
                        arrayList8.add((c9.f0) i0Var5);
                    }
                    ArrayList arrayList9 = new ArrayList(cn.n.u0(arrayList8, 10));
                    int i25 = 0;
                    for (Object obj6 : arrayList8) {
                        int i26 = i25 + 1;
                        if (i25 < 0) {
                            uh.a.k0();
                            throw null;
                        }
                        arrayList9.add(new u9.c(17, w0Var.f4268a, i25, null, null, null, null, null, null, ((c9.f0) obj6).f4187m, null, null, null, 0, 0, null, false, null, null, 0, null, 16776696));
                        i25 = i26;
                    }
                    String str16 = w0Var.f4268a;
                    String str17 = w0Var.f4269b;
                    String string5 = context.getString(R.string.web_search);
                    gi.k.l(string5, "context.getString(R.string.web_search)");
                    aVar2 = new t9.a(str16, str17, string5, nm.m.X0(arrayList9), BitmapFactory.decodeResource(context.getResources(), R.drawable.ic_web_search), 0, 0, 0, null, null, null, new r(i0Var, w0Var, 4), 0, 0, 1, 0, null, null, w0Var.f(), 243680);
                case "WEB_SEARCH_SUGGESTION":
                    objE = i0Var.i(w0Var, this);
                    if (objE != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        aVar2 = (t9.a) objE;
                        objE = aVar2;
                    }
                    break;
                case "com.samsung.android.app.galaxyfinder/moreoptions":
                    objE = i0Var.g(w0Var, this);
                    if (objE != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        aVar2 = (t9.a) objE;
                        objE = aVar2;
                    }
                    break;
                case "com.netflix.mediaclient":
                    objE = i0Var.d(w0Var, this);
                    if (objE != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        aVar2 = (t9.a) objE;
                        objE = aVar2;
                    }
                    break;
                case "AppTask":
                    List listA4 = uh.a.a(arrayList, new o(w0Var, i0Var, null, 0));
                    String str18 = w0Var.f4268a;
                    String str19 = w0Var.f4269b;
                    ArrayList arrayListX3 = nm.m.X0(listA4);
                    int i110 = gVar.f22165c.f10518q;
                    aVar2 = new t9.a(str18, str19, null, arrayListX3, null, i110, 0, 1, null, null, null, null, 0, 0, i110, 0, new k(w0Var, i0Var), null, w0Var.f(), 180052);
                    aVar2.f22898v = new l(i0Var, 0);
                    IntrinsicsKt.getCOROUTINE_SUSPENDED();
                case "SUGGESTED_DIRECTORY":
                    objE = i0Var.g(w0Var, this);
                    if (objE != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        aVar2 = (t9.a) objE;
                        objE = aVar2;
                    }
                    break;
                case "PREDICT_KEYWORD":
                    ArrayList arrayList10 = new ArrayList(cn.n.u0(arrayList, 10));
                    int i27 = 0;
                    for (Object obj7 : arrayList) {
                        int i28 = i27 + 1;
                        if (i27 < 0) {
                            uh.a.k0();
                            throw null;
                        }
                        c9.i0 i0Var6 = (c9.i0) obj7;
                        arrayList10.add(new u9.c(9, w0Var.f4268a, i27, i0Var6.d(), null, null, null, null, null, w0Var.f4269b, null, new Uri.Builder().scheme("android.resource").authority(context.getPackageName()).appendPath(String.valueOf(R.drawable.search_input_ic_search)).build(), null, 12, 0, null, false, i0Var.f22192s, null, 0, new a0(i27, i0Var, i0Var6, 1), 7321072));
                        i27 = i28;
                    }
                    aVar2 = new t9.a(w0Var.f4268a, w0Var.f4269b, null, nm.m.X0(arrayList10), null, gVar.b(), (gVar.f22169g != 3 ? 0 : 1) != 0 ? -1 : R.integer.column_count_for_list_card, 0, null, null, null, null, 0, 0, 0, 0, null, null, w0Var.f(), 262036);
                case "SEARCH_MORE":
                    int size2 = arrayList.size();
                    ArrayList arrayList11 = new ArrayList(size2);
                    for (int i29 = 0; i29 < size2; i29++) {
                        arrayList11.add(new u9.c(0, w0Var.f4268a, 0, context.getString(R.string.search_search_title), "", null, null, null, null, null, null, null, null, 0, 0, null, false, null, null, 0, null, 16777184));
                    }
                    String str20 = w0Var.f4268a;
                    String str21 = w0Var.f4269b;
                    String string6 = context.getString(R.string.search_search_title);
                    gi.k.l(string6, "context.getString(R.string.search_search_title)");
                    aVar2 = new t9.a(str20, str21, string6, nm.m.X0(arrayList11), null, 0, 0, 0, null, new r(i0Var, w0Var, 3), null, null, 3, 0, 0, 0, null, null, w0Var.f(), 257520);
                case "SUGGESTED_TAG":
                    objE = i0Var.h(w0Var, this);
                    if (objE != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        aVar2 = (t9.a) objE;
                        objE = aVar2;
                    }
                    break;
                case "BRANCH":
                    objE = i0Var.f(w0Var, this);
                    if (objE != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        aVar2 = (t9.a) objE;
                        objE = aVar2;
                    }
                    break;
                default:
                    objE = i0Var.e(this.f22311i, w0Var, this);
                    if (objE != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        aVar2 = (t9.a) objE;
                    }
            }
        } else {
            objE = aVar2;
        }
        return objE == coroutine_suspended ? coroutine_suspended : objE;
    }
}
