package sj;

import android.content.ComponentName;
import android.content.Context;
import android.database.CharArrayBuffer;
import android.os.AsyncTask;
import android.os.Bundle;
import android.util.Log;
import android.view.ViewGroup;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.PanelSearchActivity;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends AsyncTask {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22602a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f22603b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f22604c;

    public /* synthetic */ q(int i6, Object obj, Object obj2) {
        this.f22602a = i6;
        this.f22604c = obj;
        this.f22603b = obj2;
    }

    public final ArrayList a() {
        ArrayList<tk.d> arrayListA;
        boolean z2;
        int i6 = this.f22602a;
        Object obj = this.f22603b;
        Object obj2 = this.f22604c;
        switch (i6) {
            case 0:
                try {
                    arrayListA = ((PanelSearchActivity) obj2).f7962l.a((String) obj);
                    break;
                } catch (Exception e3) {
                    e3.printStackTrace();
                    arrayListA = null;
                }
                PanelSearchActivity panelSearchActivity = (PanelSearchActivity) obj2;
                tm.a.k0(panelSearchActivity.getBaseContext());
                ArrayList<yj.b> arrayListI = tm.a.I(panelSearchActivity.getBaseContext(), 1);
                if (arrayListA == null) {
                    return new ArrayList();
                }
                for (yj.b bVar : arrayListI) {
                    for (tk.d dVar : arrayListA) {
                        ComponentName componentName = bVar.f26153k;
                        if (componentName != null && componentName.getPackageName().equals(dVar.f23278d)) {
                            arrayListA.remove(dVar);
                        }
                        break;
                    }
                }
                return arrayListA;
            default:
                ArrayList arrayList = new ArrayList();
                ArrayList<yj.b> arrayList2 = new ArrayList();
                PanelSearchActivity panelSearchActivity2 = (PanelSearchActivity) obj2;
                panelSearchActivity2.f7975z.clear();
                tm.a.k0(panelSearchActivity2.getBaseContext());
                ArrayList<yj.b> arrayListI2 = tm.a.I(panelSearchActivity2.getBaseContext(), 2);
                ArrayList<yj.b> arrayListI3 = tm.a.I(panelSearchActivity2.getBaseContext(), 1);
                for (yj.b bVar2 : arrayListI2) {
                    if (PanelSearchActivity.L) {
                        Log.i("Edge.PanelSearchActivity", "updateList selected " + bVar2.a());
                    }
                    bVar2.f26159q = true;
                    arrayList2.add(bVar2);
                }
                for (yj.b bVar3 : arrayListI3) {
                    Iterator it = arrayListI2.iterator();
                    while (true) {
                        if (it.hasNext()) {
                            if (bVar3.a().equals(((yj.b) it.next()).a())) {
                                z2 = true;
                            }
                        } else {
                            z2 = false;
                        }
                    }
                    if (!z2) {
                        if (PanelSearchActivity.L) {
                            Log.i("Edge.PanelSearchActivity", "updateList available " + bVar3.a());
                        }
                        bVar3.f26159q = false;
                        arrayList2.add(bVar3);
                    }
                }
                for (yj.b bVar4 : arrayList2) {
                    String str = bVar4.f26156n;
                    if (str != null) {
                        String str2 = (String) obj;
                        if (!str.toLowerCase().contains(str2.toLowerCase())) {
                            CharArrayBuffer charArrayBufferA0 = gi.k.a0(str);
                            if (t5.f.a(str2).matcher(new String(charArrayBufferA0.data, 0, charArrayBufferA0.sizeCopied)).find()) {
                            }
                        }
                        arrayList.add(new k(bVar4, new ik.g(bVar4)));
                    }
                }
                panelSearchActivity2.f7975z.addAll(arrayList2);
                return arrayList;
        }
    }

    public final void b(ArrayList arrayList) {
        int i6 = this.f22602a;
        Object obj = this.f22603b;
        Object obj2 = this.f22604c;
        switch (i6) {
            case 0:
                super.onPostExecute(arrayList);
                Log.i("GalaxyAppsSearchTask", "onPostExecute " + arrayList.size());
                if (arrayList.isEmpty()) {
                    PanelSearchActivity panelSearchActivity = (PanelSearchActivity) obj2;
                    ViewGroup.LayoutParams layoutParams = panelSearchActivity.f7972v.getLayoutParams();
                    layoutParams.height = panelSearchActivity.getResources().getDimensionPixelSize(R.dimen.settings_galaxy_apps_list_height_no_result);
                    panelSearchActivity.f7972v.setLayoutParams(layoutParams);
                    panelSearchActivity.f7963m.setVisibility(4);
                    panelSearchActivity.C.setVisibility(0);
                } else {
                    PanelSearchActivity panelSearchActivity2 = (PanelSearchActivity) obj2;
                    ViewGroup.LayoutParams layoutParams2 = panelSearchActivity2.f7972v.getLayoutParams();
                    layoutParams2.height = panelSearchActivity2.getResources().getDimensionPixelSize(R.dimen.settings_galaxy_apps_list_height);
                    panelSearchActivity2.f7972v.setLayoutParams(layoutParams2);
                    panelSearchActivity2.f7963m.setVisibility(0);
                }
                PanelSearchActivity panelSearchActivity3 = (PanelSearchActivity) obj2;
                panelSearchActivity3.E.setVisibility(4);
                b bVar = panelSearchActivity3.f7964n;
                bVar.f22568j = (String) obj;
                bVar.f22566h = arrayList;
                bVar.notifyDataSetChanged();
                break;
            default:
                super.onPostExecute(arrayList);
                Log.i("InstalledSearchTask", "onPostExecute " + arrayList.size());
                if (arrayList.isEmpty()) {
                    PanelSearchActivity panelSearchActivity4 = (PanelSearchActivity) obj2;
                    ViewGroup.LayoutParams layoutParams3 = panelSearchActivity4.f7971u.getLayoutParams();
                    layoutParams3.height = panelSearchActivity4.getResources().getDimensionPixelSize(R.dimen.settings_installed_list_height_no_result);
                    panelSearchActivity4.f7971u.setLayoutParams(layoutParams3);
                    panelSearchActivity4.B.setVisibility(0);
                    panelSearchActivity4.f7965o.setVisibility(4);
                } else {
                    PanelSearchActivity panelSearchActivity5 = (PanelSearchActivity) obj2;
                    ViewGroup.LayoutParams layoutParams4 = panelSearchActivity5.f7971u.getLayoutParams();
                    layoutParams4.height = panelSearchActivity5.getResources().getDimensionPixelSize(R.dimen.settings_installed_list_height);
                    panelSearchActivity5.f7971u.setLayoutParams(layoutParams4);
                    panelSearchActivity5.f7965o.setVisibility(0);
                    panelSearchActivity5.B.setVisibility(4);
                }
                PanelSearchActivity panelSearchActivity6 = (PanelSearchActivity) obj2;
                panelSearchActivity6.D.setVisibility(4);
                l lVar = panelSearchActivity6.f7966p;
                lVar.f22596m = (String) obj;
                lVar.f22591h = arrayList;
                lVar.f22592i = panelSearchActivity6.f7975z;
                lVar.notifyDataSetChanged();
                break;
        }
    }

    @Override // android.os.AsyncTask
    public final Object doInBackground(Object[] objArr) {
        switch (this.f22602a) {
            case 0:
                return a();
            case 1:
                return a();
            default:
                Object obj = this.f22603b;
                Object obj2 = this.f22604c;
                try {
                    Bundle bundle = new Bundle();
                    wk.n.b((wk.n) obj2, (Context) obj, bundle);
                    wk.n.c((wk.n) obj2, (Context) obj, bundle);
                    wk.n.a((wk.n) obj2, (Context) obj, bundle);
                    return null;
                } catch (Exception e3) {
                    Log.e("Edge.CocktailBarSAManager", "StatusLoggingTask.doInBackground() : " + e3.toString());
                    e3.printStackTrace();
                    return null;
                }
        }
    }

    @Override // android.os.AsyncTask
    public final void onCancelled() {
        int i6 = this.f22602a;
        Object obj = this.f22604c;
        switch (i6) {
            case 0:
                super.onCancelled();
                Log.i("GalaxyAppsSearchTask", "onCancelled");
                PanelSearchActivity panelSearchActivity = (PanelSearchActivity) obj;
                panelSearchActivity.f7964n.f22566h = new ArrayList();
                panelSearchActivity.f7964n.notifyDataSetChanged();
                break;
            case 1:
                super.onCancelled();
                Log.i("InstalledSearchTask", "onCancelled");
                PanelSearchActivity panelSearchActivity2 = (PanelSearchActivity) obj;
                panelSearchActivity2.f7966p.f22591h = new ArrayList();
                panelSearchActivity2.f7966p.notifyDataSetChanged();
                break;
            default:
                super.onCancelled();
                break;
        }
    }

    @Override // android.os.AsyncTask
    public final /* bridge */ /* synthetic */ void onPostExecute(Object obj) {
        switch (this.f22602a) {
            case 0:
                b((ArrayList) obj);
                break;
            case 1:
                b((ArrayList) obj);
                break;
            default:
                super.onPostExecute(obj);
                break;
        }
    }

    @Override // android.os.AsyncTask
    public final void onPreExecute() {
        int i6 = this.f22602a;
        Object obj = this.f22604c;
        switch (i6) {
            case 0:
                super.onPreExecute();
                Log.i("GalaxyAppsSearchTask", "onPreExecute");
                PanelSearchActivity panelSearchActivity = (PanelSearchActivity) obj;
                if (!tm.a.V(panelSearchActivity.getBaseContext())) {
                    onCancelled();
                }
                panelSearchActivity.f7964n.f22566h = new ArrayList();
                panelSearchActivity.f7964n.notifyDataSetChanged();
                panelSearchActivity.E.setVisibility(0);
                panelSearchActivity.C.setVisibility(4);
                break;
            case 1:
                super.onPreExecute();
                Log.i("InstalledSearchTask", "onPreExecute");
                PanelSearchActivity panelSearchActivity2 = (PanelSearchActivity) obj;
                panelSearchActivity2.f7966p.f22591h = new ArrayList();
                panelSearchActivity2.f7966p.notifyDataSetChanged();
                panelSearchActivity2.D.setVisibility(0);
                break;
            default:
                super.onPreExecute();
                break;
        }
    }
}
