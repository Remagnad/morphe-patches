package hk;

import android.content.ContentResolver;
import android.content.Context;
import android.database.sqlite.SQLiteException;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import android.widget.TextView;
import com.honeyspace.common.stub.StubUtils;
import com.samsung.app.honeyspace.edge.routine.EdgePanelRoutineSetting;
import com.samsung.app.honeyspace.edge.settings.CheckForUpdateProvider;
import com.sec.android.app.launcher.R;
import f3.j0;
import java.io.IOException;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.net.HttpURLConnection;
import java.util.ArrayList;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserFactory;
import w8.h0;

/* JADX INFO: loaded from: classes2.dex */
public final class z extends AsyncTask {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f13928a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f13929b;

    public /* synthetic */ z(int i6, Object obj) {
        this.f13928a = i6;
        this.f13929b = obj;
    }

    public final void a() {
        switch (this.f13928a) {
            case 0:
                try {
                    Uri uri = Uri.parse("content://com.samsung.android.settings.intelligence.search.provider.SettingSearchProvider");
                    Bundle bundle = new Bundle();
                    bundle.putString("indexingType", "nonIndexableKeys");
                    bundle.putString("authority", "com.samsung.app.honeyspace.edge.search");
                    ((Context) ((WeakReference) this.f13929b).get()).getContentResolver().call(uri, "requestIndexing", (String) null, bundle);
                } catch (SQLiteException | IllegalArgumentException e3) {
                    Log.e("Edge.SettingSearchUtils", "Exception: " + e3.getMessage(), e3);
                    return;
                }
                break;
            default:
                try {
                    h0 h0Var = h0.f24859e;
                    if (h0Var != null) {
                        Context context = (Context) h0Var.f24863d;
                        fm.b bVar = (fm.b) h0Var.f24861b;
                        j0 j0VarB = s5.b.b(context);
                        bVar.f11252e = j0VarB.f10225b;
                        bVar.f11253f = j0VarB.f10226c;
                    }
                } catch (Exception e10) {
                    Log.i("BranchConfiguration", "Got exception: " + e10.getClass().getName() + " with message: " + e10.getMessage());
                } catch (NoClassDefFoundError unused) {
                    Log.i("BranchConfiguration", "Could not find the play-services lib.");
                    return;
                }
                break;
        }
    }

    @Override // android.os.AsyncTask
    public final Object doInBackground(Object[] objArr) {
        int i6 = this.f13928a;
        int i10 = 2;
        Object obj = this.f13929b;
        switch (i6) {
            case 0:
                a();
                return null;
            case 1:
                tk.c cVar = (tk.c) obj;
                if (cVar.e()) {
                    i10 = 3;
                } else {
                    try {
                        HttpURLConnection httpURLConnectionCreateHttpConnection = StubUtils.createHttpConnection(StubUtils.getUpdateCheckUri(cVar.f23266a, cVar.f23269d.getExtuk(), cVar.f23268c.getCountryCode()), cVar.f23268c.getAccessToken(), cVar.f23268c.getAuthServerUrl());
                        cVar.f23274i = httpURLConnectionCreateHttpConnection;
                        try {
                            InputStream inputStream = httpURLConnectionCreateHttpConnection.getInputStream();
                            try {
                                XmlPullParser xmlPullParserNewPullParser = XmlPullParserFactory.newInstance().newPullParser();
                                xmlPullParserNewPullParser.setInput(inputStream, null);
                                int i11 = 1;
                                for (int eventType = xmlPullParserNewPullParser.getEventType(); eventType != 1; eventType = xmlPullParserNewPullParser.next()) {
                                    if (eventType == 2) {
                                        String name = xmlPullParserNewPullParser.getName();
                                        boolean zEquals = "appId".equals(name);
                                        boolean z2 = tk.c.f23265j;
                                        if (zEquals) {
                                            if (xmlPullParserNewPullParser.next() == 4 && z2) {
                                                Log.i("Edge.CheckForUpdates", "appid: " + xmlPullParserNewPullParser.getText());
                                            }
                                        } else if ("resultCode".equals(name)) {
                                            if (xmlPullParserNewPullParser.next() == 4) {
                                                String text = xmlPullParserNewPullParser.getText();
                                                if ("2".equals(text)) {
                                                    i11 = 0;
                                                }
                                                Log.i("Edge.CheckForUpdates", "resultCode: " + text);
                                            }
                                        } else if ("resultMsg".equals(name)) {
                                            if (xmlPullParserNewPullParser.next() == 4 && z2) {
                                                Log.i("Edge.CheckForUpdates", "resultMsg: " + xmlPullParserNewPullParser.getText());
                                            }
                                        } else if ("versionCode".equals(name)) {
                                            if (xmlPullParserNewPullParser.next() == 4) {
                                                Log.i("Edge.CheckForUpdates", "versionCode: " + xmlPullParserNewPullParser.getText());
                                            }
                                        } else if ("versionName".equals(name) && xmlPullParserNewPullParser.next() == 4 && z2) {
                                            Log.i("Edge.CheckForUpdates", "versionName: " + xmlPullParserNewPullParser.getText());
                                        }
                                    }
                                }
                                if (inputStream != null) {
                                    inputStream.close();
                                }
                                i10 = i11;
                            } catch (Throwable th2) {
                                if (inputStream != null) {
                                    try {
                                        inputStream.close();
                                    } catch (Throwable th3) {
                                        th2.addSuppressed(th3);
                                    }
                                    break;
                                }
                                throw th2;
                            }
                        } catch (Throwable th4) {
                            Log.e("Edge.CheckForUpdates", th4.getMessage());
                        }
                    } catch (IOException e3) {
                        Log.e("Edge.CheckForUpdates", e3.getMessage());
                    }
                }
                return Integer.valueOf(i10);
            case 2:
                EdgePanelRoutineSetting edgePanelRoutineSetting = (EdgePanelRoutineSetting) obj;
                if (!edgePanelRoutineSetting.f8051e.isEmpty()) {
                    return new ArrayList();
                }
                tm.a.k0(edgePanelRoutineSetting);
                ArrayList<yj.b> arrayListI = tm.a.I(edgePanelRoutineSetting, 1);
                ArrayList<yj.b> arrayListI2 = tm.a.I(edgePanelRoutineSetting, 2);
                for (yj.b bVar : arrayListI2) {
                    bVar.f26159q = false;
                    edgePanelRoutineSetting.f8051e.add(new xk.b(bVar));
                }
                for (yj.b bVar2 : arrayListI) {
                    if (!arrayListI2.contains(bVar2)) {
                        bVar2.f26159q = false;
                        edgePanelRoutineSetting.f8051e.add(new xk.b(bVar2));
                    }
                }
                return arrayListI2;
            default:
                a();
                return null;
        }
    }

