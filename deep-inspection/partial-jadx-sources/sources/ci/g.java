package ci;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import com.honeyspace.common.utils.MultiWindowUtils;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.samsung.app.honeyspace.edge.appsedge.app.addpair.AppsEdgeAddPairReceiver;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import ti.b0;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4635e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeAddPairReceiver f4636h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Context f4637i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Intent f4638j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(AppsEdgeAddPairReceiver appsEdgeAddPairReceiver, Context context, Intent intent, Continuation continuation) {
        super(2, continuation);
        this.f4636h = appsEdgeAddPairReceiver;
        this.f4637i = context;
        this.f4638j = intent;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g(this.f4636h, this.f4637i, this.f4638j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ComponentName componentNameUnflattenFromString;
        ComponentName componentNameUnflattenFromString2;
        ComponentName componentNameUnflattenFromString3;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f4635e;
        String string = null;
        Context context = this.f4637i;
        AppsEdgeAddPairReceiver appsEdgeAddPairReceiver = this.f4636h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
        uh.a.l0(obj);
        if (appsEdgeAddPairReceiver.preferencesHelper == null) {
            k.Z("preferencesHelper");
            throw null;
        }
        k.m(context, "context");
        if (context.getSharedPreferences("appsedge_pref", 0).getBoolean("is_first_launch", true)) {
            if (appsEdgeAddPairReceiver.preferencesHelper == null) {
                k.Z("preferencesHelper");
                throw null;
            }
            wi.a.a(context, "is_first_launch", Boxing.boxBoolean(false));
            b0 b0Var = appsEdgeAddPairReceiver.oldDatabaseMigration;
            if (b0Var == null) {
                k.Z("oldDatabaseMigration");
                throw null;
            }
            w wVarE = appsEdgeAddPairReceiver.e();
            this.f4635e = 1;
            if (b0Var.f(wVarE, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        int i10 = AppsEdgeAddPairReceiver.f7713n;
        appsEdgeAddPairReceiver.getClass();
        Intent intent = this.f4638j;
        String stringExtra = intent.getStringExtra("component_first");
        String strFlattenToShortString = (stringExtra == null || (componentNameUnflattenFromString3 = ComponentName.unflattenFromString(stringExtra)) == null) ? null : componentNameUnflattenFromString3.flattenToShortString();
        String stringExtra2 = intent.getStringExtra("component_second");
        String strFlattenToShortString2 = (stringExtra2 == null || (componentNameUnflattenFromString2 = ComponentName.unflattenFromString(stringExtra2)) == null) ? null : componentNameUnflattenFromString2.flattenToShortString();
        String stringExtra3 = intent.getStringExtra("component_third");
        String strFlattenToShortString3 = (stringExtra3 == null || (componentNameUnflattenFromString = ComponentName.unflattenFromString(stringExtra3)) == null) ? null : componentNameUnflattenFromString.flattenToShortString();
        if (strFlattenToShortString != null && strFlattenToShortString2 != null) {
            int intExtra = intent.getIntExtra("userId_first", -10000);
            int intExtra2 = intent.getIntExtra("userId_second", -10000);
            int intExtra3 = intent.getIntExtra("userId_third", -10000);
            int intExtra4 = intent.getIntExtra("pair_orientation", 4);
            float floatExtra = intent.getFloatExtra("divider_ratio", 0.5f);
            float floatExtra2 = intent.getFloatExtra("cell_divider_ratio", 0.5f);
            if (!MultiWindowUtils.INSTANCE.isSupportMultiSplit()) {
                StringBuilder sb2 = new StringBuilder("2;3;");
                sb2.append(floatExtra);
                sb2.append(";");
                sb2.append(floatExtra2);
                sb2.append(";");
                com.honeyspace.ui.common.parser.a.x(sb2, strFlattenToShortString, PairAppsItem.DELIMITER_USER_ID, intExtra, ";");
                sb2.append(strFlattenToShortString2);
                sb2.append(PairAppsItem.DELIMITER_USER_ID);
                sb2.append(intExtra2);
                sb2.append(";");
                string = sb2.toString();
            } else if (!ki.d.f16557f || strFlattenToShortString3 == null || intExtra3 == -10000) {
                StringBuilder sb3 = new StringBuilder("2;");
                sb3.append(intExtra4);
                sb3.append(";");
                sb3.append(floatExtra);
                sb3.append(";");
                sb3.append(floatExtra2);
                sb3.append(";");
                sb3.append(strFlattenToShortString);
                sb3.append(PairAppsItem.DELIMITER_USER_ID);
                sb3.append(intExtra);
                sb3.append(";");
                sb3.append(strFlattenToShortString2);
                sb3.append(PairAppsItem.DELIMITER_USER_ID);
                string = com.honeyspace.ui.common.parser.a.l(sb3, intExtra2, ";");
            } else {
                StringBuilder sb4 = new StringBuilder("3;");
                sb4.append(intExtra4);
                sb4.append(";");
                sb4.append(floatExtra);
                sb4.append(";");
                sb4.append(floatExtra2);
                sb4.append(";");
                sb4.append(strFlattenToShortString);
                sb4.append(PairAppsItem.DELIMITER_USER_ID);
                sb4.append(intExtra);
                sb4.append(";");
                sb4.append(strFlattenToShortString2);
                sb4.append(PairAppsItem.DELIMITER_USER_ID);
                sb4.append(intExtra2);
                sb4.append(";");
                sb4.append(strFlattenToShortString3);
                sb4.append(PairAppsItem.DELIMITER_USER_ID);
                string = com.honeyspace.ui.common.parser.a.l(sb4, intExtra3, ";");
            }
        }
        this.f4635e = 2;
        if (AppsEdgeAddPairReceiver.b(appsEdgeAddPairReceiver, context, string, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return n.f17980a;
    }
}
