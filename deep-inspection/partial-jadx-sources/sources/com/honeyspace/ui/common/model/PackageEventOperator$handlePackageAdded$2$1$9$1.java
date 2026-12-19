package com.honeyspace.ui.common.model;

import android.content.ComponentName;
import android.content.pm.LauncherActivityInfo;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.PackageOperation;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.model.PackageEventOperator$handlePackageAdded$2$1$9$1", f = "PackageEventOperator.kt", i = {}, l = {638, 642}, m = "invokeSuspend", n = {}, s = {})
public final class PackageEventOperator$handlePackageAdded$2$1$9$1 extends SuspendLambda implements e {
    final /* synthetic */ List<ComponentName> $activeComponents;
    final /* synthetic */ PackageOperation.Added $event;
    final /* synthetic */ List<ComponentKey> $existComponentList;
    final /* synthetic */ LauncherActivityInfo $info;
    final /* synthetic */ AppItem $it;
    final /* synthetic */ e $promisedItemOperator;
    int label;
    final /* synthetic */ PackageEventOperator<T> this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PackageEventOperator$handlePackageAdded$2$1$9$1(List<ComponentName> list, AppItem appItem, PackageEventOperator<T> packageEventOperator, PackageOperation.Added added, List<ComponentKey> list2, e eVar, LauncherActivityInfo launcherActivityInfo, Continuation<? super PackageEventOperator$handlePackageAdded$2$1$9$1> continuation) {
        super(2, continuation);
        this.$activeComponents = list;
        this.$it = appItem;
        this.this$0 = packageEventOperator;
        this.$event = added;
        this.$existComponentList = list2;
        this.$promisedItemOperator = eVar;
        this.$info = launcherActivityInfo;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new PackageEventOperator$handlePackageAdded$2$1$9$1(this.$activeComponents, this.$it, this.this$0, this.$event, this.$existComponentList, this.$promisedItemOperator, this.$info, continuation);
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    /*  JADX ERROR: JadxRuntimeException in pass: ModVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't change immutable type kotlin.coroutines.Continuation to com.honeyspace.ui.common.model.PackageEventOperator$handlePackageAdded$2$1$9$1 for r7v6 'this'  kotlin.coroutines.Continuation
        	at jadx.core.dex.instructions.args.SSAVar.setType(SSAVar.java:114)
        	at jadx.core.dex.instructions.args.RegisterArg.setType(RegisterArg.java:52)
        	at jadx.core.dex.visitors.ModVisitor.removeCheckCast(ModVisitor.java:417)
        	at jadx.core.dex.visitors.ModVisitor.replaceStep(ModVisitor.java:152)
        	at jadx.core.dex.visitors.ModVisitor.visit(ModVisitor.java:96)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r8) {
        /*
            r7 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r7.label
            r2 = 0
            r3 = 2
            r4 = 1
            if (r1 == 0) goto L1f
            if (r1 == r4) goto L1b
            if (r1 != r3) goto L13
            uh.a.l0(r8)
            goto L75
        L13:
            java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
            java.lang.String r8 = "call to 'resume' before 'invoke' with coroutine"
            r7.<init>(r8)
            throw r7
        L1b:
            uh.a.l0(r8)
            goto L53
        L1f:
            uh.a.l0(r8)
            java.util.List<android.content.ComponentName> r8 = r7.$activeComponents
            com.honeyspace.sdk.source.entity.AppItem r1 = r7.$it
            com.honeyspace.sdk.source.entity.ComponentKey r1 = r1.getComponent()
            android.content.ComponentName r1 = r1.getComponentName()
            boolean r8 = r8.contains(r1)
            if (r8 != 0) goto L5f
            com.honeyspace.ui.common.model.PackageEventOperator<T> r8 = r7.this$0
            com.honeyspace.sdk.source.entity.PackageOperation$Added r1 = r7.$event
            java.util.List r1 = r1.getInfoList()
            java.util.List<com.honeyspace.sdk.source.entity.ComponentKey> r5 = r7.$existComponentList
            com.honeyspace.sdk.source.entity.AppItem r6 = r7.$it
            boolean r8 = com.honeyspace.ui.common.model.PackageEventOperator.access$replaceComponent(r8, r1, r5, r6)
            if (r8 == 0) goto L5f
            com.honeyspace.ui.common.model.PackageEventOperator<T> r8 = r7.this$0
            com.honeyspace.sdk.source.entity.AppItem r1 = r7.$it
            r7.label = r4
            java.lang.Object r8 = r8.updateIconAndLabel(r1, r7)
            if (r8 != r0) goto L53
            return r0
        L53:
            um.e r8 = r7.$promisedItemOperator
            com.honeyspace.sdk.source.entity.AppItem r7 = r7.$it
            java.lang.Boolean r0 = kotlin.coroutines.jvm.internal.Boxing.boxBoolean(r2)
            r8.invoke(r7, r0)
            goto L80
        L5f:
            com.honeyspace.ui.common.model.PackageEventOperator<T> r8 = r7.this$0
            com.honeyspace.sdk.source.entity.AppItem r1 = r7.$it
            android.content.pm.LauncherActivityInfo r4 = r7.$info
            com.honeyspace.ui.common.model.PackageEventOperator.access$updateComponentKeyIfNeeded(r8, r1, r4)
            com.honeyspace.ui.common.model.PackageEventOperator<T> r8 = r7.this$0
            com.honeyspace.sdk.source.entity.AppItem r1 = r7.$it
            r7.label = r3
            java.lang.Object r8 = r8.updateIconAndLabel(r1, r7)
            if (r8 != r0) goto L75
            return r0
        L75:
            um.e r8 = r7.$promisedItemOperator
            com.honeyspace.sdk.source.entity.AppItem r7 = r7.$it
            java.lang.Boolean r0 = kotlin.coroutines.jvm.internal.Boxing.boxBoolean(r2)
            r8.invoke(r7, r0)
        L80:
            mm.n r7 = mm.n.f17980a
            return r7
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.common.model.PackageEventOperator$handlePackageAdded$2$1$9$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((PackageEventOperator$handlePackageAdded$2$1$9$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
