package gf;

import android.content.Intent;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ExpandedWidgetViewTablet;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandContainer;
import com.honeyspace.ui.honeypots.widgetlist.presentation.VoiceSearchIcon;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import ef.c0;
import ef.e0;
import ef.g0;
import java.util.ArrayList;
import java.util.Locale;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12201e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ a0 f12202h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ u(a0 a0Var, int i6) {
        super(1);
        this.f12201e = i6;
        this.f12202h = a0Var;
    }

    public final void a(ArrayList arrayList) {
        int i6 = this.f12201e;
        a0 a0Var = this.f12202h;
        switch (i6) {
            case 1:
                gi.k.l(arrayList, "it");
                a0Var.h(arrayList);
                LogTagBuildersKt.info(a0Var, "observeWidgetData: " + arrayList);
                return;
            default:
                if (arrayList.size() > 0) {
                    g0 g0Var = a0Var.f12132p;
                    if (g0Var == null) {
                        gi.k.Z("listViewBindingTablet");
                        throw null;
                    }
                    f fVarE = a0Var.e();
                    ExpandedWidgetViewTablet expandedWidgetViewTablet = g0Var.f9759l;
                    expandedWidgetViewTablet.getClass();
                    c0 c0Var = g0Var.f9757j;
                    ef.i iVar = c0Var.f9725e;
                    ((ef.j) iVar).f9770h = g0Var.f9762o;
                    iVar.c(g0Var.f9761n);
                    ListExpandContainer listExpandContainer = c0Var.f9726h;
                    ef.i iVar2 = c0Var.f9725e;
                    gi.k.l(iVar2, "this.listExpand");
                    listExpandContainer.c(arrayList, iVar2, fVarE, 0, new a(1, expandedWidgetViewTablet));
                }
                LogTagBuildersKt.info(a0Var, "observeSelectedWidgetData: " + arrayList);
                return;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        String stringExtra;
        Intent intent;
        ArrayList<String> stringArrayListExtra;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f12201e;
        a0 a0Var = this.f12202h;
        switch (i6) {
            case 0:
                String str = (String) obj;
                if (a0Var.f12130n != null) {
                    WidgetListViewModel widgetListViewModelC = a0Var.c();
                    gi.k.l(str, "it");
                    String upperCase = str.toUpperCase(Locale.ROOT);
                    gi.k.l(upperCase, "this as java.lang.String).toUpperCase(Locale.ROOT)");
                    widgetListViewModelC.getClass();
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(widgetListViewModelC), null, null, new hf.h(widgetListViewModelC, upperCase, null), 3, null);
                    LogTagBuildersKt.info(a0Var, "observeSearchData: ".concat(str));
                }
                return nVar;
            case 1:
                a((ArrayList) obj);
                return nVar;
            case 2:
                a((ArrayList) obj);
                return nVar;
            default:
                androidx.activity.result.a aVar = (androidx.activity.result.a) obj;
                LogTagBuildersKt.info(a0Var, "resultCallback: code = " + (aVar != null ? Integer.valueOf(aVar.f672e) : null));
                Integer numValueOf = aVar != null ? Integer.valueOf(aVar.f672e) : null;
                if (numValueOf != null && numValueOf.intValue() == -1) {
                    MutableLiveData mutableLiveData = a0Var.c().f7443y;
                    if (aVar == null || (intent = aVar.f673h) == null || (stringArrayListExtra = intent.getStringArrayListExtra("android.speech.extra.RESULTS")) == null || (stringExtra = stringArrayListExtra.get(0)) == null) {
                        Intent intent2 = aVar.f673h;
                        if (intent2 != null) {
                            int i10 = VoiceSearchIcon.f7405n;
                            stringExtra = intent2.getStringExtra("samsung.honeyboard.extra.RESULTS");
                        } else {
                            stringExtra = null;
                        }
                    }
                    mutableLiveData.setValue(stringExtra);
                    if (a0Var.c().f7435p) {
                        g0 g0Var = a0Var.f12132p;
                        if (g0Var == null) {
                            gi.k.Z("listViewBindingTablet");
                            throw null;
                        }
                        g0Var.f9756i.f9774i.clearFocus();
                    } else {
                        e0 e0Var = a0Var.f12131o;
                        if (e0Var == null) {
                            gi.k.Z("listViewBinding");
                            throw null;
                        }
                        e0Var.f9738i.f9774i.clearFocus();
                    }
                } else if (numValueOf != null) {
                    numValueOf.intValue();
                }
                return nVar;
        }
    }
}
