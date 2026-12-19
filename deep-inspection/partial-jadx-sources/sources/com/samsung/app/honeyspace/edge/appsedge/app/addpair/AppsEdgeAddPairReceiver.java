package com.samsung.app.honeyspace.edge.appsedge.app.addpair;

import android.content.Context;
import android.content.Intent;
import android.os.CancellationSignal;
import android.widget.Toast;
import ci.b;
import ci.d;
import ci.f;
import ci.g;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.AndroidEntryPoint;
import f3.l0;
import gi.l;
import gi.q;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import mm.n;
import pi.k;
import t4.c;
import ti.b0;
import ti.w;
import ui.e;
import ui.h;
import ui.i;
import wi.a;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class AppsEdgeAddPairReceiver extends c implements LogTag {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final /* synthetic */ int f7713n = 0;

    @Inject
    public w dbHelper;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    @Inject
    public HoneySystemSource honeySystemSource;

    @Inject
    public IconItemDataCreator iconItemDataCreator;

    @Inject
    public CoroutineDispatcher ioDispatcher;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f7714j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CoroutineScope f7715k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public b f7716l;

    @Inject
    public l logger;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Toast f7717m;

    @Inject
    public CoroutineDispatcher mainDispatcher;

    @Inject
    public b0 oldDatabaseMigration;

    @Inject
    public a preferencesHelper;

    @Inject
    public k settingUtils;

    public AppsEdgeAddPairReceiver() {
        super(1);
        this.f7714j = "AppsEdge.AppsEdgeAddPairReceiver";
        this.f7715k = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null));
    }

    /* JADX WARN: Code duplicated, block: B:28:0x00f8  */
    /* JADX WARN: Code duplicated, block: B:31:0x0126  */
    /* JADX WARN: Code duplicated, block: B:34:0x0141  */
    /* JADX WARN: Code duplicated, block: B:38:0x0160  */
    /* JADX WARN: Code duplicated, block: B:42:0x016c  */
    /* JADX WARN: Code duplicated, block: B:44:0x0170  */
    /* JADX WARN: Code duplicated, block: B:46:0x017b  */
    /* JADX WARN: Code duplicated, block: B:47:0x0182  */
    /* JADX WARN: Code duplicated, block: B:50:0x01b0  */
    /* JADX WARN: Code duplicated, block: B:53:0x01ba  */
    /* JADX WARN: Code duplicated, block: B:56:0x01d3  */
    /* JADX WARN: Code duplicated, block: B:59:0x01d9  */
    /* JADX WARN: Code duplicated, block: B:62:0x01f6  */
    /* JADX WARN: Code duplicated, block: B:64:0x01fc  */
    /* JADX WARN: Code duplicated, block: B:66:0x0202  */
    /* JADX WARN: Code duplicated, block: B:69:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:70:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:71:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:72:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:73:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    /* JADX WARN: Instruction removed from duplicated block: B:59:0x01d9, please report this as an issue */
    public static final Object b(AppsEdgeAddPairReceiver appsEdgeAddPairReceiver, Context context, String str, Continuation continuation) {
        ci.c cVar;
        Object obj;
        String str2;
        Context context2;
        int iIntValue;
        Object objN;
        AppsEdgeAddPairReceiver appsEdgeAddPairReceiver2;
        Context context3;
        int i6;
        AppsEdgeAddPairReceiver appsEdgeAddPairReceiver3;
        String str3;
        Context context4;
        String string;
        Context context5;
        AppsEdgeAddPairReceiver appsEdgeAddPairReceiver4;
        IconItemDataCreator iconItemDataCreator;
        PairAppsItem pairAppsItemCreatePairItem;
        w wVarE;
        i iVar;
        String str4;
        PairAppsItem pairAppsItem;
        Context context6;
        CoroutineDispatcher coroutineDispatcher;
        d dVar;
        String str5;
        AppsEdgeAddPairReceiver appsEdgeAddPairReceiver5;
        l lVar;
        AppsEdgeAddPairReceiver appsEdgeAddPairReceiver6 = appsEdgeAddPairReceiver;
        appsEdgeAddPairReceiver.getClass();
        if (continuation instanceof ci.c) {
            cVar = (ci.c) continuation;
            int i10 = cVar.f4622o;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                cVar.f4622o = i10 - Integer.MIN_VALUE;
            } else {
                cVar = new ci.c(appsEdgeAddPairReceiver6, continuation);
            }
        } else {
            cVar = new ci.c(appsEdgeAddPairReceiver6, continuation);
        }
        Object objC = cVar.f4620m;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = cVar.f4622o;
        n nVar = n.f17980a;
        switch (i11) {
            case 0:
                uh.a.l0(objC);
                LogTagBuildersKt.info(appsEdgeAddPairReceiver6, "addPairItem pairInfo=" + str);
                if (str == null) {
                    LogTagBuildersKt.info(appsEdgeAddPairReceiver6, "addPairItem : pairInfo is null");
                } else {
                    w wVarE2 = appsEdgeAddPairReceiver.e();
                    cVar.f4614e = appsEdgeAddPairReceiver6;
                    cVar.f4615h = context;
                    cVar.f4616i = str;
                    cVar.f4622o = 1;
                    h hVar = (h) wVarE2.f23222e;
                    hVar.getClass();
                    Object objV = gi.k.v(hVar.f24117a, new CancellationSignal(), new e(hVar, l0.Y(0, "SELECT COUNT(position) FROM item WHERE container_id == -1"), 7), cVar);
                    if (objV == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    obj = objV;
                    str2 = str;
                    context2 = context;
                    iIntValue = ((Number) obj).intValue();
                    if (iIntValue >= 22) {
                        LogTagBuildersKt.info(appsEdgeAddPairReceiver6, "addPairItem() max size");
                        string = context2.getResources().getString(R.string.maximum_task_popup, Boxing.boxInt(22));
                        gi.k.l(string, "context.resources.getStr…, FAVORITE_APP_MAX_COUNT)");
                        cVar.f4614e = null;
                        cVar.f4615h = null;
                        cVar.f4616i = null;
                        cVar.f4622o = 2;
                        if (appsEdgeAddPairReceiver6.d(context2, string, cVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        w wVarE3 = appsEdgeAddPairReceiver6.e();
                        cVar.f4614e = appsEdgeAddPairReceiver6;
                        cVar.f4615h = context2;
                        cVar.f4616i = str2;
                        cVar.f4617j = appsEdgeAddPairReceiver6;
                        cVar.f4618k = context2;
                        cVar.f4619l = iIntValue;
                        cVar.f4622o = 3;
                        objN = wVarE3.n(cVar);
                        if (objN == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        appsEdgeAddPairReceiver2 = appsEdgeAddPairReceiver6;
                        context3 = context2;
                        i6 = iIntValue;
                        appsEdgeAddPairReceiver3 = appsEdgeAddPairReceiver2;
                        str3 = str2;
                        context4 = context3;
                        cVar.f4614e = appsEdgeAddPairReceiver2;
                        cVar.f4615h = context3;
                        cVar.f4616i = str3;
                        cVar.f4617j = null;
                        cVar.f4618k = null;
                        cVar.f4619l = i6;
                        cVar.f4622o = 4;
                        objC = appsEdgeAddPairReceiver3.c(context4, (List) objN, str3, cVar);
                        if (objC == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        context5 = context3;
                        appsEdgeAddPairReceiver4 = appsEdgeAddPairReceiver2;
                        if (!((Boolean) objC).booleanValue()) {
                            iconItemDataCreator = appsEdgeAddPairReceiver4.iconItemDataCreator;
                            if (iconItemDataCreator != null) {
                                gi.k.Z("iconItemDataCreator");
                                throw null;
                            }
                            pairAppsItemCreatePairItem = iconItemDataCreator.createPairItem(-1, str3);
                            if (pairAppsItemCreatePairItem.isValid()) {
                                wVarE = appsEdgeAddPairReceiver4.e();
                                iVar = new i(0, 4, i6, (String) null, 0, (String) null, 0, 0, str3, 499);
                                cVar.f4614e = appsEdgeAddPairReceiver4;
                                cVar.f4615h = context5;
                                cVar.f4616i = str3;
                                cVar.f4617j = pairAppsItemCreatePairItem;
                                cVar.f4619l = i6;
                                cVar.f4622o = 5;
                                if (wVarE.q(iVar, cVar) == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                                Context context7 = context5;
                                str4 = str3;
                                pairAppsItem = pairAppsItemCreatePairItem;
                                context6 = context7;
                                coroutineDispatcher = appsEdgeAddPairReceiver4.mainDispatcher;
                                if (coroutineDispatcher == null) {
                                    gi.k.Z("mainDispatcher");
                                    throw null;
                                }
                                dVar = new d(appsEdgeAddPairReceiver4, context6, pairAppsItem, null);
                                cVar.f4614e = appsEdgeAddPairReceiver4;
                                cVar.f4615h = str4;
                                cVar.f4616i = null;
                                cVar.f4617j = null;
                                cVar.f4619l = i6;
                                cVar.f4622o = 6;
                                if (BuildersKt.withContext(coroutineDispatcher, dVar, cVar) == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                                str5 = str4;
                                appsEdgeAddPairReceiver5 = appsEdgeAddPairReceiver4;
                                lVar = appsEdgeAddPairReceiver5.logger;
                                if (lVar != null) {
                                    gi.k.Z("logger");
                                    throw null;
                                }
                                lVar.a(appsEdgeAddPairReceiver5.f7714j, "addPairItem() item=" + str5 + ", pos=" + i6);
                            } else {
                                LogTagBuildersKt.info(appsEdgeAddPairReceiver4, "addPairItem() is invalid..");
                            }
                        }
                    }
                }
                return nVar;
            case 1:
                String str6 = cVar.f4616i;
                context2 = (Context) cVar.f4615h;
                AppsEdgeAddPairReceiver appsEdgeAddPairReceiver7 = cVar.f4614e;
                uh.a.l0(objC);
                obj = objC;
                str2 = str6;
                appsEdgeAddPairReceiver6 = appsEdgeAddPairReceiver7;
                iIntValue = ((Number) obj).intValue();
                if (iIntValue >= 22) {
                    LogTagBuildersKt.info(appsEdgeAddPairReceiver6, "addPairItem() max size");
                    string = context2.getResources().getString(R.string.maximum_task_popup, Boxing.boxInt(22));
                    gi.k.l(string, "context.resources.getStr…, FAVORITE_APP_MAX_COUNT)");
                    cVar.f4614e = null;
                    cVar.f4615h = null;
                    cVar.f4616i = null;
                    cVar.f4622o = 2;
                    if (appsEdgeAddPairReceiver6.d(context2, string, cVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    w wVarE4 = appsEdgeAddPairReceiver6.e();
                    cVar.f4614e = appsEdgeAddPairReceiver6;
                    cVar.f4615h = context2;
                    cVar.f4616i = str2;
                    cVar.f4617j = appsEdgeAddPairReceiver6;
                    cVar.f4618k = context2;
                    cVar.f4619l = iIntValue;
                    cVar.f4622o = 3;
                    objN = wVarE4.n(cVar);
                    if (objN == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    appsEdgeAddPairReceiver2 = appsEdgeAddPairReceiver6;
                    context3 = context2;
                    i6 = iIntValue;
                    appsEdgeAddPairReceiver3 = appsEdgeAddPairReceiver2;
                    str3 = str2;
                    context4 = context3;
                    cVar.f4614e = appsEdgeAddPairReceiver2;
                    cVar.f4615h = context3;
                    cVar.f4616i = str3;
                    cVar.f4617j = null;
                    cVar.f4618k = null;
                    cVar.f4619l = i6;
                    cVar.f4622o = 4;
                    objC = appsEdgeAddPairReceiver3.c(context4, (List) objN, str3, cVar);
                    if (objC == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    context5 = context3;
                    appsEdgeAddPairReceiver4 = appsEdgeAddPairReceiver2;
                    if (!((Boolean) objC).booleanValue()) {
                        iconItemDataCreator = appsEdgeAddPairReceiver4.iconItemDataCreator;
                        if (iconItemDataCreator != null) {
                            gi.k.Z("iconItemDataCreator");
                            throw null;
                        }
                        pairAppsItemCreatePairItem = iconItemDataCreator.createPairItem(-1, str3);
                        if (pairAppsItemCreatePairItem.isValid()) {
                            LogTagBuildersKt.info(appsEdgeAddPairReceiver4, "addPairItem() is invalid..");
                        } else {
                            wVarE = appsEdgeAddPairReceiver4.e();
                            iVar = new i(0, 4, i6, (String) null, 0, (String) null, 0, 0, str3, 499);
                            cVar.f4614e = appsEdgeAddPairReceiver4;
                            cVar.f4615h = context5;
                            cVar.f4616i = str3;
                            cVar.f4617j = pairAppsItemCreatePairItem;
                            cVar.f4619l = i6;
                            cVar.f4622o = 5;
                            if (wVarE.q(iVar, cVar) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            Context context8 = context5;
                            str4 = str3;
                            pairAppsItem = pairAppsItemCreatePairItem;
                            context6 = context8;
                            coroutineDispatcher = appsEdgeAddPairReceiver4.mainDispatcher;
                            if (coroutineDispatcher == null) {
                                gi.k.Z("mainDispatcher");
                                throw null;
                            }
                            dVar = new d(appsEdgeAddPairReceiver4, context6, pairAppsItem, null);
                            cVar.f4614e = appsEdgeAddPairReceiver4;
                            cVar.f4615h = str4;
                            cVar.f4616i = null;
                            cVar.f4617j = null;
                            cVar.f4619l = i6;
                            cVar.f4622o = 6;
                            if (BuildersKt.withContext(coroutineDispatcher, dVar, cVar) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            str5 = str4;
                            appsEdgeAddPairReceiver5 = appsEdgeAddPairReceiver4;
                            lVar = appsEdgeAddPairReceiver5.logger;
                            if (lVar != null) {
                                gi.k.Z("logger");
                                throw null;
                            }
                            lVar.a(appsEdgeAddPairReceiver5.f7714j, "addPairItem() item=" + str5 + ", pos=" + i6);
                        }
                    }
                }
                return nVar;
            case 2:
                uh.a.l0(objC);
                return nVar;
            case 3:
                i6 = cVar.f4619l;
                Context context9 = cVar.f4618k;
                appsEdgeAddPairReceiver3 = (AppsEdgeAddPairReceiver) cVar.f4617j;
                String str7 = cVar.f4616i;
                context3 = (Context) cVar.f4615h;
                appsEdgeAddPairReceiver2 = cVar.f4614e;
                uh.a.l0(objC);
                context4 = context9;
                str3 = str7;
                objN = objC;
                cVar.f4614e = appsEdgeAddPairReceiver2;
                cVar.f4615h = context3;
                cVar.f4616i = str3;
                cVar.f4617j = null;
                cVar.f4618k = null;
                cVar.f4619l = i6;
                cVar.f4622o = 4;
                objC = appsEdgeAddPairReceiver3.c(context4, (List) objN, str3, cVar);
                if (objC == coroutine_suspended) {
                    return coroutine_suspended;
                }
                context5 = context3;
                appsEdgeAddPairReceiver4 = appsEdgeAddPairReceiver2;
                if (!((Boolean) objC).booleanValue()) {
                    iconItemDataCreator = appsEdgeAddPairReceiver4.iconItemDataCreator;
                    if (iconItemDataCreator != null) {
                        gi.k.Z("iconItemDataCreator");
                        throw null;
                    }
                    pairAppsItemCreatePairItem = iconItemDataCreator.createPairItem(-1, str3);
                    if (pairAppsItemCreatePairItem.isValid()) {
                        LogTagBuildersKt.info(appsEdgeAddPairReceiver4, "addPairItem() is invalid..");
                    } else {
                        wVarE = appsEdgeAddPairReceiver4.e();
                        iVar = new i(0, 4, i6, (String) null, 0, (String) null, 0, 0, str3, 499);
                        cVar.f4614e = appsEdgeAddPairReceiver4;
                        cVar.f4615h = context5;
                        cVar.f4616i = str3;
                        cVar.f4617j = pairAppsItemCreatePairItem;
                        cVar.f4619l = i6;
                        cVar.f4622o = 5;
                        if (wVarE.q(iVar, cVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        Context context10 = context5;
                        str4 = str3;
                        pairAppsItem = pairAppsItemCreatePairItem;
                        context6 = context10;
                        coroutineDispatcher = appsEdgeAddPairReceiver4.mainDispatcher;
                        if (coroutineDispatcher == null) {
                            gi.k.Z("mainDispatcher");
                            throw null;
                        }
                        dVar = new d(appsEdgeAddPairReceiver4, context6, pairAppsItem, null);
                        cVar.f4614e = appsEdgeAddPairReceiver4;
                        cVar.f4615h = str4;
                        cVar.f4616i = null;
                        cVar.f4617j = null;
                        cVar.f4619l = i6;
                        cVar.f4622o = 6;
                        if (BuildersKt.withContext(coroutineDispatcher, dVar, cVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        str5 = str4;
                        appsEdgeAddPairReceiver5 = appsEdgeAddPairReceiver4;
                        lVar = appsEdgeAddPairReceiver5.logger;
                        if (lVar != null) {
                            gi.k.Z("logger");
                            throw null;
                        }
                        lVar.a(appsEdgeAddPairReceiver5.f7714j, "addPairItem() item=" + str5 + ", pos=" + i6);
                    }
                }
                return nVar;
            case 4:
                i6 = cVar.f4619l;
                str3 = cVar.f4616i;
                context5 = (Context) cVar.f4615h;
                appsEdgeAddPairReceiver4 = cVar.f4614e;
                uh.a.l0(objC);
                if (!((Boolean) objC).booleanValue()) {
                    iconItemDataCreator = appsEdgeAddPairReceiver4.iconItemDataCreator;
                    if (iconItemDataCreator != null) {
                        gi.k.Z("iconItemDataCreator");
                        throw null;
                    }
                    pairAppsItemCreatePairItem = iconItemDataCreator.createPairItem(-1, str3);
                    if (pairAppsItemCreatePairItem.isValid()) {
                        LogTagBuildersKt.info(appsEdgeAddPairReceiver4, "addPairItem() is invalid..");
                    } else {
                        wVarE = appsEdgeAddPairReceiver4.e();
                        iVar = new i(0, 4, i6, (String) null, 0, (String) null, 0, 0, str3, 499);
                        cVar.f4614e = appsEdgeAddPairReceiver4;
                        cVar.f4615h = context5;
                        cVar.f4616i = str3;
                        cVar.f4617j = pairAppsItemCreatePairItem;
                        cVar.f4619l = i6;
                        cVar.f4622o = 5;
                        if (wVarE.q(iVar, cVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        Context context11 = context5;
                        str4 = str3;
                        pairAppsItem = pairAppsItemCreatePairItem;
                        context6 = context11;
                        coroutineDispatcher = appsEdgeAddPairReceiver4.mainDispatcher;
                        if (coroutineDispatcher == null) {
                            gi.k.Z("mainDispatcher");
                            throw null;
                        }
                        dVar = new d(appsEdgeAddPairReceiver4, context6, pairAppsItem, null);
                        cVar.f4614e = appsEdgeAddPairReceiver4;
                        cVar.f4615h = str4;
                        cVar.f4616i = null;
                        cVar.f4617j = null;
                        cVar.f4619l = i6;
                        cVar.f4622o = 6;
                        if (BuildersKt.withContext(coroutineDispatcher, dVar, cVar) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        str5 = str4;
                        appsEdgeAddPairReceiver5 = appsEdgeAddPairReceiver4;
                        lVar = appsEdgeAddPairReceiver5.logger;
                        if (lVar != null) {
                            gi.k.Z("logger");
                            throw null;
                        }
                        lVar.a(appsEdgeAddPairReceiver5.f7714j, "addPairItem() item=" + str5 + ", pos=" + i6);
                    }
                }
                return nVar;
            case 5:
                i6 = cVar.f4619l;
                pairAppsItem = (PairAppsItem) cVar.f4617j;
                str4 = cVar.f4616i;
                Context context12 = (Context) cVar.f4615h;
                AppsEdgeAddPairReceiver appsEdgeAddPairReceiver8 = cVar.f4614e;
                uh.a.l0(objC);
                context6 = context12;
                appsEdgeAddPairReceiver4 = appsEdgeAddPairReceiver8;
                coroutineDispatcher = appsEdgeAddPairReceiver4.mainDispatcher;
                if (coroutineDispatcher == null) {
                    gi.k.Z("mainDispatcher");
                    throw null;
                }
                dVar = new d(appsEdgeAddPairReceiver4, context6, pairAppsItem, null);
                cVar.f4614e = appsEdgeAddPairReceiver4;
                cVar.f4615h = str4;
                cVar.f4616i = null;
                cVar.f4617j = null;
                cVar.f4619l = i6;
                cVar.f4622o = 6;
                if (BuildersKt.withContext(coroutineDispatcher, dVar, cVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                str5 = str4;
                appsEdgeAddPairReceiver5 = appsEdgeAddPairReceiver4;
                lVar = appsEdgeAddPairReceiver5.logger;
                if (lVar != null) {
                    gi.k.Z("logger");
                    throw null;
                }
                lVar.a(appsEdgeAddPairReceiver5.f7714j, "addPairItem() item=" + str5 + ", pos=" + i6);
                return nVar;
            case 6:
                i6 = cVar.f4619l;
                str5 = (String) cVar.f4615h;
                appsEdgeAddPairReceiver5 = cVar.f4614e;
                uh.a.l0(objC);
                lVar = appsEdgeAddPairReceiver5.logger;
                if (lVar != null) {
                    gi.k.Z("logger");
                    throw null;
                }
                lVar.a(appsEdgeAddPairReceiver5.f7714j, "addPairItem() item=" + str5 + ", pos=" + i6);
                return nVar;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* JADX WARN: Code duplicated, block: B:43:0x0117 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object c(Context context, List list, String str, Continuation continuation) {
        ci.e eVar;
        AppsEdgeAddPairReceiver appsEdgeAddPairReceiver;
        IndexOutOfBoundsException e3;
        Item item;
        List listD0;
        w wVarE;
        i data;
        if (continuation instanceof ci.e) {
            eVar = (ci.e) continuation;
            int i6 = eVar.f4631l;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                eVar.f4631l = i6 - Integer.MIN_VALUE;
            } else {
                eVar = new ci.e(this, continuation);
            }
        } else {
            eVar = new ci.e(this, continuation);
        }
        Object obj = eVar.f4629j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = eVar.f4631l;
        try {
            if (i10 != 0) {
                if (i10 != 1) {
                    if (i10 == 2) {
                        Item item2 = eVar.f4628i;
                        str = eVar.f4627h;
                        appsEdgeAddPairReceiver = eVar.f4626e;
                        try {
                            uh.a.l0(obj);
                            item = item2;
                            this = appsEdgeAddPairReceiver;
                            wVarE = this.e();
                            data = item.getData();
                            data.f24132j = str;
                            eVar.f4626e = this;
                            eVar.f4627h = null;
                            eVar.f4628i = null;
                            eVar.f4631l = 3;
                            if (wVarE.s(data, eVar) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        } catch (IndexOutOfBoundsException e10) {
                            e3 = e10;
                            LogTagBuildersKt.warn(appsEdgeAddPairReceiver, "checkDuplicatedItems - " + e3);
                            return Boxing.boxBoolean(false);
                        }
                    } else if (i10 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                }
                AppsEdgeAddPairReceiver appsEdgeAddPairReceiver2 = eVar.f4626e;
                uh.a.l0(obj);
            } else {
                uh.a.l0(obj);
                List listD1 = dn.n.D0(str, new String[]{";"});
                String strA = q.a(listD1);
                Iterator it = list.iterator();
                do {
                    if (!it.hasNext()) {
                        return Boxing.boxBoolean(false);
                    }
                    item = (Item) it.next();
                    listD0 = dn.n.D0(item.getKey(), new String[]{";"});
                } while (!gi.k.d(strA, q.a(listD0)));
                if (gi.k.d(listD1.get(2), listD0.get(2)) && gi.k.d(listD1.get(3), listD0.get(3))) {
                    LogTagBuildersKt.info(this, "addPairItem() item is already added " + str);
                    String string = context.getResources().getString(R.string.apps_edge_panel_add_duplicate_app_pair);
                    gi.k.l(string, "context.resources.getStr…                        )");
                    eVar.f4626e = this;
                    eVar.f4631l = 1;
                    if (d(context, string, eVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    LogTagBuildersKt.info(this, "addPairItem() item is update " + str);
                    String string2 = context.getResources().getString(R.string.app_pair_updated);
                    gi.k.l(string2, "context.resources.getStr…                        )");
                    eVar.f4626e = this;
                    eVar.f4627h = str;
                    eVar.f4628i = item;
                    eVar.f4631l = 2;
                    if (d(context, string2, eVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    wVarE = this.e();
                    data = item.getData();
                    data.f24132j = str;
                    eVar.f4626e = this;
                    eVar.f4627h = null;
                    eVar.f4628i = null;
                    eVar.f4631l = 3;
                    if (wVarE.s(data, eVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
            return Boxing.boxBoolean(true);
        } catch (IndexOutOfBoundsException e11) {
            appsEdgeAddPairReceiver = this;
            e3 = e11;
        }
    }

    public final Object d(Context context, String str, ContinuationImpl continuationImpl) {
        CoroutineDispatcher coroutineDispatcher = this.mainDispatcher;
        if (coroutineDispatcher != null) {
            Object objWithContext = BuildersKt.withContext(coroutineDispatcher, new f(this, context, str, null), continuationImpl);
            return objWithContext == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithContext : n.f17980a;
        }
        gi.k.Z("mainDispatcher");
        throw null;
    }

    public final w e() {
        w wVar = this.dbHelper;
        if (wVar != null) {
            return wVar;
        }
        gi.k.Z("dbHelper");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7714j;
    }

    @Override // t4.c, android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        super.onReceive(context, intent);
        gi.k.m(context, "context");
        gi.k.m(intent, "intent");
        LogTagBuildersKt.info(this, "onReceive: action=" + intent.getAction());
        CoroutineScope coroutineScope = this.f7715k;
        CoroutineDispatcher coroutineDispatcher = this.ioDispatcher;
        if (coroutineDispatcher != null) {
            BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new g(this, context, intent, null), 2, null);
        } else {
            gi.k.Z("ioDispatcher");
            throw null;
        }
    }
}
