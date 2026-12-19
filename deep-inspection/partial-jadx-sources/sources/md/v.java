package md;

import android.os.UserHandle;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;

/* JADX INFO: loaded from: classes2.dex */
public final class v implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IconItemDataCreator f17849e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySystemSource f17850h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f17851i;

    @Inject
    public v(IconItemDataCreator iconItemDataCreator, HoneySystemSource honeySystemSource) {
        gi.k.m(iconItemDataCreator, "iconItemDataCreator");
        gi.k.m(honeySystemSource, "honeySystemSource");
        this.f17849e = iconItemDataCreator;
        this.f17850h = honeySystemSource;
        this.f17851i = "SuggestedAppsItemMaker";
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object a(String str, UserHandle userHandle, Continuation continuation) {
        s sVar;
        if (continuation instanceof s) {
            sVar = (s) continuation;
            int i6 = sVar.f17833i;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                sVar.f17833i = i6 - Integer.MIN_VALUE;
            } else {
                sVar = new s(this, continuation);
            }
        } else {
            sVar = new s(this, continuation);
        }
        s sVar2 = sVar;
        Object objCreateAppItem$default = sVar2.f17831e;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = sVar2.f17833i;
        if (i10 == 0) {
            uh.a.l0(objCreateAppItem$default);
            for (ComponentKey componentKey : this.f17850h.getPackageSource().getActivityList()) {
                if (gi.k.d(componentKey.getComponentName().getPackageName(), str) && gi.k.d(componentKey.getUser(), userHandle)) {
                    IconItemDataCreator iconItemDataCreator = this.f17849e;
                    String strFlattenToString = componentKey.getComponentName().flattenToString();
                    gi.k.l(strFlattenToString, "appsItem.componentName.flattenToString()");
                    int iSemGetIdentifier = componentKey.getUser().semGetIdentifier();
                    sVar2.f17833i = 1;
                    objCreateAppItem$default = IconItemDataCreator.createAppItem$default(iconItemDataCreator, -1, strFlattenToString, iSemGetIdentifier, (IconStyle) null, sVar2, 8, (Object) null);
                    if (objCreateAppItem$default == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
            LogTagBuildersKt.warn(this, "Fail to create ItemInfo from " + str);
            return null;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(objCreateAppItem$default);
        return new od.a((AppItem) objCreateAppItem$default);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object b(String str, UserHandle userHandle, Continuation continuation) {
        t tVar;
        if (continuation instanceof t) {
            tVar = (t) continuation;
            int i6 = tVar.f17838k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                tVar.f17838k = i6 - Integer.MIN_VALUE;
            } else {
                tVar = new t(this, continuation);
            }
        } else {
            tVar = new t(this, continuation);
        }
        Object objA = tVar.f17836i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = tVar.f17838k;
        if (i10 == 0) {
            uh.a.l0(objA);
            tVar.f17834e = this;
            tVar.f17835h = str;
            tVar.f17838k = 1;
            objA = a(str, userHandle, tVar);
            if (objA == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str = tVar.f17835h;
            this = tVar.f17834e;
            uh.a.l0(objA);
        }
        od.a aVar = (od.a) objA;
        if (aVar != null) {
            return aVar;
        }
        LogTagBuildersKt.warn(this, "Fail to get item " + str);
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x006e  */
    /* JADX WARN: Code duplicated, block: B:26:0x00a8 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:27:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:36:0x0092 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:38:? A[LOOP:0: B:19:0x0068->B:38:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:27:0x00a9 -> B:28:0x00ad). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object c(java.util.concurrent.CopyOnWriteArrayList r10, int r11, kotlin.coroutines.Continuation r12) {
        /*
            Method dump skipped, instruction units count: 206
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: md.v.c(java.util.concurrent.CopyOnWriteArrayList, int, kotlin.coroutines.Continuation):java.lang.Object");
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17851i;
    }
}