    @Override // android.os.AsyncTask
    public final void onPostExecute(Object obj) {
        int iIntValue;
        int i6 = this.f13928a;
        Object obj2 = this.f13929b;
        switch (i6) {
            case 1:
                Integer num = (Integer) obj;
                super.onPostExecute(num);
                Log.i("Edge.CheckForUpdates", isCancelled() + " " + num);
                if (num.intValue() != 3) {
                    tk.c cVar = (tk.c) obj2;
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    cVar.getClass();
                    Bundle bundle = new Bundle();
                    bundle.putLong("time", jCurrentTimeMillis);
                    ContentResolver contentResolver = cVar.f23266a.getContentResolver();
                    Uri uri = CheckForUpdateProvider.f8062e;
                    contentResolver.call(uri, "updateTime", (String) null, bundle);
                    Context context = cVar.f23266a;
                    int iO = tm.a.O(context, context.getPackageName());
                    Bundle bundle2 = new Bundle();
                    bundle2.putInt("version", iO);
                    context.getContentResolver().call(uri, "setCurrentVersionCode", (String) null, bundle2);
                    if (!isCancelled() && num.intValue() == 0) {
                        cVar.j(true);
                        cVar.k(true);
                    } else if (num.intValue() == 1) {
                        cVar.j(false);
                        cVar.k(false);
                    }
                    if (!isCancelled() && (iIntValue = num.intValue()) != cVar.f23271f) {
                        cVar.f23271f = iIntValue;
                        if (iIntValue == 0) {
                            tk.c.i(context, 1);
                        } else if (iIntValue == 1) {
                            tk.c.i(context, 0);
                        }
                    }
                    tk.b bVar = cVar.f23270e;
                    if (bVar != null) {
                        bVar.onFinishCheck(num, isCancelled());
                    }
                    break;
                }
                break;
            case 2:
                ArrayList arrayList = (ArrayList) obj;
                super.onPostExecute(arrayList);
                EdgePanelRoutineSetting edgePanelRoutineSetting = (EdgePanelRoutineSetting) obj2;
                String stringExtra = edgePanelRoutineSetting.getIntent().getStringExtra("intent_params");
                if (stringExtra == null || stringExtra.isEmpty() || !edgePanelRoutineSetting.f8056l) {
                    edgePanelRoutineSetting.b(arrayList);
                } else {
                    String[] strArrSplit = stringExtra.split(";");
                    edgePanelRoutineSetting.f8057m = !TextUtils.equals(strArrSplit[0], "0");
                    if (strArrSplit.length > 1) {
                        for (String str : strArrSplit) {
                            for (xk.b bVar2 : edgePanelRoutineSetting.f8051e) {
                                if (TextUtils.equals(bVar2.f25743e, str)) {
                                    bVar2.f25746j = true;
                                }
                            }
                        }
                    } else {
                        edgePanelRoutineSetting.b(arrayList);
                    }
                }
                edgePanelRoutineSetting.f8058n.setChecked(edgePanelRoutineSetting.f8057m);
                edgePanelRoutineSetting.f8053i.setVisibility(0);
                edgePanelRoutineSetting.f8053i.setOnItemClickListener(edgePanelRoutineSetting.f8061q);
                hi.a.W0(edgePanelRoutineSetting.f8053i);
                edgePanelRoutineSetting.findViewById(R.id.apps_load_progress).setVisibility(8);
                hi.a.U0(edgePanelRoutineSetting.f8054j, true);
                tm.a.b0(edgePanelRoutineSetting.f8054j);
                edgePanelRoutineSetting.f8054j.setVisibility(0);
                edgePanelRoutineSetting.f8054j.setEnabled(edgePanelRoutineSetting.a());
                edgePanelRoutineSetting.f8054j.setOnClickListener(edgePanelRoutineSetting.f8060p);
                edgePanelRoutineSetting.findViewById(R.id.divider).setVisibility(0);
                TextView textView = (TextView) edgePanelRoutineSetting.findViewById(R.id.btn_cancel);
                hi.a.U0(textView, true);
                tm.a.b0(textView);
                textView.setVisibility(0);
                textView.setOnClickListener(new xk.a(edgePanelRoutineSetting, 1));
                break;
            default:
                super.onPostExecute(obj);
                break;
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ z(EdgePanelRoutineSetting edgePanelRoutineSetting) {
        this(2, edgePanelRoutineSetting);
        this.f13928a = 2;
    }

    public z(Context context) {
        this.f13928a = 0;
        this.f13929b = new WeakReference(context);
    }
}
