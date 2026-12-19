package jc;

import android.content.Intent;
import android.view.View;
import android.widget.EditText;
import androidx.appcompat.widget.b3;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.util.GroupTask;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneEditContent;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import java.util.Map;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import of.b5;

/* JADX INFO: loaded from: classes2.dex */
public final class q1 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15372e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f15373h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ q1(int i6, Object obj) {
        super(1);
        this.f15372e = i6;
        this.f15373h = obj;
    }

    public final ComponentKey a(ItemData itemData) {
        int i6 = this.f15372e;
        Object obj = this.f15373h;
        switch (i6) {
            case 2:
                gi.k.l(itemData, "it");
                ((ld.c) obj).getClass();
                break;
            default:
                gi.k.l(itemData, "it");
                ((ld.d) obj).getClass();
                break;
        }
        return ld.f.c(itemData);
    }

    public final void b(androidx.activity.result.a aVar) {
        Integer numValueOf;
        String stringExtra;
        String stringExtra2;
        int i6 = this.f15372e;
        String str = "";
        Object obj = this.f15373h;
        switch (i6) {
            case 15:
                oj.k kVar = (oj.k) obj;
                LogTagBuildersKt.info(kVar, "resultCallback: code = " + (aVar != null ? Integer.valueOf(aVar.f672e) : null));
                numValueOf = aVar != null ? Integer.valueOf(aVar.f672e) : null;
                if (numValueOf != null && numValueOf.intValue() == -1) {
                    Intent intent = aVar.f673h;
                    if (intent != null && (stringExtra2 = intent.getStringExtra("query")) != null) {
                        str = stringExtra2;
                    }
                    if (((Boolean) kVar.f19453h.f7803x.getValue()).booleanValue()) {
                        kVar.f19453h.i(str);
                        EditText editText = kVar.f19463r;
                        if (editText != null) {
                            editText.setText(str);
                        }
                        EditText editText2 = kVar.f19463r;
                        if (editText2 != null) {
                            editText2.setSelection(str.length());
                        }
                    }
                    break;
                } else if (numValueOf != null) {
                    numValueOf.intValue();
                    break;
                }
                break;
            default:
                qk.c cVar = (qk.c) obj;
                LogTagBuildersKt.info(cVar, "resultCallback: code = " + (aVar != null ? Integer.valueOf(aVar.f672e) : null));
                numValueOf = aVar != null ? Integer.valueOf(aVar.f672e) : null;
                if (numValueOf != null && numValueOf.intValue() == -1) {
                    Intent intent2 = aVar.f673h;
                    if (intent2 != null && (stringExtra = intent2.getStringExtra("query")) != null) {
                        str = stringExtra;
                    }
                    if (gi.k.d(cVar.f20980h.w.getValue(), Boolean.TRUE)) {
                        cVar.f20980h.q(str);
                        EditText editText3 = cVar.f20987o;
                        if (editText3 != null) {
                            editText3.setText(str);
                        }
                        EditText editText4 = cVar.f20987o;
                        if (editText4 != null) {
                            editText4.setSelection(str.length());
                        }
                    }
                }
                break;
        }
    }

    public final void c(hn.a aVar) {
        int i6 = this.f15372e;
        Object obj = this.f15373h;
        switch (i6) {
            case 22:
                gi.k.m(aVar, "$receiver");
                hn.a.a(aVar, SALogging.Constants.Detail.KEY_TYPE, jn.d1.f15765a);
                hn.a.a(aVar, "value", zn.a.f("kotlinx.serialization.Polymorphic<" + ((kotlin.jvm.internal.e) ((gn.e) obj).f12576b).b() + '>', hn.i.f13978a, new hn.g[0], dn.i.f9117i));
                break;
            default:
                gi.k.m(aVar, "$receiver");
                jn.e1 e1Var = (jn.e1) obj;
                hn.a.a(aVar, "first", e1Var.f15772b.getDescriptor());
                hn.a.a(aVar, "second", e1Var.f15773c.getDescriptor());
                hn.a.a(aVar, "third", e1Var.f15774d.getDescriptor());
                break;
        }
    }

    public final void invoke(View view) {
        int i6 = this.f15372e;
        Object obj = this.f15373h;
        switch (i6) {
            case 5:
                gi.k.m(view, "it");
                se.j jVar = (se.j) obj;
                jVar.C = view;
                jVar.I();
                break;
            default:
                gi.k.m(view, "view");
                WorkspaceCellLayout.i(view, (WorkspaceCellLayout) obj);
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        String strA;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f15372e;
        boolean z2 = false;
        Object obj2 = this.f15373h;
        switch (i6) {
            case 0:
                yc.g gVar = (yc.g) obj;
                gi.k.m(gVar, "it");
                return Boolean.valueOf(gi.k.d(gVar, (yc.g) obj2));
            case 1:
                od.a aVar = (od.a) obj;
                gi.k.m(aVar, "added");
                AppItem appItem = aVar.f18927a;
                od.a aVar2 = (od.a) obj2;
                if (gi.k.d(appItem.getComponent().getComponentName(), aVar2.f18927a.getComponent().getComponentName()) && gi.k.d(appItem.getComponent().getUser(), aVar2.f18927a.getComponent().getUser())) {
                    z2 = true;
                }
                return Boolean.valueOf(z2);
            case 2:
                return a((ItemData) obj);
            case 3:
                return a((ItemData) obj);
            case 4:
                GroupTask groupTask = (GroupTask) obj;
                SettingsKey settingsKey = ld.j.f16866s;
                ((ld.j) obj2).getClass();
                return Boolean.valueOf(groupTask == null || groupTask.getTask1().topActivity == null);
            case 5:
                invoke((View) obj);
                return nVar;
            case 6:
                TaskListViewModel taskListViewModel = (TaskListViewModel) obj2;
                taskListViewModel.X.setValue(taskListViewModel.e());
                return nVar;
            case 7:
                ye.a aVar3 = (ye.a) obj;
                gi.k.m(aVar3, "it");
                return Boolean.valueOf(aVar3.f26097a == ((ye.g) obj2).a().f26097a);
            case 8:
                ItemGroupData itemGroupData = (ItemGroupData) obj;
                gi.k.m(itemGroupData, "it");
                return Boolean.valueOf(itemGroupData.getRank() != ((kotlin.jvm.internal.x) obj2).f16617e);
            case 9:
                AppItem appItem2 = (AppItem) obj;
                gi.k.m(appItem2, "appItem");
                jf.q qVar = (jf.q) obj2;
                appItem2.getComponent().updateSuspendState(qVar.f15626n);
                appItem2.getIconState().setValue(qVar.B.getIconState(appItem2.getComponent()));
                return new lf.b0(appItem2, -1, -1, -1);
            case 10:
                MinusOneEditContent minusOneEditContent = (MinusOneEditContent) obj;
                gi.k.m(minusOneEditContent, "it");
                return Boolean.valueOf(gi.k.d(minusOneEditContent, (MinusOneEditContent) obj2));
            case 11:
                invoke((View) obj);
                return nVar;
            case 12:
                IconStyle iconStyle = (IconStyle) obj;
                gi.k.m(iconStyle, "style");
                ((b5) obj2).f18970o.changeWhiteBgTextColor(iconStyle, 1);
                return nVar;
            case 13:
                lf.i0 i0Var = (lf.i0) obj;
                gi.k.m(i0Var, ParserConstants.TAG_ITEM);
                return Boolean.valueOf(i0Var.getId() == ((DragItem) obj2).getItem().getId());
            case 14:
                View view = (View) obj;
                gi.k.m(view, "it");
                AvailableListViewModel availableListViewModelA = ((oj.g) obj2).a();
                availableListViewModelA.getClass();
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(availableListViewModelA), null, null, new pj.e(view, availableListViewModelA, null), 3, null);
                return Boolean.TRUE;
            case 15:
                b((androidx.activity.result.a) obj);
                return nVar;
            case 16:
                b((androidx.activity.result.a) obj);
                return nVar;
            case 17:
                return obj == ((nm.a) obj2) ? "(this Collection)" : String.valueOf(obj);
            case 18:
                bn.r rVar = (bn.r) obj;
                gi.k.m(rVar, "it");
                ((kotlin.jvm.internal.c0) obj2).getClass();
                int i10 = rVar.f3910a;
                if (i10 == 0) {
                    return "*";
                }
                bn.p pVar = rVar.f3911b;
                kotlin.jvm.internal.c0 c0Var = pVar instanceof kotlin.jvm.internal.c0 ? (kotlin.jvm.internal.c0) pVar : null;
                String strValueOf = (c0Var == null || (strA = c0Var.a(true)) == null) ? String.valueOf(pVar) : strA;
                int iG = b3.g(i10);
                if (iG == 0) {
                    return strValueOf;
                }
                if (iG == 1) {
                    return "in ".concat(strValueOf);
                }
                if (iG == 2) {
                    return "out ".concat(strValueOf);
                }
                throw new androidx.fragment.app.y();
            case 19:
                nm.r rVar2 = (nm.r) obj;
                gi.k.m(rVar2, "it");
                return (Boolean) ((um.e) obj2).invoke(Integer.valueOf(rVar2.f18316a), rVar2.f18317b);
            case 20:
            default:
                c((hn.a) obj);
                return nVar;
            case 21:
                an.c cVar = (an.c) obj;
                gi.k.m(cVar, "it");
                return dn.n.G0((CharSequence) obj2, cVar);
            case 22:
                c((hn.a) obj);
                return nVar;
            case 23:
                int iIntValue = ((Number) obj).intValue();
                StringBuilder sb2 = new StringBuilder();
                hn.h hVar = (hn.h) obj2;
                sb2.append(hVar.f13969b[iIntValue]);
                sb2.append(": ");
                sb2.append(hVar.f13970c[iIntValue].a());
                return sb2.toString();
            case 24:
                Map.Entry entry = (Map.Entry) obj;
                gi.k.m(entry, "it");
                return ((String) entry.getKey()) + ": " + ((jn.r0) obj2).h(((Number) entry.getValue()).intValue()).a();
        }
    }
}
