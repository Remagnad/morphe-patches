package il;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.util.SparseBooleanArray;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.database.field.DisplayType;
import com.sec.android.app.launcher.bnr.SmartSwitchReceiver;
import j8.b1;
import j8.c1;
import j8.d1;
import j8.e0;
import j8.f0;
import j8.f1;
import j8.g0;
import j8.i0;
import j8.m0;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Context f14580e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Intent f14581h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f14582i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ SmartSwitchReceiver f14583j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(Context context, Intent intent, String str, SmartSwitchReceiver smartSwitchReceiver, Continuation continuation) {
        super(2, continuation);
        this.f14580e = context;
        this.f14581h = intent;
        this.f14582i = str;
        this.f14583j = smartSwitchReceiver;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l(this.f14580e, this.f14581h, this.f14582i, this.f14583j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) throws Throwable {
        l lVar = (l) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        lVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:101:0x02ce  */
    /* JADX WARN: Code duplicated, block: B:103:0x02df  */
    /* JADX WARN: Code duplicated, block: B:106:0x0302  */
    /* JADX WARN: Code duplicated, block: B:111:0x0333  */
    /* JADX WARN: Code duplicated, block: B:114:0x0337  */
    /* JADX WARN: Code duplicated, block: B:115:0x0339  */
    /* JADX WARN: Code duplicated, block: B:118:0x0352  */
    /* JADX WARN: Code duplicated, block: B:120:0x0380  */
    /* JADX WARN: Code duplicated, block: B:121:0x039a  */
    /* JADX WARN: Code duplicated, block: B:123:0x03a0  */
    /* JADX WARN: Code duplicated, block: B:128:0x03cb A[LOOP:2: B:126:0x03c5->B:128:0x03cb, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:131:0x03e4  */
    /* JADX WARN: Code duplicated, block: B:132:0x03e8  */
    /* JADX WARN: Code duplicated, block: B:134:0x03ec  */
    /* JADX WARN: Code duplicated, block: B:136:0x03f8  */
    /* JADX WARN: Code duplicated, block: B:139:0x0421  */
    /* JADX WARN: Code duplicated, block: B:142:0x0429  */
    /* JADX WARN: Code duplicated, block: B:144:0x0432  */
    /* JADX WARN: Code duplicated, block: B:148:0x0443 A[LOOP:3: B:146:0x043d->B:148:0x0443, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:151:0x0453  */
    /* JADX WARN: Code duplicated, block: B:152:0x0468  */
    /* JADX WARN: Code duplicated, block: B:155:0x0477  */
    /* JADX WARN: Code duplicated, block: B:157:0x04a2  */
    /* JADX WARN: Code duplicated, block: B:159:0x04a9  */
    /* JADX WARN: Code duplicated, block: B:161:0x04ae  */
    /* JADX WARN: Code duplicated, block: B:163:0x04b2  */
    /* JADX WARN: Code duplicated, block: B:165:0x04c7  */
    /* JADX WARN: Code duplicated, block: B:167:0x04cb  */
    /* JADX WARN: Code duplicated, block: B:168:0x04d9  */
    /* JADX WARN: Code duplicated, block: B:172:0x04e1  */
    /* JADX WARN: Code duplicated, block: B:174:0x04e6  */
    /* JADX WARN: Code duplicated, block: B:25:0x009c  */
    /* JADX WARN: Code duplicated, block: B:57:0x0135  */
    /* JADX WARN: Code duplicated, block: B:60:0x0142  */
    /* JADX WARN: Code duplicated, block: B:63:0x0149  */
    /* JADX WARN: Code duplicated, block: B:66:0x0150  */
    /* JADX WARN: Code duplicated, block: B:69:0x0157  */
    /* JADX WARN: Code duplicated, block: B:70:0x0159  */
    /* JADX WARN: Code duplicated, block: B:73:0x0160  */
    /* JADX WARN: Code duplicated, block: B:76:0x0185  */
    /* JADX WARN: Code duplicated, block: B:78:0x0191  */
    /* JADX WARN: Code duplicated, block: B:79:0x019c  */
    /* JADX WARN: Code duplicated, block: B:81:0x01a0  */
    /* JADX WARN: Code duplicated, block: B:84:0x022a  */
    /* JADX WARN: Code duplicated, block: B:86:0x0239  */
    /* JADX WARN: Code duplicated, block: B:89:0x023e  */
    /* JADX WARN: Code duplicated, block: B:91:0x0248  */
    /* JADX WARN: Code duplicated, block: B:93:0x0278  */
    /* JADX WARN: Code duplicated, block: B:97:0x028b A[LOOP:1: B:95:0x0285->B:97:0x028b, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:99:0x02ca  */
    /* JADX WARN: Instruction removed from duplicated block: B:103:0x02df, please report this as an issue */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        mm.f fVar;
        String str;
        BnrUtils bnrUtils;
        mm.f fVar2;
        int i6;
        mm.f fVar3;
        mm.f fVar4;
        mm.f fVar5;
        boolean z2;
        f1 f1Var;
        boolean z3;
        BnrUtils.BnrResult bnrResult;
        HoneySpaceInfo honeySpaceInfo;
        boolean zIsHomeOnlySpace;
        String str2;
        DisplayType displayType;
        Context context;
        Rune.Companion companion;
        Iterator it;
        boolean z9;
        i0 i0Var;
        BnrUtils bnrUtils2;
        BnrUtils.BnrResult bnrResultA;
        Iterator it2;
        List list;
        boolean z10;
        File file;
        m0 m0Var;
        Iterator it3;
        boolean z11;
        boolean z12;
        Intent intentPutExtra;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        d1 d1Var = new d1(this.f14580e);
        String str3 = this.f14582i;
        gi.k.l(str3, "it");
        SmartSwitchReceiver smartSwitchReceiver = this.f14583j;
        n nVar = smartSwitchReceiver.f8144m;
        HoneySpaceInfo honeySpaceInfo2 = (HoneySpaceInfo) smartSwitchReceiver.f8141j.getValue();
        Intent intent = this.f14581h;
        gi.k.m(intent, "intent");
        gi.k.m(nVar, "completeListener");
        gi.k.m(honeySpaceInfo2, "spaceInfo");
        d1Var.f14931z = honeySpaceInfo2;
        switch (str3) {
            case "com.samsung.knox.securefolder.REQUEST_BACKUP_HOMESCREEN_LAYOUT":
                fVar = new mm.f(BnrUtils.Action.BACKUP, Boolean.TRUE);
                break;
            case "com.sec.android.intent.action.REQUEST_RESTORE_HOMELAYOUT":
                fVar = new mm.f(BnrUtils.Action.RESTORE, Boolean.FALSE);
                break;
            case "com.sec.android.intent.action.REQUEST_BACKUP_HOMELAYOUT":
                fVar = new mm.f(BnrUtils.Action.BACKUP, Boolean.FALSE);
                break;
            case "com.samsung.android.intent.action.SMART_SWITCH_RESTORE_START":
                fVar = new mm.f(BnrUtils.Action.BNR_START, Boolean.FALSE);
                break;
            case "com.samsung.knox.securefolder.REQUEST_RESTORE_HOMESCREEN_LAYOUT":
                fVar = new mm.f(BnrUtils.Action.RESTORE, Boolean.TRUE);
                break;
            default:
                fVar = new mm.f(BnrUtils.Action.NO_ACTION, Boolean.FALSE);
                break;
        }
        d1Var.f14925s = fVar;
        BnrUtils.Action action = BnrUtils.Action.BNR_START;
        Context context2 = d1Var.f14913e;
        Object obj2 = fVar.f17966e;
        if (obj2 == action) {
            BnrUtils.INSTANCE.setSmartSwitchStartKey(context2);
            LogTagBuildersKt.infoToFile$default(d1Var, d1Var.f14913e, d1Var.f14924r, "set smart switch restore started", null, 8, null);
        } else if (obj2 != BnrUtils.Action.NO_ACTION) {
            d1Var.f14918l = intent.getBooleanExtra("debug_launcher", false);
            mm.f fVar6 = d1Var.f14925s;
            if (fVar6 == null) {
                gi.k.Z("neededAction");
                throw null;
            }
            BnrUtils.Action action2 = (BnrUtils.Action) fVar6.f17966e;
            g0 g0Var = d1Var.f14919m;
            g0Var.getClass();
            gi.k.m(action2, "request");
            String[] strArr = f0.f14959a[action2.ordinal()] == 1 ? g0.f14968e : new String[0];
            if (d1Var.f14918l) {
                if (!d1Var.f14918l) {
                    d1Var.f14926t = intent.getStringExtra("SESSION_KEY").toString();
                    d1Var.f14927u = intent.getStringExtra("EXPORT_SESSION_TIME").toString();
                    d1Var.f14928v = intent.getStringExtra("SOURCE").toString();
                    d1Var.f14929x = intent.getIntExtra("SECURITY_LEVEL", 0);
                    intent.getIntExtra(BnrUtils.KEY_DEBUG_LEVEL, 0);
                    ArrayList<String> stringArrayListExtra = intent.getStringArrayListExtra(BnrUtils.KEY_SAVE_PATH_URIS);
                    gi.k.k(stringArrayListExtra, "null cannot be cast to non-null type java.util.ArrayList<kotlin.String>{ kotlin.collections.TypeAliasesKt.ArrayList<kotlin.String> }");
                    d1Var.w = stringArrayListExtra;
                }
                String str4 = d1Var.f14927u;
                String str5 = d1Var.f14928v;
                int i10 = d1Var.f14929x;
                StringBuilder sb2 = new StringBuilder("path:");
                str = d1Var.f14923q;
                android.support.v4.media.e.A(sb2, str, ", sessionTime:", str4, ", source:");
                sb2.append(str5);
                sb2.append(", securityLevel:");
                sb2.append(i10);
                LogTagBuildersKt.info(d1Var, sb2.toString());
                bnrUtils = BnrUtils.INSTANCE;
                bnrUtils.setRestoreTargetScreen(intent);
                LogTagBuildersKt.info(d1Var, "is foldable to bar front restore : " + bnrUtils.isFoldableToBarCoverRestore());
                bnrUtils.setRestoreState(context2, intent);
                bnrUtils.setRestoreHomeup(intent);
                bnrUtils.setKeepDummyList(context2, intent);
                fVar2 = d1Var.f14925s;
                if (fVar2 == null) {
                    gi.k.Z("neededAction");
                    throw null;
                }
                i6 = b1.f14897a[((BnrUtils.Action) fVar2.f17966e).ordinal()];
                if (i6 == 1) {
                    fVar3 = d1Var.f14925s;
                    if (fVar3 == null) {
                        gi.k.Z("neededAction");
                        throw null;
                    }
                    d1Var.a(((Boolean) fVar3.f17967h).booleanValue(), intent, DisplayType.MAIN);
                    if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                        fVar4 = d1Var.f14925s;
                        if (fVar4 == null) {
                            gi.k.Z("neededAction");
                            throw null;
                        }
                        d1Var.a(((Boolean) fVar4.f17967h).booleanValue(), intent, DisplayType.COVER);
                    }
                } else if (i6 == 2) {
                    if (bnrUtils.isSecondRestore(context2)) {
                        bnrUtils.onPrepared();
                        gi.k.m(context2, "context");
                        BnrUtils.BnrResult bnrResult2 = new BnrUtils.BnrResult(0, 0, 0L, false, 8, null);
                        new SparseBooleanArray(2);
                        m0Var = new m0(context2);
                        m0Var.b(DisplayType.MAIN);
                        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                            m0Var.b(DisplayType.COVER);
                        }
                        it3 = ((List) m0Var.f15037h).iterator();
                        while (it3.hasNext()) {
                            ((SpaceDB) it3.next()).d();
                        }
                        bnrResult2.setSecondRestore(true);
                        nVar.a(bnrResult2, false);
                        context2.sendBroadcast(d1Var.b(bnrResult2, false, false), "com.wssnps.permission.COM_WSSNPS");
                        LogTagBuildersKt.info(d1Var, "2nd restoreComplete result : " + bnrResult2.getResult() + ", errorCode : " + bnrResult2.getErrorCode());
                        BnrUtils.INSTANCE.secondRestoreCompleted(context2);
                    } else {
                        fVar5 = d1Var.f14925s;
                        if (fVar5 == null) {
                            gi.k.Z("neededAction");
                            throw null;
                        }
                        boolean zBooleanValue = ((Boolean) fVar5.f17967h).booleanValue();
                        bnrUtils.onPrepared();
                        z2 = d1Var.f14918l;
                        f1Var = d1Var.f14921o;
                        if (z2) {
                            z3 = true;
                        } else {
                            LogTagBuildersKt.info(d1Var, "restore pathUris : " + d1Var.w);
                            list = d1Var.w;
                            f1Var.getClass();
                            if (f1.d(list).size() < 2) {
                                z10 = false;
                            } else {
                                file = new File(str);
                                f1Var.c(file);
                                d1Var.f14922p.i(intent, file);
                                z10 = true;
                            }
                            if (z10) {
                                z3 = true;
                            } else {
                                z3 = false;
                            }
                        }
                        bnrResult = new BnrUtils.BnrResult(1, 6, 0L, false, 8, null);
                        if (z3) {
                            i0Var = new i0(context2);
                            gi.k.l(str, "path");
                            String str6 = d1Var.f14928v;
                            bnrUtils2 = BnrUtils.INSTANCE;
                            bnrResult = i0.a(i0Var, null, str, str6, bnrUtils2.isFoldableToBarCoverRestore(), new c1(d1Var, 1), 1);
                            if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                                bnrResultA = i0.a(i0Var, DisplayType.COVER, str, d1Var.f14928v, false, new c1(d1Var, 2), 8);
                            } else {
                                if (bnrUtils2.isFoldableToBarCoverRestore()) {
                                    bnrResultA = i0.a(i0Var, DisplayType.MAIN, str, d1Var.f14928v, false, new c1(d1Var, 3), 8);
                                }
                                it2 = new e0(context2).f14940j.iterator();
                                while (it2.hasNext()) {
                                    ((SpaceDB) it2.next()).d();
                                }
                            }
                            bnrResult = bnrResultA;
                            it2 = new e0(context2).f14940j.iterator();
                            while (it2.hasNext()) {
                                ((SpaceDB) it2.next()).d();
                            }
                        }
                        if (context2.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getBoolean(BnrUtils.RESTORED_FROM_IOS, false)) {
                            honeySpaceInfo = d1Var.f14931z;
                            if (honeySpaceInfo == null) {
                                gi.k.Z("honeySpaceInfo");
                                throw null;
                            }
                            zIsHomeOnlySpace = honeySpaceInfo.isHomeOnlySpace();
                            str2 = "path";
                            SALogging.insertStatusLog$default(d1Var.e(), context2, SALogging.Constants.Status.RESTORED_HOME_MODE, zIsHomeOnlySpace ? 4 : 3, null, false, 24, null);
                            displayType = DisplayType.MAIN;
                            context = context2;
                            d1Var.g(zIsHomeOnlySpace, context, displayType);
                            companion = Rune.Companion;
                            if (companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                                d1Var.g(zIsHomeOnlySpace, context, DisplayType.COVER);
                            }
                            if (!zIsHomeOnlySpace) {
                                d1Var.f(context, displayType);
                                if (companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                                    d1Var.f(context, DisplayType.COVER);
                                }
                                it = d1Var.f14917k.iterator();
                                while (it.hasNext()) {
                                    ((SpaceDB) it.next()).d();
                                }
                            }
                        } else {
                            str2 = "path";
                            context = context2;
                        }
                        if (bnrResult.getResult() == 0) {
                            z9 = false;
                            SharedPreferences.Editor editorEdit = context.getSharedPreferences(BnrUtils.TSS_PREFERENCES_KEY, 0).edit();
                            editorEdit.putBoolean(BnrUtils.BACKUP_RESTORE_RESULT, true);
                            editorEdit.apply();
                        } else {
                            z9 = false;
                        }
                        nVar.a(bnrResult, z9);
                        context.sendBroadcast(d1Var.b(bnrResult, z9, zBooleanValue), "com.wssnps.permission.COM_WSSNPS");
                        if (!d1Var.f14918l) {
                            gi.k.l(str, str2);
                            f1Var.b(str);
                        }
                        LogTagBuildersKt.info(d1Var, "restoreComplete result : " + bnrResult.getResult() + ", errorCode : " + bnrResult.getErrorCode());
                        BnrUtils.INSTANCE.onCompleted();
                    }
                }
            } else {
                gi.k.m(context2, "context");
                if (strArr.length == 0) {
                    LogTagBuildersKt.warn(g0Var, "hasSelfPermission : no permissions to check.");
                } else {
                    int length = strArr.length;
                    int i11 = 0;
                    while (true) {
                        if (i11 < length) {
                            int i12 = length;
                            if (n0.g.a(context2, strArr[i11]) != 0) {
                                z11 = false;
                            } else {
                                i11++;
                                length = i12;
                            }
                        }
                    }
                    if (!z11) {
                        LogTagBuildersKt.info(d1Var, "Has no permission for SmartSwitch");
                        switch (str3) {
                            case "com.samsung.knox.securefolder.REQUEST_BACKUP_HOMESCREEN_LAYOUT":
                                z12 = true;
                                intentPutExtra = new Intent(str3).putExtra("RESULT", 1).putExtra("ERR_CODE", 4).putExtra("REQ_SIZE", 0).putExtra("SOURCE", intent.getStringExtra("SOURCE"));
                                if (z12) {
                                    intentPutExtra.putExtra("EXPORT_SESSION_TIME", intent.getStringExtra("EXPORT_SESSION_TIME"));
                                }
                                context2.sendBroadcast(intentPutExtra);
                                break;
                            case "com.sec.android.intent.action.REQUEST_RESTORE_HOMELAYOUT":
                                z12 = false;
                                intentPutExtra = new Intent(str3).putExtra("RESULT", 1).putExtra("ERR_CODE", 4).putExtra("REQ_SIZE", 0).putExtra("SOURCE", intent.getStringExtra("SOURCE"));
                                if (z12) {
                                    intentPutExtra.putExtra("EXPORT_SESSION_TIME", intent.getStringExtra("EXPORT_SESSION_TIME"));
                                }
                                context2.sendBroadcast(intentPutExtra);
                                break;
                            case "com.sec.android.intent.action.REQUEST_BACKUP_HOMELAYOUT":
                                z12 = true;
                                intentPutExtra = new Intent(str3).putExtra("RESULT", 1).putExtra("ERR_CODE", 4).putExtra("REQ_SIZE", 0).putExtra("SOURCE", intent.getStringExtra("SOURCE"));
                                if (z12) {
                                    intentPutExtra.putExtra("EXPORT_SESSION_TIME", intent.getStringExtra("EXPORT_SESSION_TIME"));
                                }
                                context2.sendBroadcast(intentPutExtra);
                                break;
                            case "com.samsung.knox.securefolder.REQUEST_RESTORE_HOMESCREEN_LAYOUT":
                                z12 = false;
                                intentPutExtra = new Intent(str3).putExtra("RESULT", 1).putExtra("ERR_CODE", 4).putExtra("REQ_SIZE", 0).putExtra("SOURCE", intent.getStringExtra("SOURCE"));
                                if (z12) {
                                    intentPutExtra.putExtra("EXPORT_SESSION_TIME", intent.getStringExtra("EXPORT_SESSION_TIME"));
                                }
                                context2.sendBroadcast(intentPutExtra);
                                break;
                            default:
                                LogTagBuildersKt.info(d1Var, "This action is not working : ".concat(str3));
                                break;
                        }
                    } else {
                        if (!d1Var.f14918l) {
                            d1Var.f14926t = intent.getStringExtra("SESSION_KEY").toString();
                            d1Var.f14927u = intent.getStringExtra("EXPORT_SESSION_TIME").toString();
                            d1Var.f14928v = intent.getStringExtra("SOURCE").toString();
                            d1Var.f14929x = intent.getIntExtra("SECURITY_LEVEL", 0);
                            intent.getIntExtra(BnrUtils.KEY_DEBUG_LEVEL, 0);
                            ArrayList<String> stringArrayListExtra2 = intent.getStringArrayListExtra(BnrUtils.KEY_SAVE_PATH_URIS);
                            gi.k.k(stringArrayListExtra2, "null cannot be cast to non-null type java.util.ArrayList<kotlin.String>{ kotlin.collections.TypeAliasesKt.ArrayList<kotlin.String> }");
                            d1Var.w = stringArrayListExtra2;
                        }
                        String str7 = d1Var.f14927u;
                        String str8 = d1Var.f14928v;
                        int i13 = d1Var.f14929x;
                        StringBuilder sb3 = new StringBuilder("path:");
                        str = d1Var.f14923q;
                        android.support.v4.media.e.A(sb3, str, ", sessionTime:", str7, ", source:");
                        sb3.append(str8);
                        sb3.append(", securityLevel:");
                        sb3.append(i13);
                        LogTagBuildersKt.info(d1Var, sb3.toString());
                        bnrUtils = BnrUtils.INSTANCE;
                        bnrUtils.setRestoreTargetScreen(intent);
                        LogTagBuildersKt.info(d1Var, "is foldable to bar front restore : " + bnrUtils.isFoldableToBarCoverRestore());
                        bnrUtils.setRestoreState(context2, intent);
                        bnrUtils.setRestoreHomeup(intent);
                        bnrUtils.setKeepDummyList(context2, intent);
                        fVar2 = d1Var.f14925s;
                        if (fVar2 == null) {
                            gi.k.Z("neededAction");
                            throw null;
                        }
                        i6 = b1.f14897a[((BnrUtils.Action) fVar2.f17966e).ordinal()];
                        if (i6 == 1) {
                            fVar3 = d1Var.f14925s;
                            if (fVar3 == null) {
                                gi.k.Z("neededAction");
                                throw null;
                            }
                            d1Var.a(((Boolean) fVar3.f17967h).booleanValue(), intent, DisplayType.MAIN);
                            if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                                fVar4 = d1Var.f14925s;
                                if (fVar4 == null) {
                                    gi.k.Z("neededAction");
                                    throw null;
                                }
                                d1Var.a(((Boolean) fVar4.f17967h).booleanValue(), intent, DisplayType.COVER);
                            }
                        } else if (i6 == 2) {
                            if (bnrUtils.isSecondRestore(context2)) {
                                bnrUtils.onPrepared();
                                gi.k.m(context2, "context");
                                BnrUtils.BnrResult bnrResult3 = new BnrUtils.BnrResult(0, 0, 0L, false, 8, null);
                                new SparseBooleanArray(2);
                                m0Var = new m0(context2);
                                m0Var.b(DisplayType.MAIN);
                                if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                                    m0Var.b(DisplayType.COVER);
                                }
                                it3 = ((List) m0Var.f15037h).iterator();
                                while (it3.hasNext()) {
                                    ((SpaceDB) it3.next()).d();
                                }
                                bnrResult3.setSecondRestore(true);
                                nVar.a(bnrResult3, false);
                                context2.sendBroadcast(d1Var.b(bnrResult3, false, false), "com.wssnps.permission.COM_WSSNPS");
                                LogTagBuildersKt.info(d1Var, "2nd restoreComplete result : " + bnrResult3.getResult() + ", errorCode : " + bnrResult3.getErrorCode());
                                BnrUtils.INSTANCE.secondRestoreCompleted(context2);
                            } else {
                                fVar5 = d1Var.f14925s;
                                if (fVar5 == null) {
                                    gi.k.Z("neededAction");
                                    throw null;
                                }
                                boolean zBooleanValue2 = ((Boolean) fVar5.f17967h).booleanValue();
                                bnrUtils.onPrepared();
                                z2 = d1Var.f14918l;
                                f1Var = d1Var.f14921o;
                                if (z2) {
                                    LogTagBuildersKt.info(d1Var, "restore pathUris : " + d1Var.w);
                                    list = d1Var.w;
                                    f1Var.getClass();
                                    if (f1.d(list).size() < 2) {
                                        z10 = false;
                                    } else {
                                        file = new File(str);
                                        f1Var.c(file);
                                        try {
                                            d1Var.f14922p.i(intent, file);
                                            z10 = true;
                                        } catch (Exception e3) {
                                            LogTagBuildersKt.warn(d1Var, "Fail to copy restored file to [" + file + "], intent[" + intent + "], " + e3);
                                            z10 = false;
                                        }
                                    }
                                    if (z10) {
                                        z3 = true;
                                    } else {
                                        z3 = false;
                                    }
                                } else {
                                    z3 = true;
                                }
                                bnrResult = new BnrUtils.BnrResult(1, 6, 0L, false, 8, null);
                                if (z3) {
                                    i0Var = new i0(context2);
                                    gi.k.l(str, "path");
                                    String str9 = d1Var.f14928v;
                                    bnrUtils2 = BnrUtils.INSTANCE;
                                    bnrResult = i0.a(i0Var, null, str, str9, bnrUtils2.isFoldableToBarCoverRestore(), new c1(d1Var, 1), 1);
                                    if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                                        bnrResultA = i0.a(i0Var, DisplayType.COVER, str, d1Var.f14928v, false, new c1(d1Var, 2), 8);
                                    } else {
                                        if (bnrUtils2.isFoldableToBarCoverRestore()) {
                                            bnrResultA = i0.a(i0Var, DisplayType.MAIN, str, d1Var.f14928v, false, new c1(d1Var, 3), 8);
                                        }
                                        it2 = new e0(context2).f14940j.iterator();
                                        while (it2.hasNext()) {
                                            ((SpaceDB) it2.next()).d();
                                        }
                                    }
                                    bnrResult = bnrResultA;
                                    it2 = new e0(context2).f14940j.iterator();
                                    while (it2.hasNext()) {
                                        ((SpaceDB) it2.next()).d();
                                    }
                                }
                                if (context2.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getBoolean(BnrUtils.RESTORED_FROM_IOS, false)) {
                                    str2 = "path";
                                    context = context2;
                                } else {
                                    honeySpaceInfo = d1Var.f14931z;
                                    if (honeySpaceInfo == null) {
                                        gi.k.Z("honeySpaceInfo");
                                        throw null;
                                    }
                                    zIsHomeOnlySpace = honeySpaceInfo.isHomeOnlySpace();
                                    str2 = "path";
                                    SALogging.insertStatusLog$default(d1Var.e(), context2, SALogging.Constants.Status.RESTORED_HOME_MODE, zIsHomeOnlySpace ? 4 : 3, null, false, 24, null);
                                    displayType = DisplayType.MAIN;
                                    context = context2;
                                    d1Var.g(zIsHomeOnlySpace, context, displayType);
                                    companion = Rune.Companion;
                                    if (companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                                        d1Var.g(zIsHomeOnlySpace, context, DisplayType.COVER);
                                    }
                                    if (!zIsHomeOnlySpace) {
                                        d1Var.f(context, displayType);
                                        if (companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                                            d1Var.f(context, DisplayType.COVER);
                                        }
                                        it = d1Var.f14917k.iterator();
                                        while (it.hasNext()) {
                                            ((SpaceDB) it.next()).d();
                                        }
                                    }
                                }
                                if (bnrResult.getResult() == 0) {
                                    z9 = false;
                                    SharedPreferences.Editor editorEdit2 = context.getSharedPreferences(BnrUtils.TSS_PREFERENCES_KEY, 0).edit();
                                    editorEdit2.putBoolean(BnrUtils.BACKUP_RESTORE_RESULT, true);
                                    editorEdit2.apply();
                                } else {
                                    z9 = false;
                                }
                                nVar.a(bnrResult, z9);
                                context.sendBroadcast(d1Var.b(bnrResult, z9, zBooleanValue2), "com.wssnps.permission.COM_WSSNPS");
                                if (!d1Var.f14918l) {
                                    gi.k.l(str, str2);
                                    f1Var.b(str);
                                }
                                LogTagBuildersKt.info(d1Var, "restoreComplete result : " + bnrResult.getResult() + ", errorCode : " + bnrResult.getErrorCode());
                                BnrUtils.INSTANCE.onCompleted();
                            }
                        }
                    }
                }
                z11 = true;
                if (!z11) {
                    LogTagBuildersKt.info(d1Var, "Has no permission for SmartSwitch");
                    switch (str3) {
                        case -1567630407:
                            if (str3.equals(BnrUtils.REQUEST_BACKUP_HOMESCREEN_FOR_SECURE_FOLDER)) {
                                z12 = true;
                                intentPutExtra = new Intent(str3).putExtra("RESULT", 1).putExtra("ERR_CODE", 4).putExtra("REQ_SIZE", 0).putExtra("SOURCE", intent.getStringExtra("SOURCE"));
                                if (z12) {
                                    intentPutExtra.putExtra("EXPORT_SESSION_TIME", intent.getStringExtra("EXPORT_SESSION_TIME"));
                                }
                                context2.sendBroadcast(intentPutExtra);
                            } else {
                                LogTagBuildersKt.info(d1Var, "This action is not working : ".concat(str3));
                            }
                            break;
                        case -1472661031:
                            if (str3.equals(BnrUtils.REQUEST_RESTORE_HOMESCREEN)) {
                                z12 = false;
                                intentPutExtra = new Intent(str3).putExtra("RESULT", 1).putExtra("ERR_CODE", 4).putExtra("REQ_SIZE", 0).putExtra("SOURCE", intent.getStringExtra("SOURCE"));
                                if (z12) {
                                    intentPutExtra.putExtra("EXPORT_SESSION_TIME", intent.getStringExtra("EXPORT_SESSION_TIME"));
                                }
                                context2.sendBroadcast(intentPutExtra);
                            } else {
                                LogTagBuildersKt.info(d1Var, "This action is not working : ".concat(str3));
                            }
                            break;
                        case 1155763431:
                            if (str3.equals(BnrUtils.REQUEST_BACKUP_HOMESCREEN)) {
                                z12 = true;
                                intentPutExtra = new Intent(str3).putExtra("RESULT", 1).putExtra("ERR_CODE", 4).putExtra("REQ_SIZE", 0).putExtra("SOURCE", intent.getStringExtra("SOURCE"));
                                if (z12) {
                                    intentPutExtra.putExtra("EXPORT_SESSION_TIME", intent.getStringExtra("EXPORT_SESSION_TIME"));
                                }
                                context2.sendBroadcast(intentPutExtra);
                            } else {
                                LogTagBuildersKt.info(d1Var, "This action is not working : ".concat(str3));
                            }
                            break;
                        case 1938746933:
                            if (str3.equals(BnrUtils.REQUEST_RESTORE_HOMESCREEN_FOR_SECURE_FOLDER)) {
                                z12 = false;
                                intentPutExtra = new Intent(str3).putExtra("RESULT", 1).putExtra("ERR_CODE", 4).putExtra("REQ_SIZE", 0).putExtra("SOURCE", intent.getStringExtra("SOURCE"));
                                if (z12) {
                                    intentPutExtra.putExtra("EXPORT_SESSION_TIME", intent.getStringExtra("EXPORT_SESSION_TIME"));
                                }
                                context2.sendBroadcast(intentPutExtra);
                            } else {
                                LogTagBuildersKt.info(d1Var, "This action is not working : ".concat(str3));
                            }
                            break;
                        default:
                            LogTagBuildersKt.info(d1Var, "This action is not working : ".concat(str3));
                            break;
                    }
                } else {
                    if (!d1Var.f14918l) {
                        d1Var.f14926t = intent.getStringExtra("SESSION_KEY").toString();
                        d1Var.f14927u = intent.getStringExtra("EXPORT_SESSION_TIME").toString();
                        d1Var.f14928v = intent.getStringExtra("SOURCE").toString();
                        d1Var.f14929x = intent.getIntExtra("SECURITY_LEVEL", 0);
                        intent.getIntExtra(BnrUtils.KEY_DEBUG_LEVEL, 0);
                        ArrayList<String> stringArrayListExtra3 = intent.getStringArrayListExtra(BnrUtils.KEY_SAVE_PATH_URIS);
                        gi.k.k(stringArrayListExtra3, "null cannot be cast to non-null type java.util.ArrayList<kotlin.String>{ kotlin.collections.TypeAliasesKt.ArrayList<kotlin.String> }");
                        d1Var.w = stringArrayListExtra3;
                    }
                    String str10 = d1Var.f14927u;
                    String str11 = d1Var.f14928v;
                    int i14 = d1Var.f14929x;
                    StringBuilder sb4 = new StringBuilder("path:");
                    str = d1Var.f14923q;
                    android.support.v4.media.e.A(sb4, str, ", sessionTime:", str10, ", source:");
                    sb4.append(str11);
                    sb4.append(", securityLevel:");
                    sb4.append(i14);
                    LogTagBuildersKt.info(d1Var, sb4.toString());
                    bnrUtils = BnrUtils.INSTANCE;
                    bnrUtils.setRestoreTargetScreen(intent);
                    LogTagBuildersKt.info(d1Var, "is foldable to bar front restore : " + bnrUtils.isFoldableToBarCoverRestore());
                    bnrUtils.setRestoreState(context2, intent);
                    bnrUtils.setRestoreHomeup(intent);
                    bnrUtils.setKeepDummyList(context2, intent);
                    fVar2 = d1Var.f14925s;
                    if (fVar2 == null) {
                        gi.k.Z("neededAction");
                        throw null;
                    }
                    i6 = b1.f14897a[((BnrUtils.Action) fVar2.f17966e).ordinal()];
                    if (i6 == 1) {
                        fVar3 = d1Var.f14925s;
                        if (fVar3 == null) {
                            gi.k.Z("neededAction");
                            throw null;
                        }
                        d1Var.a(((Boolean) fVar3.f17967h).booleanValue(), intent, DisplayType.MAIN);
                        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                            fVar4 = d1Var.f14925s;
                            if (fVar4 == null) {
                                gi.k.Z("neededAction");
                                throw null;
                            }
                            d1Var.a(((Boolean) fVar4.f17967h).booleanValue(), intent, DisplayType.COVER);
                        }
                    } else if (i6 == 2) {
                        if (bnrUtils.isSecondRestore(context2)) {
                            bnrUtils.onPrepared();
                            gi.k.m(context2, "context");
                            BnrUtils.BnrResult bnrResult4 = new BnrUtils.BnrResult(0, 0, 0L, false, 8, null);
                            new SparseBooleanArray(2);
                            m0Var = new m0(context2);
                            m0Var.b(DisplayType.MAIN);
                            if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                                m0Var.b(DisplayType.COVER);
                            }
                            it3 = ((List) m0Var.f15037h).iterator();
                            while (it3.hasNext()) {
                                ((SpaceDB) it3.next()).d();
                            }
                            bnrResult4.setSecondRestore(true);
                            nVar.a(bnrResult4, false);
                            context2.sendBroadcast(d1Var.b(bnrResult4, false, false), "com.wssnps.permission.COM_WSSNPS");
                            LogTagBuildersKt.info(d1Var, "2nd restoreComplete result : " + bnrResult4.getResult() + ", errorCode : " + bnrResult4.getErrorCode());
                            BnrUtils.INSTANCE.secondRestoreCompleted(context2);
                        } else {
                            fVar5 = d1Var.f14925s;
                            if (fVar5 == null) {
                                gi.k.Z("neededAction");
                                throw null;
                            }
                            boolean zBooleanValue3 = ((Boolean) fVar5.f17967h).booleanValue();
                            bnrUtils.onPrepared();
                            z2 = d1Var.f14918l;
                            f1Var = d1Var.f14921o;
                            if (z2) {
                                LogTagBuildersKt.info(d1Var, "restore pathUris : " + d1Var.w);
                                list = d1Var.w;
                                f1Var.getClass();
                                if (f1.d(list).size() < 2) {
                                    z10 = false;
                                } else {
                                    file = new File(str);
                                    f1Var.c(file);
                                    d1Var.f14922p.i(intent, file);
                                    z10 = true;
                                }
                                if (z10) {
                                    z3 = true;
                                } else {
                                    z3 = false;
                                }
                            } else {
                                z3 = true;
                            }
                            bnrResult = new BnrUtils.BnrResult(1, 6, 0L, false, 8, null);
                            if (z3) {
                                i0Var = new i0(context2);
                                gi.k.l(str, "path");
                                String str12 = d1Var.f14928v;
                                bnrUtils2 = BnrUtils.INSTANCE;
                                bnrResult = i0.a(i0Var, null, str, str12, bnrUtils2.isFoldableToBarCoverRestore(), new c1(d1Var, 1), 1);
                                if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                                    bnrResultA = i0.a(i0Var, DisplayType.COVER, str, d1Var.f14928v, false, new c1(d1Var, 2), 8);
                                } else {
                                    if (bnrUtils2.isFoldableToBarCoverRestore()) {
                                        bnrResultA = i0.a(i0Var, DisplayType.MAIN, str, d1Var.f14928v, false, new c1(d1Var, 3), 8);
                                    }
                                    it2 = new e0(context2).f14940j.iterator();
                                    while (it2.hasNext()) {
                                        ((SpaceDB) it2.next()).d();
                                    }
                                }
                                bnrResult = bnrResultA;
                                it2 = new e0(context2).f14940j.iterator();
                                while (it2.hasNext()) {
                                    ((SpaceDB) it2.next()).d();
                                }
                            }
                            if (context2.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getBoolean(BnrUtils.RESTORED_FROM_IOS, false)) {
                                str2 = "path";
                                context = context2;
                            } else {
                                honeySpaceInfo = d1Var.f14931z;
                                if (honeySpaceInfo == null) {
                                    gi.k.Z("honeySpaceInfo");
                                    throw null;
                                }
                                zIsHomeOnlySpace = honeySpaceInfo.isHomeOnlySpace();
                                str2 = "path";
                                SALogging.insertStatusLog$default(d1Var.e(), context2, SALogging.Constants.Status.RESTORED_HOME_MODE, zIsHomeOnlySpace ? 4 : 3, null, false, 24, null);
                                displayType = DisplayType.MAIN;
                                context = context2;
                                d1Var.g(zIsHomeOnlySpace, context, displayType);
                                companion = Rune.Companion;
                                if (companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                                    d1Var.g(zIsHomeOnlySpace, context, DisplayType.COVER);
                                }
                                if (!zIsHomeOnlySpace) {
                                    d1Var.f(context, displayType);
                                    if (companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                                        d1Var.f(context, DisplayType.COVER);
                                    }
                                    it = d1Var.f14917k.iterator();
                                    while (it.hasNext()) {
                                        ((SpaceDB) it.next()).d();
                                    }
                                }
                            }
                            if (bnrResult.getResult() == 0) {
                                z9 = false;
                                SharedPreferences.Editor editorEdit3 = context.getSharedPreferences(BnrUtils.TSS_PREFERENCES_KEY, 0).edit();
                                editorEdit3.putBoolean(BnrUtils.BACKUP_RESTORE_RESULT, true);
                                editorEdit3.apply();
                            } else {
                                z9 = false;
                            }
                            nVar.a(bnrResult, z9);
                            context.sendBroadcast(d1Var.b(bnrResult, z9, zBooleanValue3), "com.wssnps.permission.COM_WSSNPS");
                            if (!d1Var.f14918l) {
                                gi.k.l(str, str2);
                                f1Var.b(str);
                            }
                            LogTagBuildersKt.info(d1Var, "restoreComplete result : " + bnrResult.getResult() + ", errorCode : " + bnrResult.getErrorCode());
                            BnrUtils.INSTANCE.onCompleted();
                        }
                    }
                }
            }
        }
        return mm.n.f17980a;
    }
}
