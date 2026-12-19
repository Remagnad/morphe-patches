package rc;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Process;
import android.os.UserHandle;
import android.text.TextUtils;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.recents.OverviewEventHandler;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.samsung.android.lib.episode.EternalContract;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class h implements uc.a, LogTag {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final Uri f21628o = Uri.parse("content://com.samsung.android.mcfds.HandoffProvider");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f21629e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f21630h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySystemSource f21631i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f21632j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final MutableSharedFlow f21633k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final MutableSharedFlow f21634l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Flow f21635m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Flow f21636n;

    @Inject
    public h(@ApplicationContext Context context, OverviewEventHandler overviewEventHandler, CoroutineScope coroutineScope, HoneySystemSource honeySystemSource) {
        k.m(context, "context");
        k.m(overviewEventHandler, "overviewEventHandler");
        k.m(coroutineScope, "scope");
        k.m(honeySystemSource, "honeySystemSource");
        this.f21629e = context;
        this.f21630h = coroutineScope;
        this.f21631i = honeySystemSource;
        this.f21632j = "RecentscreenRepositoryImpl";
        this.f21633k = SharedFlowKt.MutableSharedFlow$default(1, 0, null, 6, null);
        this.f21634l = SharedFlowKt.MutableSharedFlow$default(1, 0, null, 6, null);
        this.f21635m = FlowKt.callbackFlow(new e(this, null));
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new b(overviewEventHandler, this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, Dispatchers.getDefault(), null, new d(this, null), 2, null);
        this.f21636n = FlowKt.callbackFlow(new f(this, null));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object a(h hVar, Bundle bundle, Continuation continuation) {
        g gVar;
        String string;
        String string2;
        Intent intent;
        Intent intent2;
        z zVar;
        z zVar2;
        String[] stringArray;
        Bitmap icon;
        CharSequence label;
        hVar.getClass();
        if (continuation instanceof g) {
            gVar = (g) continuation;
            int i6 = gVar.f21627m;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                gVar.f21627m = i6 - Integer.MIN_VALUE;
            } else {
                gVar = new g(hVar, continuation);
            }
        } else {
            gVar = new g(hVar, continuation);
        }
        Object obj = gVar.f21625k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = gVar.f21627m;
        CharSequence charSequence = "";
        BitmapDrawable bitmapDrawable = null;
        if (i10 == 0) {
            uh.a.l0(obj);
            boolean z2 = false;
            Bundle bundle2 = (bundle == null || (stringArray = bundle.getStringArray("packageNameArray")) == null) ? null : bundle.getBundle(stringArray[0]);
            if (bundle2 != null) {
                z zVar3 = new z();
                z zVar4 = new z();
                zVar3.f16619e = bundle2.getString(ParserConstants.ATTR_PACKAGE_NAME);
                String string3 = bundle2.getString(ParserConstants.ATTR_CLASS_NAME);
                int i11 = bundle2.getInt(EternalContract.EXTRA_DEVICE_TYPE);
                Byte bBoxByte = bundle2.containsKey("handoffByteData") ? Boxing.boxByte(bundle2.getByte("handoffByteData")) : null;
                if (!bundle2.containsKey("senderName") || (string = bundle2.getString("senderName")) == null) {
                    string = "";
                }
                boolean zIsEmpty = TextUtils.isEmpty(string);
                Context context = hVar.f21629e;
                if (zIsEmpty) {
                    string2 = i11 == 0 ? context.getString(R.string.hand_off_from_phone) : context.getString(R.string.hand_off_from_tablet);
                } else {
                    string2 = context.getString(R.string.hand_off_from_sender_name, string);
                }
                k.l(string2, "if (TextUtils.isEmpty(se…me, senderName)\n        }");
                zVar4.f16619e = string2;
                Object obj2 = zVar3.f16619e;
                if (((String) obj2) != null && string3 != null && i11 != -1) {
                    z2 = true;
                }
                if (z2) {
                    k.j(obj2);
                    String str = (String) obj2;
                    k.j(string3);
                    if (TextUtils.isEmpty(str) || TextUtils.isEmpty(string3)) {
                        intent = null;
                    } else {
                        intent = new Intent("android.intent.action.MAIN", (Uri) null);
                        intent.addCategory("android.intent.category.LAUNCHER");
                        intent.setComponent(new ComponentName(str, string3));
                        intent.addFlags(270532608);
                        intent.putExtra("handoff", true);
                        if (bBoxByte != null) {
                            intent.putExtra("handoffByteData", bBoxByte.byteValue());
                        }
                    }
                    if (intent != null) {
                        Object obj3 = zVar3.f16619e;
                        k.j(obj3);
                        ComponentName componentName = new ComponentName((String) obj3, string3);
                        UserHandle userHandleMyUserHandle = Process.myUserHandle();
                        k.l(userHandleMyUserHandle, "myUserHandle()");
                        ComponentKey componentKey = new ComponentKey(componentName, userHandleMyUserHandle);
                        IconSource iconSource = hVar.f21631i.getIconSource();
                        gVar.f21621e = hVar;
                        gVar.f21622h = zVar3;
                        gVar.f21623i = zVar4;
                        gVar.f21624j = intent;
                        gVar.f21627m = 1;
                        Object appIconAndLabel = iconSource.getAppIconAndLabel(componentKey, true, gVar);
                        if (appIconAndLabel == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        intent2 = intent;
                        zVar = zVar3;
                        obj = appIconAndLabel;
                        zVar2 = zVar4;
                    }
                }
            }
            return null;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        Intent intent3 = gVar.f21624j;
        zVar2 = gVar.f21623i;
        zVar = gVar.f21622h;
        h hVar2 = gVar.f21621e;
        uh.a.l0(obj);
        intent2 = intent3;
        hVar = hVar2;
        IconAndLabel iconAndLabel = (IconAndLabel) obj;
        if (iconAndLabel != null && (label = iconAndLabel.getLabel()) != null) {
            charSequence = label;
        }
        String string4 = charSequence.toString();
        if (iconAndLabel != null && (icon = iconAndLabel.getIcon()) != null) {
            Resources resources = hVar.f21629e.getResources();
            k.l(resources, "context.resources");
            bitmapDrawable = new BitmapDrawable(resources, icon);
        }
        return new tc.a(bitmapDrawable, (String) zVar2.f16619e, intent2, string4, (String) zVar.f16619e);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f21632j;
    }
}
