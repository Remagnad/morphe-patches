package wk;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.util.Log;
import com.honeyspace.common.log.SALogging;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingUtils;
import hk.t;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class n {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final boolean f25113b = hi.a.P0();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static n f25114c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f25115a = -1;

    public static void a(n nVar, Context context, Bundle bundle) {
        nVar.getClass();
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(SALogging.HOME_SA_STATUS_SHARED_PREFS, 0).edit();
        if (bundle.getString(SALogging.Constants.Status.ACTIVE_PANELS) != null) {
            editorEdit.putString(SALogging.Constants.Status.ACTIVE_PANELS, bundle.getString(SALogging.Constants.Status.ACTIVE_PANELS));
        }
        editorEdit.putString(SALogging.Constants.Status.USING_EDGE_PANEL, bundle.getString(SALogging.Constants.Status.USING_EDGE_PANEL));
        editorEdit.putString(SALogging.Constants.Status.USING_NUM_Of_PANELS, bundle.getString(SALogging.Constants.Status.USING_NUM_Of_PANELS));
        editorEdit.putString(SALogging.Constants.Status.DOWN_PANELS_COUNT, bundle.getString(SALogging.Constants.Status.DOWN_PANELS_COUNT));
        editorEdit.putString(SALogging.Constants.Status.DOWN_PANELS_SELECTED_COUNT, bundle.getString(SALogging.Constants.Status.DOWN_PANELS_SELECTED_COUNT));
        editorEdit.putString(SALogging.Constants.Status.USING_MOVE_FROM_ANY_SCREEN, bundle.getString(SALogging.Constants.Status.USING_MOVE_FROM_ANY_SCREEN));
        editorEdit.putString(SALogging.Constants.Status.HANDLE_COLOR_SET, bundle.getString(SALogging.Constants.Status.HANDLE_COLOR_SET));
        editorEdit.putString(SALogging.Constants.Status.HANDLER_AREA, bundle.getString(SALogging.Constants.Status.HANDLER_AREA));
        editorEdit.putString(SALogging.Constants.Status.HANDLER_POSITION, bundle.getString(SALogging.Constants.Status.HANDLER_POSITION));
        editorEdit.putString(SALogging.Constants.Status.HANDLER_TRANSPARENCY, bundle.getString(SALogging.Constants.Status.HANDLER_TRANSPARENCY));
        editorEdit.putString(SALogging.Constants.Status.HANDLER_VIBRATION, bundle.getString(SALogging.Constants.Status.HANDLER_VIBRATION));
        editorEdit.putString(SALogging.Constants.Status.HANDLER_SIZE, bundle.getString(SALogging.Constants.Status.HANDLER_SIZE));
        editorEdit.putString(SALogging.Constants.Status.HANDLER_WIDTH, bundle.getString(SALogging.Constants.Status.HANDLER_WIDTH));
        editorEdit.putString(SALogging.Constants.Status.HANDLE_COLOR_SET, bundle.getString(SALogging.Constants.Status.HANDLE_COLOR_SET));
        editorEdit.putString(SALogging.Constants.Status.SHOW_ON, bundle.getString(SALogging.Constants.Status.SHOW_ON));
        editorEdit.apply();
    }

    public static void b(n nVar, Context context, Bundle bundle) {
        boolean z2;
        nVar.getClass();
        ArrayList arrayList = new ArrayList();
        ArrayList<yj.b> arrayList2 = new ArrayList();
        g gVarD = a.d(context);
        if (gVarD != null) {
            gVarD.f();
            arrayList = gVarD.c(2);
            arrayList2 = gVarD.c(1);
        }
        Iterator it = arrayList.iterator();
        int i6 = 0;
        int i10 = 0;
        while (true) {
            boolean zHasNext = it.hasNext();
            z2 = f25113b;
            if (!zHasNext) {
                break;
            }
            yj.b bVar = (yj.b) it.next();
            if (!bVar.f26155m) {
                if (z2) {
                    Log.i("Edge.CocktailBarSAManager", "Selected downloaded panel : " + bVar.a());
                }
                i10++;
            }
        }
        for (yj.b bVar2 : arrayList2) {
            if (!arrayList.contains(bVar2) && !bVar2.f26155m) {
                if (z2) {
                    Log.i("Edge.CocktailBarSAManager", "Available downloaded panel : " + bVar2.a());
                }
                i6++;
            }
        }
        int size = arrayList.size();
        StringBuilder sb2 = new StringBuilder();
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            sb2.append(((yj.b) it2.next()).f());
            sb2.append(", ");
        }
        String string = sb2.toString();
        bundle.putString(SALogging.Constants.Status.ACTIVE_PANELS, string);
        bundle.putString(SALogging.Constants.Status.USING_EDGE_PANEL, Integer.toString(zn.a.u(context)));
        bundle.putString(SALogging.Constants.Status.USING_NUM_Of_PANELS, Integer.toString(arrayList.size()));
        bundle.putString(SALogging.Constants.Status.DOWN_PANELS_COUNT, Integer.toString(i6));
        bundle.putString(SALogging.Constants.Status.DOWN_PANELS_SELECTED_COUNT, Integer.toString(i10));
        if (z2) {
            StringBuilder sb3 = new StringBuilder("SendStatusLog... EdgePanelSettings : UsingPanel - ");
            sb3.append(zn.a.u(context));
            sb3.append(", UsingNumOfPanels - ");
            sb3.append(size);
            sb3.append(", SelectedDownPanels - ");
            sb3.append(i6 + "_" + i10);
            sb3.append(", ActivePanels - ");
            sb3.append(string);
            Log.i("Edge.CocktailBarSAManager", sb3.toString());
        }
    }

    public static void c(n nVar, Context context, Bundle bundle) {
        String str;
        String str2;
        String str3;
        nVar.getClass();
        bundle.putString(SALogging.Constants.Status.USING_MOVE_FROM_ANY_SCREEN, k9.c.o0(context) ? "1" : "0");
        bundle.putString(SALogging.Constants.Status.HANDLER_AREA, k9.c.F(context) == 1 ? "Right" : "Left");
        int iF = k9.c.F(context);
        float fL = k9.c.L(context);
        int i6 = ((((int) (fL / 10.0f)) - (((int) (fL % 10.0f)) == 0 ? 1 : 0)) * 10) + 1;
        StringBuilder sb2 = new StringBuilder("[");
        sb2.append(iF == 1 ? "R" : "L");
        sb2.append("]");
        sb2.append(i6);
        sb2.append("~");
        sb2.append(i6 + 9);
        bundle.putString(SALogging.Constants.Status.HANDLER_POSITION, sb2.toString());
        int iO = k9.c.O(context);
        if (iO == 0) {
            str = "0";
        } else {
            int i10 = (((iO / 10) - (iO % 10 == 0 ? 1 : 0)) * 10) + 1;
            str = i10 + "~" + (i10 + 9);
        }
        bundle.putString(SALogging.Constants.Status.HANDLER_TRANSPARENCY, str);
        bundle.putString(SALogging.Constants.Status.HANDLER_VIBRATION, k9.c.p0(context) ? "1" : "0");
        float fO = k9.c.O(context);
        float fN = k9.c.N(context);
        float fK = k9.c.K(context);
        float fI = k9.c.I(context);
        float f10 = (fI - fN) / 4.0f;
        float f11 = (fK - fI) / 4.0f;
        String str4 = "";
        if (fO == fN) {
            str2 = "min";
        } else if (fO < fN + f10) {
            str2 = "-4";
        } else if (fO < (f10 * 2.0f) + fN) {
            str2 = "-3";
        } else if (fO < (f10 * 3.0f) + fN) {
            str2 = "-2";
        } else if (fO < fN + fI) {
            str2 = "-1";
        } else if (fO == fI) {
            str2 = "Default";
        } else if (fO < fI + f11) {
            str2 = "+1";
        } else if (fO < (2.0f * f11) + fI) {
            str2 = "+2";
        } else if (fO < (f11 * 3.0f) + fI) {
            str2 = "+3";
        } else if (fO < fK) {
            str2 = "+4";
        } else {
            str2 = fO == fK ? "max" : "";
        }
        bundle.putString(SALogging.Constants.Status.HANDLER_SIZE, str2);
        bundle.putString(SALogging.Constants.Status.HANDLER_WIDTH, SALoggingUtils.getHandlerWidthDetail(k9.c.P(context)));
        int i11 = t.c(context).getInt("edge_handler_color_index", 12);
        switch (i11) {
            case 1:
                str4 = "2nd color";
                break;
            case 2:
                str4 = "3rd color";
                break;
            case 3:
            case 4:
            case 5:
                str4 = (i11 + 1) + "th color";
                break;
            case 6:
            case 7:
            case 8:
            case 9:
                str4 = (i11 + 2) + "th color";
                break;
            case 10:
                str4 = "Custom color";
                break;
            case 11:
                str4 = "1st color";
                break;
            case 12:
                str4 = "7th color";
                break;
        }
        bundle.putString(SALogging.Constants.Status.HANDLE_COLOR_SET, str4);
        int iG = k9.c.G(context);
        if (iG == 2) {
            str3 = SALoggingId.Common.COVER;
        } else {
            str3 = iG == 1 ? SALoggingId.Common.MAIN : SALoggingId.Common.COVER_AND_MAIN;
        }
        bundle.putString(SALogging.Constants.Status.SHOW_ON, str3);
    }

    public final void d(Context context) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - this.f25115a > 259200000) {
            Log.i("Edge.CocktailBarSAManager", "updateStatusLoggingItem: on " + jCurrentTimeMillis);
            this.f25115a = jCurrentTimeMillis;
            new sj.q(2, this, context).execute(null, null, null);
        }
    }
}
