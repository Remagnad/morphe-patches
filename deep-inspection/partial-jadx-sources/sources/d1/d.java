package d1;

import android.content.Context;
import android.database.Cursor;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Log;
import android.widget.Filter;
import androidx.appcompat.widget.SearchView;
import androidx.appcompat.widget.c4;
import androidx.picker.model.AppData$ListCheckBoxAppDataBuilder;
import androidx.recyclerview.widget.t;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.sec.android.app.launcher.R;
import f.u0;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import nm.m;
import p2.e;
import p2.h;

/* JADX INFO: loaded from: classes.dex */
public final class d extends Filter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8268a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f8269b;

    public d(c cVar) {
        this.f8269b = cVar;
    }

    @Override // android.widget.Filter
    public final CharSequence convertResultToString(Object obj) {
        switch (this.f8268a) {
            case 0:
                return ((c4) ((c) this.f8269b)).c((Cursor) obj);
            default:
                return super.convertResultToString(obj);
        }
    }

    /* JADX WARN: Code duplicated, block: B:20:0x003f  */
    /* JADX WARN: Code duplicated, block: B:73:0x0193  */
    /* JADX WARN: Code duplicated, block: B:76:0x01b4 A[LOOP:1: B:74:0x01ae->B:76:0x01b4, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:80:0x0208  */
    /* JADX WARN: Code duplicated, block: B:82:0x020e  */
    @Override // android.widget.Filter
    public final Filter.FilterResults performFiltering(CharSequence charSequence) {
        ArrayList arrayListF0;
        ArrayList<e> arrayListB;
        ArrayList arrayListB2;
        ArrayList arrayList;
        boolean z2;
        Cursor cursorG;
        int i6 = this.f8268a;
        String string = "";
        Object obj = this.f8269b;
        switch (i6) {
            case 0:
                c4 c4Var = (c4) ((c) obj);
                if (charSequence != null) {
                    c4Var.getClass();
                    string = charSequence.toString();
                }
                SearchView searchView = c4Var.f1001q;
                if (searchView.getVisibility() == 0 && searchView.getWindowVisibility() == 0) {
                    try {
                        cursorG = c4Var.g(c4Var.f1002r, string);
                        if (cursorG != null) {
                            cursorG.getCount();
                        } else {
                            cursorG = null;
                        }
                    } catch (RuntimeException e3) {
                        Log.w("SuggestionsAdapter", "Search suggestions query threw an exception.", e3);
                    }
                    break;
                } else {
                    cursorG = null;
                }
                Filter.FilterResults filterResults = new Filter.FilterResults();
                if (cursorG != null) {
                    filterResults.count = cursorG.getCount();
                    filterResults.values = cursorG;
                } else {
                    filterResults.count = 0;
                    filterResults.values = null;
                }
                return filterResults;
            default:
                String string2 = charSequence.toString();
                Filter.FilterResults filterResults2 = new Filter.FilterResults();
                ArrayList arrayList2 = new ArrayList();
                t1.c cVar = (t1.c) obj;
                ArrayList arrayList3 = cVar.f22699e;
                Context context = cVar.f22704l;
                ArrayList<h> arrayList4 = new ArrayList(arrayList3);
                if (string2.isEmpty()) {
                    cVar.f22705m = "";
                    ArrayList arrayList5 = new ArrayList();
                    ArrayList arrayList6 = new ArrayList();
                    for (h hVar : arrayList4) {
                        if (hVar instanceof e) {
                            arrayList6.addAll(((e) hVar).f19590c);
                        } else if ((hVar instanceof p2.c) && arrayList6.contains(hVar)) {
                            ((p2.c) hVar).f19587g.setValue(cVar.f22705m);
                        }
                        arrayList5.add(hVar);
                    }
                    arrayList2.addAll(arrayList5);
                } else {
                    cVar.f22705m = string2;
                    String[] strArr = j2.a.f14717a;
                    ArrayList arrayList7 = new ArrayList();
                    Bundle bundle = new Bundle();
                    bundle.putString("android:query-arg-sql-selection", string2);
                    try {
                        Cursor cursorQuery = context.getContentResolver().query(j2.a.f14718b, null, bundle, null);
                        if (cursorQuery == null) {
                            if (cursorQuery != null) {
                            }
                            arrayListF0 = m.F0(arrayList4, e.class);
                            ArrayList arrayListF1 = m.F0(arrayList4, p2.c.class);
                            arrayListB = cVar.b(arrayListF0, arrayList7);
                            arrayListB2 = cVar.b(arrayListF1, arrayList7);
                            if (!arrayListB.isEmpty()) {
                                arrayList2.add(t1.c.a(context.getResources().getString(R.string.title_categories), arrayListB));
                                arrayList = new ArrayList();
                                for (final e eVar : arrayListB) {
                                    AppData$ListCheckBoxAppDataBuilder appData$ListCheckBoxAppDataBuilder = new AppData$ListCheckBoxAppDataBuilder(eVar.f19588a.f18536a);
                                    o2.a aVar = eVar.f19588a;
                                    n2.e eVar2 = (n2.e) appData$ListCheckBoxAppDataBuilder.setLabel(aVar.f18538c).setIcon(aVar.f18537b).setSelected(eVar.f19589b.isSelected()).build();
                                    arrayList.add(new p2.c(eVar2, new l2.b(new t1.b(eVar2, eVar2), new Flow() { // from class: t1.a
                                        @Override // kotlinx.coroutines.flow.Flow
                                        public final Object collect(FlowCollector flowCollector, Continuation continuation) {
                                            return eVar.f19588a.f18537b;
                                        }
                                    }), eVar.f19589b, -1, null));
                                }
                                arrayList2.addAll(arrayList);
                            }
                            if (!arrayListB2.isEmpty()) {
                                if (arrayListF0.size() > 0) {
                                    arrayList2.add(t1.c.a(context.getResources().getString(R.string.title_apps), arrayListB2));
                                }
                                arrayList2.addAll(arrayListB2);
                            }
                        } else {
                            try {
                                if (cursorQuery.moveToFirst()) {
                                    do {
                                        int columnIndex = cursorQuery.getColumnIndex(SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                                        int columnIndex2 = cursorQuery.getColumnIndex(ExternalMethodEvent.COMPONENT_NAME);
                                        int columnIndex3 = cursorQuery.getColumnIndex(ParserConstants.ATTR_PACKAGE_NAME);
                                        int columnIndex4 = cursorQuery.getColumnIndex("user");
                                        if (columnIndex == -1 || columnIndex2 == -1 || columnIndex3 == -1) {
                                            z2 = false;
                                            Log.e("InitialSearchUtils", String.format("Can't find columnIndex (%s : %d, %s : %d, %s : %d)", SharedDataConstants.STACKED_WIDGET_LABEL_KEY, Integer.valueOf(columnIndex), ExternalMethodEvent.COMPONENT_NAME, Integer.valueOf(columnIndex2), ParserConstants.ATTR_PACKAGE_NAME, Integer.valueOf(columnIndex3)));
                                        } else {
                                            String string3 = cursorQuery.getString(columnIndex2);
                                            String string4 = cursorQuery.getString(columnIndex3);
                                            String string5 = cursorQuery.getString(columnIndex4);
                                            Parcelable.Creator<n2.c> creator = n2.c.CREATOR;
                                            arrayList7.add(e2.b.g(string4, Integer.parseInt(string5), string3));
                                            z2 = false;
                                        }
                                    } while (cursorQuery.moveToNext());
                                }
                            } catch (Throwable th2) {
                                try {
                                    cursorQuery.close();
                                    throw th2;
                                } catch (Throwable th3) {
                                    th2.addSuppressed(th3);
                                    throw th2;
                                }
                            }
                        }
                        cursorQuery.close();
                    } catch (Exception e10) {
                        Log.d("InitialSearchUtils", "Fail to get application query result: " + e10);
                    }
                    arrayListF0 = m.F0(arrayList4, e.class);
                    ArrayList arrayListF2 = m.F0(arrayList4, p2.c.class);
                    arrayListB = cVar.b(arrayListF0, arrayList7);
                    arrayListB2 = cVar.b(arrayListF2, arrayList7);
                    if (!arrayListB.isEmpty()) {
                        arrayList2.add(t1.c.a(context.getResources().getString(R.string.title_categories), arrayListB));
                        arrayList = new ArrayList();
                        while (r2.hasNext()) {
                            AppData$ListCheckBoxAppDataBuilder appData$ListCheckBoxAppDataBuilder2 = new AppData$ListCheckBoxAppDataBuilder(eVar.f19588a.f18536a);
                            o2.a aVar2 = eVar.f19588a;
                            n2.e eVar3 = (n2.e) appData$ListCheckBoxAppDataBuilder2.setLabel(aVar2.f18538c).setIcon(aVar2.f18537b).setSelected(eVar.f19589b.isSelected()).build();
                            arrayList.add(new p2.c(eVar3, new l2.b(new t1.b(eVar3, eVar3), new Flow() { // from class: t1.a
                                @Override // kotlinx.coroutines.flow.Flow
                                public final Object collect(FlowCollector flowCollector, Continuation continuation) {
                                    return eVar.f19588a.f18537b;
                                }
                            }), eVar.f19589b, -1, null));
                        }
                        arrayList2.addAll(arrayList);
                    }
                    if (!arrayListB2.isEmpty()) {
                        if (arrayListF0.size() > 0) {
                            arrayList2.add(t1.c.a(context.getResources().getString(R.string.title_apps), arrayListB2));
                        }
                        arrayList2.addAll(arrayListB2);
                    }
                }
                filterResults2.values = arrayList2;
                return filterResults2;
        }
    }

    @Override // android.widget.Filter
    public final void publishResults(CharSequence charSequence, Filter.FilterResults filterResults) {
        int i6 = this.f8268a;
        Object obj = this.f8269b;
        switch (i6) {
            case 0:
                c cVar = (c) obj;
                Cursor cursor = ((b) cVar).f8263i;
                Object obj2 = filterResults.values;
                if (obj2 != null && obj2 != cursor) {
                    ((c4) cVar).b((Cursor) obj2);
                    break;
                }
                break;
            default:
                ArrayList<h> arrayList = (ArrayList) filterResults.values;
                for (h hVar : arrayList) {
                    if (hVar instanceof p2.c) {
                        ((p2.c) hVar).f19587g.setValue(((t1.c) obj).f22705m);
                    }
                }
                t1.c cVar2 = (t1.c) obj;
                ArrayList arrayList2 = cVar2.f22700h;
                t tVarG = k9.a.g(new t1.e(arrayList2, arrayList, 0));
                arrayList2.clear();
                arrayList2.addAll(arrayList);
                tVarG.a(new u0(cVar2));
                androidx.picker.widget.t tVar = cVar2.f22707o;
                if (tVar != null) {
                    tVar.a(cVar2.getItemCount());
                }
                break;
        }
    }

    public d(t1.c cVar) {
        this.f8269b = cVar;
    }
}
