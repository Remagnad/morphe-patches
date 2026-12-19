package di;

import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.ItemKt;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import javax.inject.Inject;
import javax.xml.parsers.SAXParserFactory;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;
import org.xml.sax.XMLReader;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class l implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final w f8927e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final m f8928h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final GlobalSettingsDataSource f8929i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CoroutineDispatcher f8930j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final gi.l f8931k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f8932l;

    @Inject
    public j legacyRestoreHelper;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final boolean f8933m;

    @Inject
    public l(w wVar, m mVar, GlobalSettingsDataSource globalSettingsDataSource, CoroutineDispatcher coroutineDispatcher, gi.l lVar) {
        gi.k.m(wVar, "dbHelper");
        gi.k.m(mVar, "xmlParser");
        gi.k.m(globalSettingsDataSource, "settingDataSource");
        gi.k.m(coroutineDispatcher, "ioDispatcher");
        gi.k.m(lVar, "logger");
        this.f8927e = wVar;
        this.f8928h = mVar;
        this.f8929i = globalSettingsDataSource;
        this.f8930j = coroutineDispatcher;
        this.f8931k = lVar;
        this.f8932l = "AppsEdge.AppsEdgeRestoreHelper";
        boolean z2 = ki.d.f16552a;
        this.f8933m = ki.d.f16557f;
    }

    public static ui.i a(h hVar) {
        int i6 = hVar.f8895a;
        int i10 = hVar.f8897c;
        int i11 = hVar.f8898d;
        String str = hVar.f8899e;
        int i12 = hVar.f8900f;
        return new ui.i(i6, hVar.f8902h, i10, i11, str, i12, hVar.f8896b, hVar.f8904j, hVar.f8905k, hVar.f8903i);
    }

    public final Object b(File file, d dVar) throws SAXException {
        gi.l lVar;
        String str;
        float f10;
        mm.n nVar = mm.n.f17980a;
        if (file == null) {
            return nVar;
        }
        m mVar = this.f8928h;
        mVar.getClass();
        XMLReader xMLReader = SAXParserFactory.newInstance().newSAXParser().getXMLReader();
        xMLReader.setContentHandler(mVar);
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                xMLReader.parse(new InputSource(new InputStreamReader(fileInputStream)));
                k9.c.l(fileInputStream, null);
                ArrayList<h> arrayList = mVar.f8938k;
                if (arrayList.isEmpty()) {
                    return nVar;
                }
                boolean z2 = ki.c.f16551a;
                Iterator it = arrayList.iterator();
                int i6 = 0;
                while (true) {
                    boolean zHasNext = it.hasNext();
                    lVar = this.f8931k;
                    str = this.f8932l;
                    if (!zHasNext) {
                        break;
                    }
                    h hVar = (h) it.next();
                    String str2 = hVar.f8896b;
                    int i10 = hVar.f8897c;
                    if (i10 == 100) {
                        i6 = gi.k.d("2.5", str2) ? Integer.parseInt("110500") : Integer.parseInt(str2);
                        lVar.a(str, "restoreSettingValue mOldSepVersion=" + str2);
                    } else if (i10 == 200) {
                        lVar.a(str, "restoreSettingValue mOldDeviceType=" + str2);
                    }
                }
                if (i6 == 0) {
                    f10 = 0.0f;
                } else {
                    try {
                        f10 = Float.parseFloat(((i6 - 90000) / 10000) + "." + ((i6 % 10000) / 100));
                    } catch (Exception e3) {
                        e3.printStackTrace();
                        f10 = 0.0f;
                    }
                }
                if (f10 < Float.parseFloat("2.5")) {
                    LogTagBuildersKt.info(this, "cancel restore..");
                    return nVar;
                }
                float f11 = Float.parseFloat("6.0");
                int i11 = 4;
                int i12 = 300;
                int i13 = HttpStatusCodes.STATUS_CODE_BAD_REQUEST;
                int i14 = 2;
                if (f10 >= f11) {
                    ArrayList arrayList2 = new ArrayList();
                    ArrayList arrayList3 = new ArrayList();
                    LinkedHashMap linkedHashMap = new LinkedHashMap();
                    ArrayList arrayList4 = new ArrayList();
                    for (h hVar2 : arrayList) {
                        lVar.a(str, "restoreData " + hVar2);
                        int i15 = hVar2.f8897c;
                        if (i15 == 0) {
                            ui.i iVarA = a(hVar2);
                            int i16 = hVar2.f8902h;
                            if (i16 == -1) {
                                arrayList2.add(iVarA);
                            } else {
                                if (linkedHashMap.get(Boxing.boxInt(i16)) == null) {
                                    linkedHashMap.put(Boxing.boxInt(hVar2.f8902h), new ArrayList());
                                }
                                List list = (List) linkedHashMap.get(Boxing.boxInt(hVar2.f8902h));
                                if (list != null) {
                                    Boxing.boxBoolean(list.add(iVarA));
                                }
                            }
                        } else if (i15 == i14) {
                            arrayList3.add(hVar2);
                        } else if (i15 != 4) {
                            GlobalSettingsDataSource globalSettingsDataSource = this.f8929i;
                            if (i15 == 300) {
                                globalSettingsDataSource.put(ki.a.f16546g, Boxing.boxInt(Integer.parseInt(hVar2.f8896b)));
                            } else if (i15 == 400) {
                                globalSettingsDataSource.put(ki.a.f16547h, Boxing.boxInt(Integer.parseInt(hVar2.f8896b)));
                            } else if (i15 == 500) {
                                globalSettingsDataSource.put(ki.a.f16548i, Boxing.boxInt(Integer.parseInt(hVar2.f8896b)));
                            } else if (i15 == 600) {
                                globalSettingsDataSource.put(ki.a.f16545f, Boxing.boxInt(Integer.parseInt(hVar2.f8896b)));
                            }
                        } else {
                            ui.i iVarA2 = a(hVar2);
                            List listD0 = dn.n.D0(hVar2.f8903i, new String[]{";"});
                            if (!this.f8933m && gi.k.d(listD0.get(PairAppsItem.PairInfo.COUNT.getType()), "3")) {
                                arrayList4.add(iVarA2);
                            }
                            int i17 = hVar2.f8902h;
                            if (i17 == -1) {
                                arrayList2.add(iVarA2);
                            } else {
                                if (linkedHashMap.get(Boxing.boxInt(i17)) == null) {
                                    linkedHashMap.put(Boxing.boxInt(hVar2.f8902h), new ArrayList());
                                }
                                List list2 = (List) linkedHashMap.get(Boxing.boxInt(hVar2.f8902h));
                                if (list2 != null) {
                                    Boxing.boxBoolean(list2.add(iVarA2));
                                }
                            }
                        }
                        i14 = 2;
                    }
                    Object objWithContext = BuildersKt.withContext(this.f8930j, new k(this, arrayList2, arrayList3, linkedHashMap, arrayList4, null), dVar);
                    if (objWithContext != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                        objWithContext = nVar;
                    }
                    return objWithContext == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithContext : nVar;
                }
                j jVar = this.legacyRestoreHelper;
                if (jVar == null) {
                    gi.k.Z("legacyRestoreHelper");
                    throw null;
                }
                ArrayList arrayList5 = new ArrayList();
                LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                for (h hVar3 : arrayList) {
                    jVar.f8917j.a(jVar.f8918k, "restoreData " + hVar3);
                    int i18 = hVar3.f8897c;
                    if (i18 == 0) {
                        jVar.a(hVar3.f8898d, hVar3.f8896b, arrayList5);
                    } else if (i18 == 2) {
                        ArrayList arrayList6 = new ArrayList();
                        List<String> listD1 = dn.n.D0(hVar3.f8901g, new String[]{"#"});
                        ArrayList arrayList7 = new ArrayList(cn.n.u0(listD1, 10));
                        for (String str3 : listD1) {
                            if (dn.n.h0(str3, ItemKt.OLD_TYPE_DELIMITER, false)) {
                                str3 = (String) dn.n.D0(str3, new String[]{ItemKt.OLD_TYPE_DELIMITER}).get(1);
                            }
                            arrayList7.add(str3);
                        }
                        int i19 = 0;
                        for (Object obj : arrayList7) {
                            int i20 = i19 + 1;
                            if (i19 < 0) {
                                uh.a.k0();
                                throw null;
                            }
                            String str4 = (String) obj;
                            if (dn.n.h0(str4, ";", false)) {
                                jVar.b(i19, str4, arrayList6);
                            } else {
                                jVar.a(i19, str4, arrayList6);
                            }
                            i19 = i20;
                        }
                        linkedHashMap2.put(hVar3, arrayList6);
                    } else if (i18 != i11) {
                        GlobalSettingsDataSource globalSettingsDataSource2 = jVar.f8915h;
                        if (i18 == i12) {
                            globalSettingsDataSource2.put(ki.a.f16546g, Boxing.boxInt(Integer.parseInt(hVar3.f8896b)));
                        } else if (i18 == i13) {
                            globalSettingsDataSource2.put(ki.a.f16547h, Boxing.boxInt(Integer.parseInt(hVar3.f8896b)));
                        } else if (i18 == 500) {
                            globalSettingsDataSource2.put(ki.a.f16548i, Boxing.boxInt(Integer.parseInt(hVar3.f8896b)));
                        } else if (i18 == 600) {
                            globalSettingsDataSource2.put(ki.a.f16545f, Boxing.boxInt(Integer.parseInt(hVar3.f8896b)));
                        }
                    } else {
                        jVar.b(hVar3.f8898d, hVar3.f8896b, arrayList5);
                    }
                    i11 = 4;
                    i12 = 300;
                    i13 = HttpStatusCodes.STATUS_CODE_BAD_REQUEST;
                }
                Object objWithContext2 = BuildersKt.withContext(jVar.f8916i, new i(jVar, linkedHashMap2, arrayList5, null), dVar);
                if (objWithContext2 != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                    objWithContext2 = nVar;
                }
                return objWithContext2 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithContext2 : nVar;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    k9.c.l(fileInputStream, th2);
                    throw th3;
                }
            }
        } catch (FileNotFoundException e10) {
            LogTagBuildersKt.errorInfo(mVar, "AppsEdgeXmlParser : " + e10);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8932l;
    }
}
