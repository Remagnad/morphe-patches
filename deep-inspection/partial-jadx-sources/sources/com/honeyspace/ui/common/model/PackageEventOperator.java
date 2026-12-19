package com.honeyspace.ui.common.model;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.ShortcutInfo;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.os.Process;
import android.os.UserHandle;
import android.os.UserManager;
import androidx.lifecycle.MutableLiveData;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BitmapExtensionKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.BadgeData;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.source.entity.PackageKey;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.honeyspace.sdk.source.entity.SpannableItem;
import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.iconview.AppShortcutBadge;
import com.honeyspace.ui.common.iconview.AppShortcutBadgeCreator;
import com.honeyspace.ui.common.iconview.DeepShortcutIconSupplier;
import com.honeyspace.ui.common.iconview.IconSupplier;
import com.samsung.android.gtscell.data.FieldName;
import com.samsung.android.knox.SemPersonaManager;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CancellationException;
import java.util.concurrent.CopyOnWriteArrayList;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;
import mm.h;
import mm.n;
import nm.j;
import nm.m;
import nm.o;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class PackageEventOperator<T> implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final String DIGITAL_WELLBEING_PACKAGE_NAME = "com.samsung.android.forest";
    private static final int INVALID_USER_ID = -1;
    private static final String SAMSUNG_SEPARATION_PACKAGE = "com.samsung.android.appseparation";
    private static final String SECURE_FOLDER_PACKAGE_NAME = "com.samsung.knox.securefolder";
    private final List<String> allowPackagesToNonMainActivity;
    private final AppTimerDataSource appTimerDataSource;
    private Job appTimerJob;
    private final Map<Integer, Job> badgeCounterJob;
    private final BadgeDataSource badgeDataSource;
    private final Context context;
    private final CoroutineDispatcher defaultDispatcher;
    private final GlobalSettingsDataSource globalSettingsDataSource;
    private final HoneyDataSource honeyDataSource;
    private final HoneySpacePackageSource honeySpacePackageSource;
    private final CoroutineDispatcher mainDispatcher;
    private final List<PackageOperation> pendingPackageOperation;
    private final CoroutineScope scope;
    private final ShortcutDataSource shortcutDataSource;
    private final HoneySpaceInfo spaceInfo;
    private final HoneySystemSource systemSource;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.PackageEventOperator$handleIconCacheUpdated$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.PackageEventOperator", f = "PackageEventOperator.kt", i = {0}, l = {889}, m = "handleIconCacheUpdated", n = {"this"}, s = {"L$0"})
    public static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;
        final /* synthetic */ PackageEventOperator<T> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(PackageEventOperator<T> packageEventOperator, Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
            this.this$0 = packageEventOperator;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return this.this$0.handleIconCacheUpdated(null, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.PackageEventOperator$handlePackageAdded$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.PackageEventOperator", f = "PackageEventOperator.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1}, l = {634, 656}, m = "handlePackageAdded", n = {"this", FieldName.ITEMS, "event", "promisedItemOperator", "postPositionOperator", "extraOperation", "info", "$this$handlePackageAdded_u24lambda_u2485_u24lambda_u2484", "this", FieldName.ITEMS, "event", "promisedItemOperator", "postPositionOperator", "extraOperation"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$7", "L$8", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5"})
    public static final class C02731 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;
        /* synthetic */ Object result;
        final /* synthetic */ PackageEventOperator<T> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02731(PackageEventOperator<T> packageEventOperator, Continuation<? super C02731> continuation) {
            super(continuation);
            this.this$0 = packageEventOperator;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return this.this$0.handlePackageAdded(null, null, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.PackageEventOperator$handlePackageAvailable$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.PackageEventOperator", f = "PackageEventOperator.kt", i = {0, 0, 0, 0, 0}, l = {785}, m = "handlePackageAvailable", n = {"this", "event", "iconUpdatePostOperator", "it", "app"}, s = {"L$0", "L$1", "L$2", "L$4", "L$5"})
    public static final class C02741 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        int label;
        /* synthetic */ Object result;
        final /* synthetic */ PackageEventOperator<T> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02741(PackageEventOperator<T> packageEventOperator, Continuation<? super C02741> continuation) {
            super(continuation);
            this.this$0 = packageEventOperator;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return this.this$0.handlePackageAvailable(null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.PackageEventOperator$handlePackageAvailable$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements c {
        public static final AnonymousClass2 INSTANCE = new AnonymousClass2();

        public AnonymousClass2() {
            super(1);
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m161invoke(T t10) {
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            m161invoke(obj);
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.PackageEventOperator$handlePackageChanged$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.PackageEventOperator", f = "PackageEventOperator.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2}, l = {HttpStatusCodes.STATUS_CODE_FORBIDDEN, 407, 567}, m = "handlePackageChanged", n = {"this", FieldName.ITEMS, "event", "extraAddedOperation", "promisedItemOperator", "iconUpdatePostOperator", "extraUpdatedOperation", "extraRemovedOperation", "changedItems", "folderChildren", "existComponentList", "activeComponents", "it", "app", "allowNonMainActivity", "this", FieldName.ITEMS, "event", "extraAddedOperation", "promisedItemOperator", "iconUpdatePostOperator", "extraUpdatedOperation", "extraRemovedOperation", "changedItems", "folderChildren", "existComponentList", "activeComponents", "it", "app", "allowNonMainActivity", "this", "event", "extraAddedOperation", "folderChildren", "existComponents"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$13", "L$14", "Z$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$13", "L$14", "Z$0", "L$0", "L$1", "L$2", "L$3", "L$4"})
    public static final class C02751 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$12;
        Object L$13;
        Object L$14;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;
        final /* synthetic */ PackageEventOperator<T> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02751(PackageEventOperator<T> packageEventOperator, Continuation<? super C02751> continuation) {
            super(continuation);
            this.this$0 = packageEventOperator;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return this.this$0.handlePackageChanged(null, null, false, null, null, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.PackageEventOperator$handlePackageSuspended$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02761 extends k implements c {
        public static final C02761 INSTANCE = new C02761();

        public C02761() {
            super(1);
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m162invoke(T t10) {
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            m162invoke(obj);
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.PackageEventOperator$handlePackageUnavailable$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02771 extends k implements c {
        public static final C02771 INSTANCE = new C02771();

        public C02771() {
            super(1);
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m163invoke(T t10) {
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            m163invoke(obj);
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.PackageEventOperator$registerAppBadgeEvent$2, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.PackageEventOperator$registerAppBadgeEvent$2", f = "PackageEventOperator.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02782 extends SuspendLambda implements e {
        final /* synthetic */ List<T> $items;
        final /* synthetic */ String $potTags;
        /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ PackageEventOperator<T> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public C02782(List<? extends T> list, PackageEventOperator<T> packageEventOperator, String str, Continuation<? super C02782> continuation) {
            super(2, continuation);
            this.$items = list;
            this.this$0 = packageEventOperator;
            this.$potTags = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            C02782 c02782 = new C02782(this.$items, this.this$0, this.$potTags, continuation);
            c02782.L$0 = obj;
            return c02782;
        }

        @Override // um.e
        public final Object invoke(BadgeData badgeData, Continuation<? super n> continuation) {
            return ((C02782) create(badgeData, continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            BadgeData badgeData = (BadgeData) this.L$0;
            List listW0 = m.W0(this.$items);
            this.this$0.updateBadgeForAppItem(listW0, badgeData, this.$potTags);
            this.this$0.updateBadgeForFolder(listW0, badgeData, this.$potTags);
            this.this$0.updateBadgeForShortcut(listW0, badgeData, this.$potTags);
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.PackageEventOperator$registerAppTimerEvent$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.PackageEventOperator$registerAppTimerEvent$1", f = "PackageEventOperator.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02791 extends SuspendLambda implements e {
        final /* synthetic */ List<T> $items;
        /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ PackageEventOperator<T> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public C02791(List<? extends T> list, PackageEventOperator<T> packageEventOperator, Continuation<? super C02791> continuation) {
            super(2, continuation);
            this.$items = list;
            this.this$0 = packageEventOperator;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            C02791 c02791 = new C02791(this.$items, this.this$0, continuation);
            c02791.L$0 = obj;
            return c02791;
        }

        @Override // um.e
        public final Object invoke(PackageOperation packageOperation, Continuation<? super n> continuation) {
            return ((C02791) create(packageOperation, continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            int i6;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            PackageOperation packageOperation = (PackageOperation) this.L$0;
            if (packageOperation instanceof PackageOperation.Unavailable) {
                List<T> list = this.$items;
                ArrayList arrayList = new ArrayList();
                Iterator<T> it = list.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        break;
                    }
                    T next = it.next();
                    if (next != null && (((ModelItemSupplier) next).getItem() instanceof AppItem)) {
                        arrayList.add(next);
                    }
                }
                PackageEventOperator<T> packageEventOperator = this.this$0;
                ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
                Iterator<T> it2 = arrayList.iterator();
                while (it2.hasNext()) {
                    arrayList2.add((AppItem) packageEventOperator.toItem(it2.next()));
                }
                List<AppItem> listW0 = m.W0(arrayList2);
                ArrayList<AppItem> arrayList3 = new ArrayList();
                for (T t10 : listW0) {
                    AppItem appItem = (AppItem) t10;
                    if (appItem.getIconState().getValue() == IconState.APP_TIMER_ENABLED || appItem.getIconState().getValue() == IconState.APP_TIMER_SUSPENDED) {
                        arrayList3.add(t10);
                    }
                }
                for (AppItem appItem2 : arrayList3) {
                    if (appItem2.getComponent().isSuspended()) {
                        appItem2.getIconState().postValue(IconState.APP_SUSPENDED);
                    } else {
                        appItem2.getIconState().postValue(IconState.NONE);
                    }
                }
                String[] packageNames = ((PackageOperation.Unavailable) packageOperation).getPackageNames();
                if (packageNames != null) {
                    PackageEventOperator<T> packageEventOperator2 = this.this$0;
                    for (String str : packageNames) {
                        ((PackageEventOperator) packageEventOperator2).appTimerDataSource.updateApps(((PackageEventOperator) packageEventOperator2).context, listW0, str);
                    }
                }
            }
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.PackageEventOperator$runPendingPackageOperation$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.PackageEventOperator$runPendingPackageOperation$1", f = "PackageEventOperator.kt", i = {}, l = {909}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02801 extends SuspendLambda implements e {
        final /* synthetic */ bn.f $eventOperation;
        final /* synthetic */ String $logTag;
        final /* synthetic */ List<PackageOperation> $pendingList;
        Object L$0;
        Object L$1;
        int label;
        final /* synthetic */ PackageEventOperator<T> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public C02801(PackageEventOperator<T> packageEventOperator, String str, List<? extends PackageOperation> list, bn.f fVar, Continuation<? super C02801> continuation) {
            super(2, continuation);
            this.this$0 = packageEventOperator;
            this.$logTag = str;
            this.$pendingList = list;
            this.$eventOperation = fVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C02801(this.this$0, this.$logTag, this.$pendingList, this.$eventOperation, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            bn.f fVar;
            Iterator<T> it;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                LogTagBuildersKt.info(this.this$0, this.$logTag + " runPendingPackageOperation " + this.$pendingList.size());
                List<PackageOperation> list = this.$pendingList;
                fVar = this.$eventOperation;
                it = list.iterator();
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                it = (Iterator) this.L$1;
                fVar = (bn.f) this.L$0;
                uh.a.l0(obj);
            }
            while (it.hasNext()) {
                PackageOperation packageOperation = (PackageOperation) it.next();
                this.L$0 = fVar;
                this.L$1 = it;
                this.label = 1;
                if (((e) fVar).invoke(packageOperation, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            LogTagBuildersKt.info(this.this$0, this.$logTag + " runPendingPackageOperation end");
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02801) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.PackageEventOperator$updateIconAndLabel$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.PackageEventOperator", f = "PackageEventOperator.kt", i = {0, 0}, l = {954}, m = "updateIconAndLabel", n = {"this", "appItem"}, s = {"L$0", "L$1"})
    public static final class C02811 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;
        final /* synthetic */ PackageEventOperator<T> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02811(PackageEventOperator<T> packageEventOperator, Continuation<? super C02811> continuation) {
            super(continuation);
            this.this$0 = packageEventOperator;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return this.this$0.updateIconAndLabel(null, this);
        }
    }

    @Inject
    public PackageEventOperator(@ApplicationContext Context context, HoneySystemSource honeySystemSource, HoneySpacePackageSource honeySpacePackageSource, BadgeDataSource badgeDataSource, AppTimerDataSource appTimerDataSource, CoroutineDispatcher coroutineDispatcher, CoroutineScope coroutineScope, ShortcutDataSource shortcutDataSource, CoroutineDispatcher coroutineDispatcher2, GlobalSettingsDataSource globalSettingsDataSource, HoneyDataSource honeyDataSource, HoneySpaceInfo honeySpaceInfo) {
        gi.k.m(context, "context");
        gi.k.m(honeySystemSource, "systemSource");
        gi.k.m(honeySpacePackageSource, "honeySpacePackageSource");
        gi.k.m(badgeDataSource, "badgeDataSource");
        gi.k.m(appTimerDataSource, "appTimerDataSource");
        gi.k.m(coroutineDispatcher, "mainDispatcher");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        gi.k.m(coroutineDispatcher2, "defaultDispatcher");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(honeySpaceInfo, "spaceInfo");
        this.context = context;
        this.systemSource = honeySystemSource;
        this.honeySpacePackageSource = honeySpacePackageSource;
        this.badgeDataSource = badgeDataSource;
        this.appTimerDataSource = appTimerDataSource;
        this.mainDispatcher = coroutineDispatcher;
        this.scope = coroutineScope;
        this.shortcutDataSource = shortcutDataSource;
        this.defaultDispatcher = coroutineDispatcher2;
        this.globalSettingsDataSource = globalSettingsDataSource;
        this.honeyDataSource = honeyDataSource;
        this.spaceInfo = honeySpaceInfo;
        this.tag = "PackageEventOperator";
        this.pendingPackageOperation = new ArrayList();
        this.badgeCounterJob = new LinkedHashMap();
        String[] stringArray = context.getResources().getStringArray(R.array.allow_pkg_to_non_main_activity);
        gi.k.l(stringArray, "context.resources.getStr…pkg_to_non_main_activity)");
        this.allowPackagesToNonMainActivity = j.m1(stringArray);
    }

    private final void deletePromiseApp(List<? extends T> list, PackageOperation.Added added, e eVar) {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        Iterator<T> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            T next = it.next();
            if (next != null && (((ModelItemSupplier) next).getItem() instanceof AppItem)) {
                arrayList2.add(next);
            }
        }
        ArrayList arrayList3 = new ArrayList(cn.n.u0(arrayList2, 10));
        Iterator<T> it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            arrayList3.add((AppItem) toItem(it2.next()));
        }
        arrayList.addAll(arrayList3);
        ArrayList arrayList4 = new ArrayList();
        for (T t10 : arrayList) {
            if (gi.k.d(((AppItem) t10).getComponent().getPackageName(), added.getPackageName())) {
                arrayList4.add(t10);
            }
        }
        ArrayList<AppItem> arrayList5 = new ArrayList();
        for (T t11 : arrayList4) {
            if (((AppItem) t11).getIconState().getValue() == IconState.AUTOINSTALL) {
                arrayList5.add(t11);
            }
        }
        for (AppItem appItem : arrayList5) {
            LogTagBuildersKt.info(this, "delete promise item " + appItem);
            eVar.invoke(appItem, Boolean.TRUE);
        }
    }

    private final int getFolderAppItemChildCount(String str, AppItem appItem, BadgeData badgeData) {
        if (!gi.k.d(appItem.getComponent().getPackageName(), badgeData.getPackageKey().getPackageName()) || !gi.k.d(appItem.getComponent().getUser(), badgeData.getPackageKey().getUser())) {
            return this.badgeDataSource.get(new PackageKey(appItem.getComponent().getPackageName(), appItem.getComponent().getUser()));
        }
        LogTagBuildersKt.info(this, "[" + str + "] badge count is updated. " + appItem.getComponent() + "|" + appItem.getId() + " : " + badgeData.getCount());
        appItem.getBadgeCount().postValue(Integer.valueOf(badgeData.getCount()));
        return badgeData.getCount();
    }

    private final int getFolderShortcutItemChildCount(String str, ShortcutItem shortcutItem, ComponentName componentName, BadgeData badgeData) {
        if (!gi.k.d(componentName.getPackageName(), badgeData.getPackageKey().getPackageName()) || !gi.k.d(shortcutItem.getExtraUser(), badgeData.getPackageKey().getUser())) {
            BadgeDataSource badgeDataSource = this.badgeDataSource;
            String packageName = componentName.getPackageName();
            gi.k.l(packageName, "componentName.packageName");
            return badgeDataSource.get(new PackageKey(packageName, shortcutItem.getExtraUser()));
        }
        LogTagBuildersKt.info(this, "[" + str + "] badge count is updated. " + componentName + "|" + shortcutItem.getId() + " : " + badgeData.getCount());
        shortcutItem.getBadgeCount().postValue(Integer.valueOf(badgeData.getCount()));
        return badgeData.getCount();
    }

    private final List<ComponentKey> getMatchedFolderChildren(List<? extends T> list, String str, UserHandle userHandle) {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        Iterator<T> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            T next = it.next();
            if (next != null && (((ModelItemSupplier) next).getItem() instanceof FolderItem)) {
                arrayList2.add(next);
            }
        }
        Iterator<T> it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            List<ItemData> honeyData = this.honeyDataSource.getHoneyData(ContainerType.FOLDER, ((FolderItem) toItem(it2.next())).getId());
            ArrayList<ItemData> arrayList3 = new ArrayList();
            for (T t10 : honeyData) {
                if (((ItemData) t10).getType() == ItemType.APP) {
                    arrayList3.add(t10);
                }
            }
            for (ItemData itemData : arrayList3) {
                String component = itemData.getComponent();
                if (component != null) {
                    ComponentKey componentKey = new ComponentKey(component, itemData.getProfileId());
                    if (componentKey.equalsTo(str, userHandle)) {
                        arrayList.add(componentKey);
                    }
                }
            }
        }
        return arrayList;
    }

    private final List<PackageOperation> getPendingPackageOperations() {
        List<PackageOperation> listW0 = o.f18313e;
        synchronized (this.pendingPackageOperation) {
            if (!this.pendingPackageOperation.isEmpty()) {
                listW0 = m.W0(this.pendingPackageOperation);
                this.pendingPackageOperation.clear();
            }
        }
        return listW0;
    }

    public static /* synthetic */ Object handlePackageAvailable$default(PackageEventOperator packageEventOperator, List list, PackageOperation.Available available, c cVar, Continuation continuation, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            cVar = AnonymousClass2.INSTANCE;
        }
        return packageEventOperator.handlePackageAvailable(list, available, cVar, continuation);
    }

    public static /* synthetic */ void handlePackageSuspended$default(PackageEventOperator packageEventOperator, List list, PackageOperation.Suspended suspended, c cVar, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            cVar = C02761.INSTANCE;
        }
        packageEventOperator.handlePackageSuspended(list, suspended, cVar);
    }

    public static /* synthetic */ void handlePackageUnavailable$default(PackageEventOperator packageEventOperator, List list, PackageOperation.Unavailable unavailable, c cVar, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            cVar = C02771.INSTANCE;
        }
        packageEventOperator.handlePackageUnavailable(list, unavailable, cVar);
    }

    public static /* synthetic */ void handleShortcutChanged$default(PackageEventOperator packageEventOperator, List list, PackageOperation.ShortcutChanged shortcutChanged, c cVar, c cVar2, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            cVar = null;
        }
        packageEventOperator.handleShortcutChanged(list, shortcutChanged, cVar, cVar2);
    }

    private final boolean hasInvalidItem(List<ComponentKey> list, String str) {
        for (ComponentKey componentKey : list) {
            if (gi.k.d(componentKey.getComponentName().getPackageName(), str) && !this.systemSource.getPackageSource().isComponentExist(componentKey) && !BnrUtils.INSTANCE.needKeepDummyItem(this.context, componentKey.getComponentName())) {
                return true;
            }
        }
        return false;
    }

    private final boolean isRestrictedToUpdatePackage(String str, UserHandle userHandle) {
        boolean z2 = SemPersonaManager.isKnoxId(UserHandle.semGetMyUserId()) && !gi.k.d(Process.myUserHandle(), userHandle);
        GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        Integer num = (Integer) globalSettingsDataSource.get(globalSettingKeys.getULTRA_POWER_SAVING_MODE()).getValue();
        boolean z3 = num != null && num.intValue() == 1;
        Integer num2 = (Integer) this.globalSettingsDataSource.get(globalSettingKeys.getEMERGENCY_MODE()).getValue();
        boolean z9 = num2 != null && num2.intValue() == 1;
        Integer num3 = (Integer) this.globalSettingsDataSource.get(globalSettingKeys.getMINIMAL_BATTERY_USE()).getValue();
        boolean z10 = num3 != null && num3.intValue() == 1;
        if (!z2 && !z3 && !z9 && !z10) {
            return false;
        }
        StringBuilder sb2 = new StringBuilder("isRestrictedToUpdatePackage:");
        sb2.append(str);
        sb2.append(", userHandle:");
        sb2.append(userHandle);
        sb2.append(", isValidStateInKnoxMode : ");
        i4.e.v(sb2, z2, ", isUpsModeEnabled = ", z3, ", isEmergencyEnabled = ");
        sb2.append(z9);
        sb2.append(", isMinimalBatteryEnabled = ");
        sb2.append(z10);
        LogTagBuildersKt.info(this, sb2.toString());
        return true;
    }

    private final boolean isSameLabel(LauncherActivityInfo launcherActivityInfo, AppItem appItem) {
        return launcherActivityInfo.getLabel() != null && gi.k.d(launcherActivityInfo.getLabel(), appItem.getLabel().getValue());
    }

    private final <R> boolean isType(T t10) {
        if (t10 == null) {
            return false;
        }
        ((ModelItemSupplier) t10).getItem();
        gi.k.Y();
        throw null;
    }

    public static /* synthetic */ void registerAppBadgeEvent$default(PackageEventOperator packageEventOperator, List list, CoroutineScope coroutineScope, String str, int i6, int i10, Object obj) {
        if ((i10 & 8) != 0) {
            i6 = 0;
        }
        packageEventOperator.registerAppBadgeEvent(list, coroutineScope, str, i6);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean replaceComponent(List<? extends LauncherActivityInfo> list, List<ComponentKey> list2, AppItem appItem) {
        boolean z2 = list.size() == 1 && list2.size() == 1;
        for (LauncherActivityInfo launcherActivityInfo : list) {
            if (z2 || isSameLabel(launcherActivityInfo, appItem)) {
                LogTagBuildersKt.infoToFile$default(this, this.context, this.scope, "replace component : " + appItem.getComponent().toStringWithoutUserInfo() + "-> " + launcherActivityInfo.getComponentName().flattenToShortString(), null, 8, null);
                ComponentName componentName = launcherActivityInfo.getComponentName();
                gi.k.l(componentName, "it.componentName");
                appItem.setComponent(new ComponentKey(componentName, appItem.getComponent().getUser(), appItem.getComponent().getFirstInstallTime(), appItem.getComponent().isSuspended()));
                return true;
            }
        }
        return false;
    }

    private final boolean replaceHiddenItem(ComponentKey componentKey) {
        ItemData itemData;
        T next;
        Iterator<T> it = this.honeySpacePackageSource.getHiddenItems().iterator();
        do {
            itemData = null;
            if (!it.hasNext()) {
                next = (T) null;
                break;
            }
            next = it.next();
        } while (!((ComponentKey) next).equalsTo(componentKey.getPackageName(), componentKey.getUser()));
        ComponentKey componentKey2 = next;
        if (componentKey2 == null) {
            return false;
        }
        for (T t10 : this.honeyDataSource.getHiddenAppList()) {
            if (gi.k.d(componentKey2.getComponentName().flattenToShortString(), ((ItemData) t10).getComponent())) {
                itemData = t10;
                break;
            }
        }
        ItemData itemData2 = itemData;
        if (itemData2 == null) {
            return false;
        }
        LogTagBuildersKt.infoToFile$default(this, this.context, this.scope, "replace hidden item : " + itemData2.getComponent() + " -> " + componentKey, null, 8, null);
        itemData2.setComponent(componentKey.getComponentName().flattenToShortString());
        this.honeyDataSource.updateItem(itemData2);
        this.honeySpacePackageSource.reloadHiddenItems();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final <R> R toItem(T t10) {
        gi.k.k(t10, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.ModelItemSupplier");
        return (R) ((ModelItemSupplier) t10).getItem();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateBadgeForAppItem(List<? extends T> list, BadgeData badgeData, String str) {
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            T next = it.next();
            if (next != null && (((ModelItemSupplier) next).getItem() instanceof AppItem)) {
                arrayList.add(next);
            }
        }
        ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator<T> it2 = arrayList.iterator();
        while (it2.hasNext()) {
            arrayList2.add((AppItem) toItem(it2.next()));
        }
        ArrayList<AppItem> arrayList3 = new ArrayList();
        for (T t10 : arrayList2) {
            AppItem appItem = (AppItem) t10;
            if (gi.k.d(appItem.getComponent().getPackageName(), badgeData.getPackageKey().getPackageName()) && gi.k.d(appItem.getComponent().getUser(), badgeData.getPackageKey().getUser())) {
                arrayList3.add(t10);
            }
        }
        for (AppItem appItem2 : arrayList3) {
            LogTagBuildersKt.info(this, "[" + str + "] badge count is updated. " + appItem2.getComponent() + "|" + appItem2.getId() + " : " + badgeData.getCount());
            appItem2.getBadgeCount().postValue(Integer.valueOf(badgeData.getCount()));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public final void updateBadgeForFolder(List<? extends T> list, BadgeData badgeData, String str) {
        Object objN;
        ComponentName extraComponentName;
        CopyOnWriteArrayList<FolderItem> copyOnWriteArrayList = new CopyOnWriteArrayList();
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            T next = it.next();
            if (next != null && (((ModelItemSupplier) next).getItem() instanceof FolderItem)) {
                arrayList.add(next);
            }
        }
        ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            arrayList2.add((FolderItem) toItem(it2.next()));
        }
        Iterator it3 = arrayList2.iterator();
        while (it3.hasNext()) {
            copyOnWriteArrayList.add((FolderItem) it3.next());
        }
        for (FolderItem folderItem : copyOnWriteArrayList) {
            try {
                LinkedHashSet linkedHashSet = new LinkedHashSet();
                int folderAppItemChildCount = 0;
                for (IconItem iconItem : new CopyOnWriteArrayList(folderItem.getChildren().keySet())) {
                    if (iconItem instanceof AppItem) {
                        if (!linkedHashSet.contains(((AppItem) iconItem).getComponent())) {
                            IconState value = iconItem.getIconState().getValue();
                            if (!(value != null && value.isGrayOrDimState())) {
                                folderAppItemChildCount += getFolderAppItemChildCount(str, (AppItem) iconItem, badgeData);
                                linkedHashSet.add(((AppItem) iconItem).getComponent());
                            }
                        }
                    } else if ((iconItem instanceof ShortcutItem) && ((ShortcutItem) iconItem).isAllowedNotiBadge() && (extraComponentName = ((ShortcutItem) iconItem).getExtraComponentName()) != null) {
                        ComponentKey componentKey = new ComponentKey(extraComponentName, ((ShortcutItem) iconItem).getExtraUser());
                        if (!linkedHashSet.contains(componentKey)) {
                            IconState value2 = iconItem.getIconState().getValue();
                            if (!(value2 != null && value2.isGrayOrDimState())) {
                                folderAppItemChildCount += getFolderShortcutItemChildCount(str, (ShortcutItem) iconItem, extraComponentName, badgeData);
                                linkedHashSet.add(componentKey);
                            }
                        }
                    }
                }
                folderItem.getBadgeCount().postValue(Integer.valueOf(folderAppItemChildCount));
                objN = n.f17980a;
            } catch (Throwable th2) {
                objN = uh.a.n(th2);
            }
            Throwable thA = h.a(objN);
            if (thA != null) {
                LogTagBuildersKt.warn(this, "Error occurred while update badge " + folderItem + " - " + thA);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:31:0x0097  */
    public final void updateBadgeForShortcut(List<? extends T> list, BadgeData badgeData, String str) {
        boolean z2;
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            T next = it.next();
            if (next != null && (((ModelItemSupplier) next).getItem() instanceof ShortcutItem)) {
                arrayList.add(next);
            }
        }
        ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator<T> it2 = arrayList.iterator();
        while (it2.hasNext()) {
            arrayList2.add((ShortcutItem) toItem(it2.next()));
        }
        ArrayList<ShortcutItem> arrayList3 = new ArrayList();
        for (T t10 : arrayList2) {
            ShortcutItem shortcutItem = (ShortcutItem) t10;
            if (shortcutItem.isAllowedNotiBadge()) {
                ComponentName extraComponentName = shortcutItem.getExtraComponentName();
                if (gi.k.d(extraComponentName != null ? extraComponentName.getPackageName() : null, badgeData.getPackageKey().getPackageName()) && gi.k.d(shortcutItem.getExtraUser(), badgeData.getPackageKey().getUser())) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            } else {
                z2 = false;
            }
            if (z2) {
                arrayList3.add(t10);
            }
        }
        for (ShortcutItem shortcutItem2 : arrayList3) {
            LogTagBuildersKt.info(this, "[" + str + "] badge count is updated. " + shortcutItem2.getIntent().getComponent() + "|" + shortcutItem2.getShortcutId() + " : " + badgeData.getCount());
            shortcutItem2.getBadgeCount().postValue(Integer.valueOf(badgeData.getCount()));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateComponentKeyIfNeeded(AppItem appItem, LauncherActivityInfo launcherActivityInfo) {
        String className = appItem.getComponent().getComponentName().getClassName();
        gi.k.l(className, "appItem.component.componentName.className");
        if (className.length() == 0) {
            ComponentName componentName = launcherActivityInfo.getComponentName();
            gi.k.l(componentName, "info.componentName");
            UserHandle user = launcherActivityInfo.getUser();
            gi.k.l(user, "info.user");
            appItem.setComponent(new ComponentKey(componentName, user));
        }
    }

    public final void checkValidationForSecureFolder(List<? extends T> list, c cVar) {
        T next;
        gi.k.m(list, FieldName.ITEMS);
        gi.k.m(cVar, "onRemoved");
        if (BnrUtils.INSTANCE.isFirstRestore(this.context)) {
            return;
        }
        Iterator<T> it = this.systemSource.getPackageSource().getActivityList().iterator();
        do {
            if (!it.hasNext()) {
                next = (T) null;
                break;
            }
            next = it.next();
        } while (!gi.k.d(((ComponentKey) next).getComponentName().getPackageName(), SECURE_FOLDER_PACKAGE_NAME));
        if (next != null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        Iterator<T> it2 = list.iterator();
        while (it2.hasNext()) {
            T next2 = it2.next();
            if (next2 != null && (((ModelItemSupplier) next2).getItem() instanceof ShortcutItem)) {
                arrayList2.add(next2);
            }
        }
        for (T t10 : arrayList2) {
            ShortcutItem shortcutItem = (ShortcutItem) toItem(t10);
            int identifier = UserHandleWrapper.INSTANCE.getIdentifier(shortcutItem.getUser());
            if (gi.k.d(shortcutItem.getIntent().getPackage(), SECURE_FOLDER_PACKAGE_NAME) || SemPersonaManager.isSecureFolderId(identifier)) {
                arrayList.add(t10);
            }
        }
        if (!arrayList.isEmpty()) {
            cVar.invoke(arrayList);
        }
    }

    public final void clearJobs() {
        Job job = this.appTimerJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        Iterator<Map.Entry<Integer, Job>> it = this.badgeCounterJob.entrySet().iterator();
        while (it.hasNext()) {
            Job.DefaultImpls.cancel$default(it.next().getValue(), (CancellationException) null, 1, (Object) null);
        }
        this.appTimerJob = null;
        this.badgeCounterJob.clear();
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object handleIconCacheUpdated(List<? extends T> list, Continuation<? super n> continuation) {
        AnonymousClass1 anonymousClass1;
        PackageEventOperator packageEventOperator;
        Iterator<T> it;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            int i6 = anonymousClass1.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i6 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(this, continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(this, continuation);
        }
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = anonymousClass1.label;
        if (i10 == 0) {
            uh.a.l0(obj);
            ArrayList arrayList = new ArrayList();
            Iterator<T> it2 = list.iterator();
            while (true) {
                boolean z2 = false;
                if (!it2.hasNext()) {
                    break;
                }
                T next = it2.next();
                if (next != null && (((ModelItemSupplier) next).getItem() instanceof IconItem)) {
                    z2 = true;
                }
                if (z2) {
                    arrayList.add(next);
                }
            }
            for (T t10 : arrayList) {
                x0.h value = ((IconItem) toItem(t10)).getSupplier().getValue();
                if (value != null && (value instanceof IconSupplier)) {
                    ((IconSupplier) value).updateIcon((IconItem) toItem(t10));
                }
            }
            ArrayList arrayList2 = new ArrayList();
            Iterator<T> it3 = list.iterator();
            while (it3.hasNext()) {
                T next2 = it3.next();
                if (next2 != null && (((ModelItemSupplier) next2).getItem() instanceof AppItem)) {
                    arrayList2.add(next2);
                }
            }
            packageEventOperator = this;
            it = arrayList2.iterator();
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = (Iterator) anonymousClass1.L$1;
            PackageEventOperator packageEventOperator2 = (PackageEventOperator) anonymousClass1.L$0;
            uh.a.l0(obj);
            packageEventOperator = packageEventOperator2;
        }
        while (it.hasNext()) {
            AppItem appItem = (AppItem) packageEventOperator.toItem(it.next());
            anonymousClass1.L$0 = packageEventOperator;
            anonymousClass1.L$1 = it;
            anonymousClass1.label = 1;
            if (packageEventOperator.updateIconAndLabel(appItem, anonymousClass1) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0289  */
    /* JADX WARN: Code duplicated, block: B:106:0x02a8 A[LOOP:12: B:104:0x02a2->B:106:0x02a8, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:110:0x02ea A[LOOP:13: B:108:0x02e4->B:110:0x02ea, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:114:0x032f A[LOOP:9: B:83:0x0223->B:114:0x032f, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:118:0x0341  */
    /* JADX WARN: Code duplicated, block: B:120:0x035a  */
    /* JADX WARN: Code duplicated, block: B:123:0x036e  */
    /* JADX WARN: Code duplicated, block: B:130:0x037b  */
    /* JADX WARN: Code duplicated, block: B:131:0x039a  */
    /* JADX WARN: Code duplicated, block: B:133:0x03b7 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:134:0x03b8  */
    /* JADX WARN: Code duplicated, block: B:144:0x00e0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:147:0x012c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:149:0x0110 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:155:0x019c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:157:0x01b6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:159:0x01a8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:162:0x01e5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:164:0x01c6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:166:0x0211 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:169:0x01f2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:172:0x032e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:175:0x0256 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:177:0x023a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:181:0x028c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:184:0x0376 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:19:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:22:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:24:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:27:0x00da  */
    /* JADX WARN: Code duplicated, block: B:29:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:34:0x00f6 A[LOOP:1: B:32:0x00f0->B:34:0x00f6, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:38:0x0116  */
    /* JADX WARN: Code duplicated, block: B:40:0x011c  */
    /* JADX WARN: Code duplicated, block: B:43:0x0129  */
    /* JADX WARN: Code duplicated, block: B:49:0x0143 A[LOOP:3: B:47:0x013d->B:49:0x0143, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:53:0x0164 A[LOOP:4: B:51:0x015e->B:53:0x0164, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:57:0x0181  */
    /* JADX WARN: Code duplicated, block: B:59:0x0194  */
    /* JADX WARN: Code duplicated, block: B:60:0x0196  */
    /* JADX WARN: Code duplicated, block: B:62:0x0199  */
    /* JADX WARN: Code duplicated, block: B:67:0x01ae  */
    /* JADX WARN: Code duplicated, block: B:73:0x01cc  */
    /* JADX WARN: Code duplicated, block: B:79:0x01f8  */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Code duplicated, block: B:85:0x0229  */
    /* JADX WARN: Code duplicated, block: B:88:0x0240  */
    /* JADX WARN: Code duplicated, block: B:90:0x0246  */
    /* JADX WARN: Code duplicated, block: B:93:0x0253  */
    /* JADX WARN: Code duplicated, block: B:99:0x0269  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r13v0, types: [com.honeyspace.common.log.LogTag, com.honeyspace.ui.common.model.PackageEventOperator, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r13v10 */
    /* JADX WARN: Type inference failed for: r13v2 */
    /* JADX WARN: Type inference failed for: r13v3 */
    /* JADX WARN: Type inference failed for: r13v6 */
    /* JADX WARN: Type inference failed for: r13v9 */
    /* JADX WARN: Type inference failed for: r21v0, types: [com.honeyspace.ui.common.model.PackageEventOperator] */
    /* JADX WARN: Type inference failed for: r2v11 */
    /* JADX WARN: Type inference failed for: r2v13 */
    /* JADX WARN: Type inference failed for: r2v22 */
    /* JADX WARN: Type inference failed for: r2v23 */
    /* JADX WARN: Type inference failed for: r2v8 */
    /* JADX WARN: Type inference failed for: r2v9, types: [com.honeyspace.ui.common.model.PackageEventOperator] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:130:0x037b -> B:136:0x03c4). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:134:0x03b8 -> B:135:0x03bc). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:166:0x0211
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object handlePackageAdded(java.util.List<? extends T> r29, com.honeyspace.sdk.source.entity.PackageOperation.Added r30, um.e r31, um.c r32, um.e r33, kotlin.coroutines.Continuation<? super mm.n> r34) {
        /*
            Method dump skipped, instruction units count: 991
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.common.model.PackageEventOperator.handlePackageAdded(java.util.List, com.honeyspace.sdk.source.entity.PackageOperation$Added, um.e, um.c, um.e, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:53:0x011e  */
    /* JADX WARN: Code duplicated, block: B:55:0x012e  */
    /* JADX WARN: Code duplicated, block: B:58:0x013e  */
    /* JADX WARN: Code duplicated, block: B:73:0x0141 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:76:0x0118 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v10 */
    /* JADX WARN: Type inference failed for: r10v11 */
    /* JADX WARN: Type inference failed for: r10v12 */
    /* JADX WARN: Type inference failed for: r10v3 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:64:0x0176 -> B:70:0x01ac). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:68:0x0195 -> B:69:0x0199). Please report as a decompilation issue!!! */
    public final Object handlePackageAvailable(List<? extends T> list, PackageOperation.Available available, c cVar, Continuation<? super n> continuation) {
        C02741 c02741;
        Iterator it;
        PackageOperation.Available available2;
        ?? r10;
        Object next;
        String[] packageNames;
        boolean z2;
        PackageEventOperator packageEventOperator;
        AppItem appItem;
        PackageOperation.Available available3;
        Object obj;
        ?? r11;
        if (continuation instanceof C02741) {
            c02741 = (C02741) continuation;
            int i6 = c02741.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c02741.label = i6 - Integer.MIN_VALUE;
            } else {
                c02741 = new C02741(this, continuation);
            }
        } else {
            c02741 = new C02741(this, continuation);
        }
        Object obj2 = c02741.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c02741.label;
        n nVar = n.f17980a;
        if (i10 == 0) {
            uh.a.l0(obj2);
            if (gi.k.d(available.getReason(), "PROFILE_UNLOCKED")) {
                ArrayList arrayList = new ArrayList();
                Iterator<T> it2 = list.iterator();
                while (it2.hasNext()) {
                    T next2 = it2.next();
                    if (next2 != null && (((ModelItemSupplier) next2).getItem() instanceof ShortcutItem)) {
                        arrayList.add(next2);
                    }
                }
                for (Object obj3 : arrayList) {
                    ShortcutItem shortcutItem = (ShortcutItem) toItem(obj3);
                    if (gi.k.d(available.getUser(), shortcutItem.getUser()) && shortcutItem.getIconState().getValue() == IconState.USER_LOCKED) {
                        if (shortcutItem.getSupplier().getValue() instanceof IconSupplier) {
                            x0.h value = shortcutItem.getSupplier().getValue();
                            gi.k.k(value, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconSupplier");
                            IconSupplier iconSupplier = (IconSupplier) value;
                            iconSupplier.updateIcon();
                            shortcutItem.getIcon().setValue(iconSupplier.get());
                        }
                        shortcutItem.getIconState().setValue(IconState.NONE);
                        cVar.invoke(obj3);
                    }
                }
                return nVar;
            }
            ArrayList arrayList2 = new ArrayList();
            Iterator<T> it3 = list.iterator();
            while (it3.hasNext()) {
                T next3 = it3.next();
                if (next3 != null && (((ModelItemSupplier) next3).getItem() instanceof AppItem)) {
                    arrayList2.add(next3);
                }
            }
            it = arrayList2.iterator();
            available2 = available;
            this = this;
            while (it.hasNext()) {
                next = it.next();
                AppItem appItem2 = (AppItem) r10.toItem(next);
                packageNames = available2.getPackageNames();
                if (packageNames == null && j.b1(appItem2.getComponent().getPackageName(), packageNames)) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                if (!z2 && gi.k.d(available2.getUser(), appItem2.getComponent().getUser())) {
                    LogTagBuildersKt.info(r10, "handlePackageAvailable - " + appItem2.getComponent().getPackageName());
                    if (appItem2.getComponent().isSuspended()) {
                        appItem2.getIconState().setValue(IconState.APP_SUSPENDED);
                        r11 = r10;
                    } else {
                        c02741.L$0 = r10;
                        c02741.L$1 = available2;
                        c02741.L$2 = cVar;
                        c02741.L$3 = it;
                        c02741.L$4 = next;
                        c02741.L$5 = appItem2;
                        c02741.label = 1;
                        if (r10.updateIconAndLabel(appItem2, c02741) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        packageEventOperator = r10;
                        appItem = appItem2;
                        available3 = available2;
                        obj = next;
                    }
                    cVar.invoke(next);
                    r10 = r11;
                    while (it.hasNext()) {
                        next = it.next();
                        AppItem appItem3 = (AppItem) r10.toItem(next);
                        packageNames = available2.getPackageNames();
                        if (packageNames == null) {
                            z2 = false;
                        } else {
                            z2 = false;
                        }
                        if (!z2) {
                        }
                    }
                }
            }
            return nVar;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        appItem = (AppItem) c02741.L$5;
        obj = c02741.L$4;
        it = (Iterator) c02741.L$3;
        cVar = (c) c02741.L$2;
        available3 = (PackageOperation.Available) c02741.L$1;
        PackageEventOperator packageEventOperator2 = (PackageEventOperator) c02741.L$0;
        uh.a.l0(obj2);
        packageEventOperator = packageEventOperator2;
        appItem.getIconState().setValue(IconState.NONE);
        packageEventOperator.appTimerDataSource.updateIconStateIfNeeded(packageEventOperator.context, appItem);
        next = obj;
        available2 = available3;
        r11 = (PackageEventOperator<T>) packageEventOperator;
        cVar.invoke(next);
        r10 = r11;
        while (it.hasNext()) {
            next = it.next();
            AppItem appItem4 = (AppItem) r10.toItem(next);
            packageNames = available2.getPackageNames();
            if (packageNames == null) {
                z2 = false;
            } else {
                z2 = false;
            }
            if (!z2) {
            }
        }
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:128:0x047d A[PHI: r24
      0x047d: PHI (r24v4 java.util.Iterator) = (r24v3 java.util.Iterator), (r24v7 java.util.Iterator) binds: [B:127:0x047b, B:123:0x0462] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:129:0x047f A[PHI: r24
      0x047f: PHI (r24v6 java.util.Iterator) = (r24v3 java.util.Iterator), (r24v7 java.util.Iterator) binds: [B:127:0x047b, B:123:0x0462] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:131:0x0482  */
    /* JADX WARN: Code duplicated, block: B:133:0x0488  */
    /* JADX WARN: Code duplicated, block: B:135:0x049c  */
    /* JADX WARN: Code duplicated, block: B:136:0x04b2  */
    /* JADX WARN: Code duplicated, block: B:138:0x04be  */
    /* JADX WARN: Code duplicated, block: B:143:0x04e6  */
    /* JADX WARN: Code duplicated, block: B:144:0x04ea  */
    /* JADX WARN: Code duplicated, block: B:146:0x04f6  */
    /* JADX WARN: Code duplicated, block: B:345:0x0302 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:347:0x0262 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:349:0x02f8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:364:0x0509 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:50:0x0206  */
    /* JADX WARN: Code duplicated, block: B:52:0x0226 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:53:0x0228  */
    /* JADX WARN: Code duplicated, block: B:55:0x0242  */
    /* JADX WARN: Code duplicated, block: B:58:0x0256  */
    /* JADX WARN: Code duplicated, block: B:63:0x0295 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:64:0x0296  */
    /* JADX WARN: Code duplicated, block: B:67:0x02c2  */
    /* JADX WARN: Code duplicated, block: B:69:0x02dd  */
    /* JADX WARN: Code duplicated, block: B:71:0x02f5  */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [com.honeyspace.ui.common.model.PackageEventOperator] */
    /* JADX WARN: Type inference failed for: r0v1 */
    /* JADX WARN: Type inference failed for: r0v10 */
    /* JADX WARN: Type inference failed for: r0v33 */
    /* JADX WARN: Type inference failed for: r0v34 */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6, types: [com.honeyspace.common.log.LogTag, com.honeyspace.ui.common.model.PackageEventOperator, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r10v22, types: [androidx.lifecycle.MutableLiveData] */
    /* JADX WARN: Type inference failed for: r12v29, types: [com.honeyspace.common.log.LogTag, com.honeyspace.ui.common.model.PackageEventOperator, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r12v38 */
    /* JADX WARN: Type inference failed for: r12v4 */
    /* JADX WARN: Type inference failed for: r23v11 */
    /* JADX WARN: Type inference failed for: r23v2 */
    /* JADX WARN: Type inference failed for: r23v6 */
    /* JADX WARN: Type inference failed for: r23v7 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:64:0x0296 -> B:65:0x02ac). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object handlePackageChanged(java.util.List<? extends T> r24, com.honeyspace.sdk.source.entity.PackageOperation.Changed r25, boolean r26, um.e r27, um.c r28, um.c r29, um.c r30, um.c r31, kotlin.coroutines.Continuation<? super mm.n> r32) {
        /*
            Method dump skipped, instruction units count: 2358
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.common.model.PackageEventOperator.handlePackageChanged(java.util.List, com.honeyspace.sdk.source.entity.PackageOperation$Changed, boolean, um.e, um.c, um.c, um.c, um.c, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public final void handlePackageRemoved(List<? extends T> list, PackageOperation.Removed removed, c cVar) {
        gi.k.m(list, FieldName.ITEMS);
        gi.k.m(removed, "event");
        gi.k.m(cVar, "extraOperation");
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        Iterator<T> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            T next = it.next();
            if (next != null && (((ModelItemSupplier) next).getItem() instanceof AppItem)) {
                arrayList2.add(next);
            }
        }
        for (T t10 : arrayList2) {
            if (((AppItem) toItem(t10)).getComponent().equalsTo(removed.getPackageName(), removed.getUser())) {
                arrayList.add(t10);
            }
        }
        ArrayList arrayList3 = new ArrayList();
        Iterator<T> it2 = list.iterator();
        while (it2.hasNext()) {
            T next2 = it2.next();
            if (next2 != null && (((ModelItemSupplier) next2).getItem() instanceof ShortcutItem)) {
                arrayList3.add(next2);
            }
        }
        for (T t11 : arrayList3) {
            if (((ShortcutItem) toItem(t11)).equalsTo(removed.getPackageName(), removed.getUser())) {
                arrayList.add(t11);
            }
        }
        ArrayList arrayList4 = new ArrayList();
        Iterator<T> it3 = list.iterator();
        while (it3.hasNext()) {
            T next3 = it3.next();
            if (next3 != null && (((ModelItemSupplier) next3).getItem() instanceof PairAppsItem)) {
                arrayList4.add(next3);
            }
        }
        for (T t12 : arrayList4) {
            if (((PairAppsItem) toItem(t12)).hasPackageAndUser(removed.getPackageName(), removed.getUser())) {
                arrayList.add(t12);
            }
        }
        ArrayList arrayList5 = new ArrayList();
        Iterator<T> it4 = list.iterator();
        while (it4.hasNext()) {
            T next4 = it4.next();
            if (next4 != null && (((ModelItemSupplier) next4).getItem() instanceof SpannableItem)) {
                arrayList5.add(next4);
            }
        }
        for (T t13 : arrayList5) {
            if ((t13 instanceof WidgetItem) && ((WidgetItem) toItem(t13)).equals(removed.getPackageName(), removed.getUser())) {
                arrayList.add(t13);
            }
        }
        cVar.invoke(arrayList);
    }

    public final void handlePackageSuspended(List<? extends T> list, PackageOperation.Suspended suspended, c cVar) {
        String packageName;
        boolean z2;
        gi.k.m(list, FieldName.ITEMS);
        gi.k.m(suspended, "event");
        gi.k.m(cVar, "iconUpdatePostOperator");
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            T next = it.next();
            if (next != null && (((ModelItemSupplier) next).getItem() instanceof AppItem)) {
                arrayList.add(next);
            }
        }
        for (T t10 : arrayList) {
            AppItem appItem = (AppItem) toItem(t10);
            if (!(suspended.getPackageNames().length == 0)) {
                if (j.b1(appItem.getComponent().getPackageName(), suspended.getPackageNames())) {
                }
            }
            if (gi.k.d(suspended.getUser(), appItem.getComponent().getUser())) {
                appItem.getComponent().setSuspended(suspended.isSuspend());
                appItem.getIconState().setValue(this.appTimerDataSource.getIconState(appItem.getComponent()));
                cVar.invoke(t10);
            }
        }
        ArrayList arrayList2 = new ArrayList();
        Iterator<T> it2 = list.iterator();
        while (it2.hasNext()) {
            T next2 = it2.next();
            if (next2 != null && (((ModelItemSupplier) next2).getItem() instanceof PairAppsItem)) {
                arrayList2.add(next2);
            }
        }
        for (T t11 : arrayList2) {
            PairAppsItem pairAppsItem = (PairAppsItem) toItem(t11);
            if (suspended.getPackageNames().length == 0) {
                List<PairAppsItem.PairAppChildren> children = pairAppsItem.getChildren();
                if (!(children instanceof Collection) || !children.isEmpty()) {
                    Iterator<T> it3 = children.iterator();
                    while (true) {
                        if (it3.hasNext()) {
                            if (gi.k.d(((PairAppsItem.PairAppChildren) it3.next()).getComponentKey().getUser(), suspended.getUser())) {
                                z2 = true;
                                break;
                            }
                        } else {
                            z2 = false;
                            break;
                        }
                    }
                } else {
                    z2 = false;
                    break;
                }
                if (z2) {
                    pairAppsItem.getIconState().setValue(suspended.isSuspend() ? IconState.APP_SUSPENDED : IconState.NONE);
                    cVar.invoke(t11);
                }
            } else {
                for (String str : suspended.getPackageNames()) {
                    if (pairAppsItem.hasPackageAndUser(str, suspended.getUser())) {
                        pairAppsItem.getIconState().setValue(this.appTimerDataSource.getIconState(str, suspended.getUser(), suspended.isSuspend()));
                        cVar.invoke(t11);
                    }
                }
            }
        }
        ArrayList arrayList3 = new ArrayList();
        Iterator<T> it4 = list.iterator();
        while (it4.hasNext()) {
            T next3 = it4.next();
            if (next3 != null && (((ModelItemSupplier) next3).getItem() instanceof ShortcutItem)) {
                arrayList3.add(next3);
            }
        }
        for (T t12 : arrayList3) {
            ShortcutItem shortcutItem = (ShortcutItem) toItem(t12);
            ShortcutKey shortcutKey = ShortcutKey.Companion.getShortcutKey(shortcutItem.getIntent(), shortcutItem.getUser());
            ShortcutInfo shortcutInfo = shortcutKey != null ? this.shortcutDataSource.getShortcutInfo(shortcutKey) : null;
            if (!(suspended.getPackageNames().length == 0)) {
                for (String str2 : suspended.getPackageNames()) {
                    if (shortcutItem.equalsTo(str2, suspended.getUser())) {
                        shortcutItem.getIconState().setValue((shortcutInfo == null || shortcutInfo.isEnabled()) ? this.appTimerDataSource.getIconState(str2, suspended.getUser(), suspended.isSuspend()) : IconState.DISABLED);
                        cVar.invoke(t12);
                    }
                }
            } else if (gi.k.d(shortcutItem.getUser(), suspended.getUser())) {
                ComponentName component = shortcutItem.getIntent().getComponent();
                if (component == null || (packageName = component.getPackageName()) == null) {
                    packageName = shortcutItem.getIntent().getPackage();
                }
                if (packageName != null) {
                    shortcutItem.getIconState().setValue((shortcutInfo == null || shortcutInfo.isEnabled()) ? this.appTimerDataSource.getIconState(packageName, suspended.getUser(), suspended.isSuspend()) : IconState.DISABLED);
                    cVar.invoke(t12);
                }
            }
        }
    }

    public final void handlePackageUnavailable(List<? extends T> list, PackageOperation.Unavailable unavailable, c cVar) {
        gi.k.m(list, FieldName.ITEMS);
        gi.k.m(unavailable, "event");
        gi.k.m(cVar, "iconUpdatePostOperator");
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            T next = it.next();
            if (next != null && (((ModelItemSupplier) next).getItem() instanceof AppItem)) {
                arrayList.add(next);
            }
        }
        for (T t10 : arrayList) {
            AppItem appItem = (AppItem) toItem(t10);
            String[] packageNames = unavailable.getPackageNames();
            if ((packageNames != null && j.b1(appItem.getComponent().getPackageName(), packageNames)) && gi.k.d(unavailable.getUser(), appItem.getComponent().getUser())) {
                LogTagBuildersKt.info(this, "handlePackageUnavailable - " + appItem.getComponent().getPackageName());
                if (this.systemSource.getPackageSource().isAppOnSdcard(appItem.getComponent())) {
                    appItem.getIconState().setValue(IconState.SD_CARD_UNMOUNTED);
                    cVar.invoke(t10);
                }
            }
        }
    }

    public final void handleShortcutChanged(List<? extends T> list, PackageOperation.ShortcutChanged shortcutChanged, c cVar, c cVar2) {
        IconState iconState;
        T next;
        String packageName;
        gi.k.m(list, FieldName.ITEMS);
        gi.k.m(shortcutChanged, "event");
        gi.k.m(cVar2, "removeShortcutOperation");
        BnrUtils bnrUtils = BnrUtils.INSTANCE;
        if (bnrUtils.isSmartSwitchRestoring(this.context) || bnrUtils.isFirstRestore(this.context)) {
            LogTagBuildersKt.info(this, "Smart switch restore operation is running");
            return;
        }
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            T next2 = it.next();
            if (next2 != null && (((ModelItemSupplier) next2).getItem() instanceof ShortcutItem)) {
                arrayList.add(next2);
            }
        }
        ArrayList arrayList2 = new ArrayList();
        for (T t10 : arrayList) {
            if (((ShortcutItem) toItem(t10)).equalsTo(shortcutChanged.getPackageName(), shortcutChanged.getUser())) {
                arrayList2.add(t10);
            }
        }
        if (arrayList2.isEmpty()) {
            return;
        }
        for (T t11 : arrayList2) {
            ShortcutKey shortcutKey = ShortcutKey.Companion.getShortcutKey(((ShortcutItem) toItem(t11)).getIntent(), ((ShortcutItem) toItem(t11)).getUser());
            if (shortcutKey != null) {
                ShortcutInfo shortcutInfo = this.shortcutDataSource.getShortcutInfo(shortcutKey);
                if (shortcutInfo != null) {
                    ((ShortcutItem) toItem(t11)).getLabel().postValue(shortcutInfo.getShortLabel());
                    BitmapDrawable bitmapDrawable = new BitmapDrawable(this.context.getResources(), this.shortcutDataSource.getShortcutIcon(shortcutInfo));
                    if (((ShortcutItem) toItem(t11)).isDeepShortcut()) {
                        x0.h value = ((ShortcutItem) toItem(t11)).getSupplier().getValue();
                        if (value != null && (value instanceof DeepShortcutIconSupplier)) {
                            ((DeepShortcutIconSupplier) value).updateIcon(true, (IconItem) toItem(t11));
                        }
                    } else {
                        ((ShortcutItem) toItem(t11)).getIcon().postValue(bitmapDrawable);
                    }
                    MutableLiveData<IconState> iconState2 = ((ShortcutItem) toItem(t11)).getIconState();
                    if (!shortcutInfo.isEnabled()) {
                        iconState = IconState.DISABLED;
                    } else if (gi.k.d(shortcutKey.getUser(), Process.myUserHandle()) || !((UserManager) this.context.getSystemService(UserManager.class)).isQuietModeEnabled(shortcutKey.getUser())) {
                        Iterator<T> it2 = this.systemSource.getPackageSource().getActivityList().iterator();
                        do {
                            if (!it2.hasNext()) {
                                next = (T) null;
                                break;
                            } else {
                                next = it2.next();
                                packageName = shortcutKey.getComponentName().getPackageName();
                                gi.k.l(packageName, "shortcutKey.componentName.packageName");
                            }
                        } while (!((ComponentKey) next).equalsTo(packageName, shortcutKey.getUser()));
                        ComponentKey componentKey = next;
                        iconState = componentKey != null ? this.appTimerDataSource.getIconState(componentKey) : IconState.NONE;
                    } else {
                        iconState = IconState.APP_SUSPENDED;
                    }
                    iconState2.postValue(iconState);
                    if (cVar != null) {
                        cVar.invoke(t11);
                    }
                } else {
                    cVar2.invoke(t11);
                }
            }
        }
    }

    public final boolean pendingPackageOperation(PackageOperation packageOperation) {
        boolean zAdd;
        gi.k.m(packageOperation, "packageOperation");
        synchronized (this.pendingPackageOperation) {
            zAdd = this.pendingPackageOperation.add(packageOperation);
        }
        return zAdd;
    }

    public final void registerAppBadgeEvent(List<? extends T> list, CoroutineScope coroutineScope, String str, int i6) {
        gi.k.m(list, FieldName.ITEMS);
        gi.k.m(coroutineScope, "scope");
        gi.k.m(str, "potTags");
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            updateBadgeDirectly(it.next());
        }
        this.badgeCounterJob.put(Integer.valueOf(i6), FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(this.badgeDataSource.getCounter(), new C02782(list, this, str, null)), this.defaultDispatcher), coroutineScope));
    }

    public final void registerAppTimerEvent(List<? extends T> list, CoroutineScope coroutineScope) {
        gi.k.m(list, FieldName.ITEMS);
        gi.k.m(coroutineScope, "scope");
        this.appTimerJob = FlowKt.launchIn(FlowKt.onEach(this.appTimerDataSource.getEvent(), new C02791(list, this, null)), coroutineScope);
    }

    public final void runPendingPackageOperation(String str, CoroutineScope coroutineScope, bn.f fVar) {
        gi.k.m(str, "logTag");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(fVar, "eventOperation");
        List<PackageOperation> pendingPackageOperations = getPendingPackageOperations();
        if (pendingPackageOperations.isEmpty()) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new C02801(this, str, pendingPackageOperations, fVar, null), 3, null);
    }

    public final void updateBadgeDirectly(T t10) {
        ComponentKey componentKey;
        ComponentName extraComponentName;
        if (t10 != null && (((ModelItemSupplier) t10).getItem() instanceof AppItem)) {
            AppItem appItem = (AppItem) toItem(t10);
            appItem.getBadgeCount().postValue(Integer.valueOf(this.badgeDataSource.get(appItem.getComponent())));
            return;
        }
        if (!(t10 != null && (((ModelItemSupplier) t10).getItem() instanceof FolderItem))) {
            if (t10 != null && (((ModelItemSupplier) t10).getItem() instanceof ShortcutItem)) {
                ShortcutItem shortcutItem = (ShortcutItem) toItem(t10);
                if (shortcutItem.isAllowedNotiBadge()) {
                    ComponentName extraComponentName2 = shortcutItem.getExtraComponentName();
                    if (extraComponentName2 == null) {
                        extraComponentName2 = new ComponentName("", "");
                    }
                    shortcutItem.getBadgeCount().postValue(Integer.valueOf(this.badgeDataSource.get(new ComponentKey(extraComponentName2, shortcutItem.getExtraUser()))));
                    return;
                }
                return;
            }
            return;
        }
        FolderItem folderItem = (FolderItem) toItem(t10);
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        Map<IconItem, Integer> children = folderItem.getChildren();
        ArrayList<IconItem> arrayList = new ArrayList(children.size());
        Iterator<Map.Entry<IconItem, Integer>> it = children.entrySet().iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().getKey());
        }
        int i6 = 0;
        for (IconItem iconItem : arrayList) {
            if (iconItem instanceof AppItem) {
                componentKey = ((AppItem) iconItem).getComponent();
            } else if (iconItem instanceof ShortcutItem) {
                ShortcutItem shortcutItem2 = (ShortcutItem) iconItem;
                componentKey = (!shortcutItem2.isAllowedNotiBadge() || (extraComponentName = shortcutItem2.getExtraComponentName()) == null) ? new ComponentKey("", -1) : new ComponentKey(extraComponentName, shortcutItem2.getExtraUser());
            } else {
                componentKey = new ComponentKey("", -1);
            }
            if (!linkedHashSet.contains(componentKey)) {
                IconState value = iconItem.getIconState().getValue();
                if (!(value != null && value.isGrayOrDimState())) {
                    i6 += this.badgeDataSource.get(componentKey);
                    linkedHashSet.add(componentKey);
                }
            }
        }
        folderItem.getBadgeCount().postValue(Integer.valueOf(i6));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object updateIconAndLabel(AppItem appItem, Continuation<? super n> continuation) {
        C02811 c02811;
        Bitmap icon;
        if (continuation instanceof C02811) {
            c02811 = (C02811) continuation;
            int i6 = c02811.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c02811.label = i6 - Integer.MIN_VALUE;
            } else {
                c02811 = new C02811(this, continuation);
            }
        } else {
            c02811 = new C02811(this, continuation);
        }
        Object appIconAndLabel = c02811.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c02811.label;
        if (i10 == 0) {
            uh.a.l0(appIconAndLabel);
            IconSource iconSource = this.systemSource.getIconSource();
            ComponentKey component = appItem.getComponent();
            c02811.L$0 = this;
            c02811.L$1 = appItem;
            c02811.label = 1;
            appIconAndLabel = iconSource.getAppIconAndLabel(component, c02811);
            if (appIconAndLabel == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            appItem = (AppItem) c02811.L$1;
            this = (PackageEventOperator) c02811.L$0;
            uh.a.l0(appIconAndLabel);
        }
        IconAndLabel iconAndLabel = (IconAndLabel) appIconAndLabel;
        if (iconAndLabel != null) {
            appItem.updateIconAndLabel(this.context, iconAndLabel);
            AppShortcutBadge appShortcutBadgeCreate = AppShortcutBadgeCreator.INSTANCE.create(this.context, appItem.getComponent());
            if (appShortcutBadgeCreate != null) {
                Bitmap icon2 = iconAndLabel.getIcon();
                IconStyle value = appItem.getStyle().getValue();
                Integer numBoxInt = value != null ? Boxing.boxInt(value.getIconSize()) : null;
                if (icon2 != null && numBoxInt != null) {
                    appItem.getIcon().postValue(appShortcutBadgeCreate.get(BitmapExtensionKt.copyWithConfig(icon2, Bitmap.Config.ARGB_8888), numBoxInt.intValue()));
                }
            }
            if (appItem.getIconBySoftwareConfig() != null && (icon = iconAndLabel.getIcon()) != null) {
                BuildersKt__Builders_commonKt.launch$default(this.scope, this.defaultDispatcher, null, new PackageEventOperator$updateIconAndLabel$2$2$1$1(appItem, icon, null), 2, null);
            }
        }
        return n.f17980a;
    }
}
