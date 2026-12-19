package com.honeyspace.core.repository;

import android.content.pm.ShortcutInfo;
import android.os.UserHandle;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.SpaceData;
import com.honeyspace.sdk.database.field.ItemType;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public LinkedHashMap f5923e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f5924h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f5925i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ UserHandle f5926j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ j f5927k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(UserHandle userHandle, j jVar, Continuation continuation) {
        super(2, continuation);
        this.f5926j = userHandle;
        this.f5927k = jVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f5926j, this.f5927k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        int i6;
        LinkedHashMap linkedHashMap;
        String intent;
        String intent2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f5925i;
        UserHandle userHandle = this.f5926j;
        j jVar = this.f5927k;
        if (i10 == 0) {
            uh.a.l0(obj);
            LinkedHashMap linkedHashMap2 = new LinkedHashMap();
            int iSemGetIdentifier = userHandle.semGetIdentifier();
            w8.h0 h0VarR = jVar.f5981n.r();
            this.f5923e = linkedHashMap2;
            this.f5924h = iSemGetIdentifier;
            this.f5925i = 1;
            Object objQ = h0VarR.q(this);
            if (objQ == coroutine_suspended) {
                return coroutine_suspended;
            }
            i6 = iSemGetIdentifier;
            obj = objQ;
            linkedHashMap = linkedHashMap2;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i6 = this.f5924h;
            linkedHashMap = this.f5923e;
            uh.a.l0(obj);
        }
        for (SpaceData spaceData : (Iterable) obj) {
            if (gi.k.d(spaceData.getDbName(), jVar.f5980m.getName())) {
                for (ItemData itemData : jVar.f5978k.getHoneyData(ItemType.DEEP_SHORTCUT)) {
                    if (itemData.getProfileId() == i6 && itemData.getIntent() != null && (intent = itemData.getIntent()) != null) {
                        j.n(intent, linkedHashMap);
                    }
                }
            } else {
                SpaceDB spaceDBC = j.c(jVar, spaceData.getDbName());
                for (ItemData itemData2 : spaceDBC.s().a(ItemType.DEEP_SHORTCUT.getValue())) {
                    if (itemData2.getProfileId() == i6 && itemData2.getIntent() != null && (intent2 = itemData2.getIntent()) != null) {
                        j.n(intent2, linkedHashMap);
                    }
                }
                spaceDBC.d();
            }
        }
        ShortcutInfo pendingShortcutInfo = jVar.f5982o.getPendingShortcutInfo();
        if (pendingShortcutInfo != null && gi.k.d(pendingShortcutInfo.getUserHandle(), userHandle)) {
            List list = (List) linkedHashMap.get(pendingShortcutInfo.getPackage());
            ArrayList arrayListX0 = list != null ? nm.m.X0(list) : new ArrayList();
            String id2 = pendingShortcutInfo.getId();
            gi.k.l(id2, "it.id");
            arrayListX0.add(id2);
            String str = pendingShortcutInfo.getPackage();
            gi.k.l(str, "it.`package`");
            linkedHashMap.put(str, nm.m.E0(arrayListX0));
            jVar.f5982o.setPendingShortcutInfo(null);
        }
        j.g(jVar, i6, linkedHashMap);
        return linkedHashMap;
    }
}
