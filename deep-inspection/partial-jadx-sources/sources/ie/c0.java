package ie;

import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.Message;
import android.text.BidiFormatter;
import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import android.widget.Toast;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.t2;
import com.samsung.app.honeyspace.edge.CocktailBarService;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import com.samsung.app.honeyspace.edge.cocktailsettings.SplashEdgeSetting;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.PanelSearchActivity;
import com.samsung.app.honeyspace.edge.routine.EdgePanelRoutineProvider;
import com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider;
import com.samsung.app.honeyspace.edge.settings.PanelManagerProvider;
import com.samsung.app.honeyspace.edge.settings.RetailResetReceiver;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class c0 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14324e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f14325h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f14326i;

    public /* synthetic */ c0(int i6, Object obj, Object obj2) {
        this.f14324e = i6;
        this.f14325h = obj;
        this.f14326i = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:85:0x0201 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:86:0x0203  */
    @Override // java.lang.Runnable
    public final void run() {
        View view;
        boolean z2;
        int i6 = this.f14324e;
        Object obj = this.f14326i;
        Object obj2 = this.f14325h;
        switch (i6) {
            case 0:
                j0 j0Var = (j0) obj2;
                kotlin.jvm.internal.x xVar = (kotlin.jvm.internal.x) obj;
                gi.k.m(j0Var, "this$0");
                gi.k.m(xVar, "$position");
                t2 t2VarFindViewHolderForLayoutPosition = j0Var.findViewHolderForLayoutPosition(xVar.f16617e);
                if (t2VarFindViewHolderForLayoutPosition == null || (view = t2VarFindViewHolderForLayoutPosition.itemView) == null) {
                    return;
                }
                view.requestFocus();
                return;
            case 1:
                ((wh.b) obj2).setCommandImpl((rh.a) obj);
                return;
            case 2:
                gi.a aVar = (gi.a) obj2;
                Message message = (Message) obj;
                gi.k.m(aVar, "this$0");
                gi.k.m(message, "$msg");
                aVar.f12228h.c(message);
                return;
            case 3:
                oj.k kVar = (oj.k) obj2;
                String str = (String) obj;
                gi.k.m(kVar, "this$0");
                gi.k.m(str, "$searchText");
                AvailableListViewModel availableListViewModel = kVar.f19453h;
                if (((Boolean) availableListViewModel.f7803x.getValue()).booleanValue()) {
                    availableListViewModel.i(str);
                    return;
                }
                return;
            case 4:
                SplashEdgeSetting splashEdgeSetting = (SplashEdgeSetting) obj2;
                String str2 = (String) obj;
                int i10 = SplashEdgeSetting.f7918e;
                tm.a.k0(splashEdgeSetting.getBaseContext());
                ArrayList arrayListI = tm.a.I(splashEdgeSetting.getBaseContext(), 2);
                ArrayList<yj.b> arrayListI2 = tm.a.I(splashEdgeSetting.getBaseContext(), 1);
                ArrayList<yj.b> arrayList = new ArrayList();
                for (yj.b bVar : arrayListI2) {
                    if (bVar.f().equals(str2) && !bVar.f26159q) {
                        arrayList.add(bVar);
                    }
                }
                if (arrayList.isEmpty()) {
                    splashEdgeSetting.a(0, null);
                    return;
                }
                if (!(zn.a.u(splashEdgeSetting.getBaseContext()) == 1)) {
                    Log.i("Edge.SplashEdgeSetting", " Edge Panel is off");
                    splashEdgeSetting.a(1, ((yj.b) arrayList.get(0)).f26153k);
                    return;
                }
                if (arrayList.size() > 10 - arrayListI.size()) {
                    splashEdgeSetting.a(2, null);
                    return;
                }
                arrayListI.addAll(arrayList);
                tm.a.v0(splashEdgeSetting.getBaseContext(), arrayListI);
                k9.c.w0(splashEdgeSetting.getBaseContext(), arrayListI);
                Cursor cursorQuery = splashEdgeSetting.getContentResolver().query(EdgeSettingProvider.f8077r, null, null, null, null);
                if (cursorQuery != null) {
                    try {
                        if (cursorQuery.getCount() == 0 || !cursorQuery.moveToFirst()) {
                            if (cursorQuery != null) {
                                cursorQuery.close();
                            }
                            z2 = false;
                        } else {
                            z2 = cursorQuery.getInt(0) == 1;
                            cursorQuery.close();
                        }
                    } catch (Throwable th2) {
                        try {
                            cursorQuery.close();
                            break;
                        } catch (Throwable th3) {
                            th2.addSuppressed(th3);
                        }
                        throw th2;
                    }
                } else {
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                    z2 = false;
                }
                if (!z2) {
                    Context baseContext = splashEdgeSetting.getBaseContext();
                    int i11 = ((yj.b) arrayList.get(0)).f26149e;
                    Bundle bundle = new Bundle();
                    bundle.putInt("cocktailId", i11);
                    baseContext.getContentResolver().call(PanelManagerProvider.f8081e, "postShowPanelItem", (String) null, bundle);
                    boolean zM = hk.y.m(splashEdgeSetting.getBaseContext());
                    BidiFormatter bidiFormatter = BidiFormatter.getInstance(zM);
                    StringBuilder sb2 = new StringBuilder();
                    int size = arrayList.size();
                    int i12 = 0;
                    for (yj.b bVar2 : arrayList) {
                        bVar2.f26159q = true;
                        sb2.append(bVar2.f26156n);
                        i12++;
                        if (i12 < size) {
                            sb2.append(", ");
                        }
                    }
                    Toast.makeText(splashEdgeSetting, String.format(Locale.getDefault(), BidiFormatter.getInstance(zM).unicodeWrap(splashEdgeSetting.getString(R.string.settings_edge_panel_added)), bidiFormatter.unicodeWrap(sb2.toString())), 0).show();
                }
                splashEdgeSetting.a(0, ((yj.b) arrayList.get(0)).f26153k);
                return;
            case 5:
                sj.o oVar = (sj.o) obj2;
                String str3 = (String) obj;
                oVar.getClass();
                if (TextUtils.isEmpty(str3)) {
                    return;
                }
                PanelSearchActivity panelSearchActivity = oVar.f22600e;
                panelSearchActivity.getContentResolver().delete(sj.e.f22575a, "word LIKE ?", new String[]{str3});
                boolean z3 = PanelSearchActivity.L;
                panelSearchActivity.k();
                return;
            case 6:
                qk.c cVar = (qk.c) obj2;
                String str4 = (String) obj;
                gi.k.m(cVar, "this$0");
                gi.k.m(str4, "$searchText");
                cVar.f20980h.q(str4);
                return;
            case 7:
                RecyclerView recyclerView = (RecyclerView) obj2;
                Integer num = (Integer) obj;
                gi.k.m(recyclerView, "$this_apply");
                androidx.recyclerview.widget.k1 adapter = recyclerView.getAdapter();
                gi.k.k(adapter, "null cannot be cast to non-null type com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentAdapter");
                qk.b bVar3 = (qk.b) adapter;
                gi.k.l(num, "it");
                bVar3.f20977z = num.intValue();
                bVar3.notifyDataSetChanged();
                return;
            case 8:
                tk.h hVar = (tk.h) obj2;
                String str5 = (String) obj;
                Toast toast = hVar.f23311b;
                if (toast != null) {
                    toast.cancel();
                }
                Toast toastMakeText = Toast.makeText(hVar.f23310a, str5, 0);
                hVar.f23311b = toastMakeText;
                toastMakeText.show();
                return;
            case 9:
                EdgePanelRoutineProvider edgePanelRoutineProvider = (EdgePanelRoutineProvider) obj2;
                int i13 = EdgePanelRoutineProvider.f8048h;
                edgePanelRoutineProvider.getClass();
                String[] strArrSplit = ((String) obj).split(";");
                if (strArrSplit.length > 0 && TextUtils.equals(strArrSplit[0], "0")) {
                    if (zn.a.I(edgePanelRoutineProvider.getContext())) {
                        zn.a.a0(edgePanelRoutineProvider.getContext(), 0);
                        return;
                    }
                    return;
                }
                if (strArrSplit.length <= 0 || !TextUtils.equals(strArrSplit[0], "1")) {
                    return;
                }
                if (!zn.a.I(edgePanelRoutineProvider.getContext()) && !zn.a.K(edgePanelRoutineProvider.getContext())) {
                    edgePanelRoutineProvider.getContext().startService(new Intent(edgePanelRoutineProvider.getContext(), (Class<?>) CocktailBarService.class));
                    zn.a.a0(edgePanelRoutineProvider.getContext(), 1);
                }
                ArrayList arrayList2 = new ArrayList(Arrays.asList(strArrSplit));
                arrayList2.remove(0);
                Context context = edgePanelRoutineProvider.getContext();
                ArrayList arrayListC = EdgePanelRoutineProvider.c(context, arrayList2);
                if (context == null) {
                    return;
                }
                try {
                    wk.g gVarD = wk.a.d(context);
                    wk.i iVarE = wk.a.e(context);
                    if (gVarD != null && iVarE != null) {
                        gVarD.n(2, true, arrayListC);
                        iVarE.r(arrayListC);
                        return;
                    }
                    return;
                } catch (IllegalArgumentException | IllegalStateException e3) {
                    Log.e("Edge.EdgePanelRoutineProvider", "updateSelectedPanel " + e3.toString());
                    return;
                }
            case 10:
                Uri uri = PanelManagerProvider.f8081e;
                ((wk.i) obj2).r(((Bundle) obj).getParcelableArrayList("panelInfoList"));
                return;
            default:
                Context context2 = (Context) obj2;
                int i14 = RetailResetReceiver.f8082a;
                oc.a.r().getClass();
                oc.a.C(context2, "Edge.RetailResetReceiver", "startService : RetailResetReceiver");
                context2.startService((Intent) obj);
                return;
        }
    }
}
